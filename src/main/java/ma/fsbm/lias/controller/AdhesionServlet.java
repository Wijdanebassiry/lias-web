package ma.fsbm.lias.controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;
import ma.fsbm.lias.dao.DemandeAdhesionDAO;
import ma.fsbm.lias.dao.MembreDAO;
import ma.fsbm.lias.model.DemandeAdhesion;
import ma.fsbm.lias.model.Membre;

import java.io.IOException;

@WebServlet("/adhesion")
public class AdhesionServlet extends HttpServlet {

    private final DemandeAdhesionDAO dao = new DemandeAdhesionDAO();
    private final MembreDAO membreDAO    = new MembreDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getParameter("action");
        if (action == null) action = "list";

        switch (action) {
            case "new":
                // Page publique de soumission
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
        dao.traiter(id, statut, commentaire);

        // Si accepté, créer automatiquement le compte membre
        if (statut == DemandeAdhesion.Statut.ACCEPTE) {
            DemandeAdhesion d = dao.findById(id);
            Membre m = new Membre();
            m.setNom(d.getNom());
            m.setPrenom(d.getPrenom());
            m.setEmail(d.getEmail());
            m.setStatut(d.getStatutDemande() != null ? d.getStatutDemande() : Membre.Statut.DOCTORANT);
            m.setEtablissement(d.getEtablissement());
            m.setMotDePasse("changeme123"); // mot de passe temporaire
            membreDAO.insert(m);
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

        if (d.getNom() == null || d.getNom().isBlank() || d.getEmail() == null || d.getEmail().isBlank()) {
            req.setAttribute("erreur", "Le nom et l'email sont obligatoires.");
            req.setAttribute("demande", d);
            req.getRequestDispatcher("/WEB-INF/views/adhesion/form.jsp").forward(req, resp);
            return;
        }

        dao.insert(d);
        resp.sendRedirect(req.getContextPath() + "/adhesion?success=submitted");
    }
}