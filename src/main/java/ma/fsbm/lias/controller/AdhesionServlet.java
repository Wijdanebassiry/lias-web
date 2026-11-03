package ma.fsbm.lias.controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;
import ma.fsbm.lias.dao.DemandeAdhesionDAO;
import ma.fsbm.lias.dao.MandatGouvernanceDAO;
import ma.fsbm.lias.dao.MembreDAO;
import ma.fsbm.lias.dao.NotificationDAO;
import ma.fsbm.lias.model.DemandeAdhesion;
import ma.fsbm.lias.model.Membre;
import ma.fsbm.lias.model.Notification;
import ma.fsbm.lias.util.EmailUtil;

import java.io.IOException;
import java.util.List;

@WebServlet("/adhesion")
public class AdhesionServlet extends HttpServlet {

    private final DemandeAdhesionDAO   dao       = new DemandeAdhesionDAO();
    private final MembreDAO            membreDAO = new MembreDAO();
    private final NotificationDAO      notifDAO  = new NotificationDAO();
    private final MandatGouvernanceDAO mandatDAO = new MandatGouvernanceDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getParameter("action");
        if (action == null) action = "list";

        if (!"new".equals(action)) {
            Membre connecte = (Membre) req.getSession().getAttribute("membreConnecte");

            // Vérification 1 : doit être DIRECTEUR
            if (connecte == null || connecte.getRoleActuel() != Membre.Role.DIRECTEUR) {
                resp.sendError(HttpServletResponse.SC_FORBIDDEN,
                        "Seul le directeur en mandat peut gérer les demandes d'adhésion.");
                return;
            }

         // Vérification 2 : mandat doit être actif (§5.3)
         // Si aucun mandat n'existe du tout, on accepte le directeur par défaut
         boolean aucunMandatExiste = mandatDAO.countMandats("DIRECTEUR") == 0;
         if (!aucunMandatExiste && !mandatDAO.isMandatActif(connecte.getId(), "DIRECTEUR")) {
             resp.sendError(HttpServletResponse.SC_FORBIDDEN,
                     "Votre mandat de directeur est expiré.");
             return;
         }
        }

        switch (action) {
            case "new":
                req.setAttribute("demande", new DemandeAdhesion());
                req.getRequestDispatcher("/WEB-INF/views/adhesion/form.jsp").forward(req, resp);
                break;
            case "valider":
                traiterDemande(req, resp, DemandeAdhesion.Statut.ACCEPTE);
                break;
            case "refuser":
                traiterDemande(req, resp, DemandeAdhesion.Statut.REFUSE);
                break;
            default:
                req.setAttribute("demandes", dao.findAll());
                req.setAttribute("enAttente", dao.countEnAttente());
                req.getRequestDispatcher("/WEB-INF/views/adhesion/list.jsp").forward(req, resp);
        }
    }

    private void traiterDemande(HttpServletRequest req, HttpServletResponse resp,
                                 DemandeAdhesion.Statut statut) throws IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        String commentaire = req.getParameter("commentaire");

        DemandeAdhesion d = dao.findById(id);
        if (d == null) { resp.sendRedirect(req.getContextPath() + "/adhesion"); return; }

        if (statut == DemandeAdhesion.Statut.ACCEPTE) {
            if (membreDAO.findByEmail(d.getEmail()) != null) {
                resp.sendRedirect(req.getContextPath() + "/adhesion?error=email_existe&id=" + id);
                return;
            }
        }

        dao.traiter(id, statut, commentaire);

        if (statut == DemandeAdhesion.Statut.ACCEPTE) {
            Membre m = new Membre();
            m.setNom(d.getNom()); m.setPrenom(d.getPrenom()); m.setEmail(d.getEmail());
            m.setStatut(d.getStatutDemande() != null ? d.getStatutDemande() : Membre.Statut.DOCTORANT);
            m.setEtablissement(d.getEtablissement());
            m.setMotDePasse(ma.fsbm.lias.util.SecurityUtil.sha256("changeme123"));
            membreDAO.insert(m);
            EmailUtil.envoyer(d.getEmail(),
                "Votre adhésion au Laboratoire LIAS a été acceptée",
                EmailUtil.templateAccepte(d.getPrenom(), d.getNom(), d.getEmail(), "changeme123"));
        } else {
            EmailUtil.envoyer(d.getEmail(),
                "Votre demande d'adhésion au Laboratoire LIAS",
                EmailUtil.templateRefuse(d.getPrenom(), d.getNom(), commentaire));
        }

        resp.sendRedirect(req.getContextPath() + "/adhesion?success=" + statut.name().toLowerCase());
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        DemandeAdhesion d = new DemandeAdhesion();
        d.setNom(req.getParameter("nom"));
        d.setPrenom(req.getParameter("prenom"));
        d.setEmail(req.getParameter("email"));
        d.setTelephone(req.getParameter("telephone"));
        d.setEtablissement(req.getParameter("etablissement"));
        d.setMotivation(req.getParameter("motivation"));
        d.setCvUrl(req.getParameter("cvUrl"));

        String sd = req.getParameter("statutDemande");
        if (sd != null && !sd.isBlank()) d.setStatutDemande(Membre.Statut.valueOf(sd));

        if (d.getNom() == null || d.getNom().isBlank()
                || d.getEmail() == null || d.getEmail().isBlank()) {
            req.setAttribute("erreur", "Le nom et l'email sont obligatoires.");
            req.setAttribute("demande", d);
            req.getRequestDispatcher("/WEB-INF/views/adhesion/form.jsp").forward(req, resp);
            return;
        }

        dao.insert(d);

        // Notifier uniquement le directeur avec mandat actif (§5.3)
        List<Membre> directeurs = membreDAO.findByRole(Membre.Role.DIRECTEUR);
        for (Membre dir : directeurs) {
            if (mandatDAO.isMandatActif(dir.getId(), "DIRECTEUR")) {
                Notification notif = new Notification();
                notif.setDestinataireId(dir.getId());
                notif.setTitre("Nouvelle demande d'adhésion");
                notif.setMessage(d.getPrenom() + " " + d.getNom()
                        + " (" + d.getEmail() + ") a soumis une demande d'adhésion.");
                notif.setType(Notification.Type.ADHESION);
                notif.setLienUrl("/adhesion");
                notifDAO.insert(notif);
            }
        }

        resp.sendRedirect(req.getContextPath() + "/adhesion?action=new&success=submitted");
    }
}