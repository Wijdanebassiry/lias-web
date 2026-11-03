package ma.fsbm.lias.controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import ma.fsbm.lias.dao.HistoriqueAffiliationDAO;
import ma.fsbm.lias.dao.HistoriqueProfilDAO;
import ma.fsbm.lias.dao.MembreDAO;
import ma.fsbm.lias.model.Membre;
import ma.fsbm.lias.util.HashUtil;

import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.List;

@jakarta.servlet.annotation.WebServlet("/membres")
public class MembreServlet extends HttpServlet {

    private final MembreDAO               dao       = new MembreDAO();
    private final HistoriqueAffiliationDAO histoDAO  = new HistoriqueAffiliationDAO();
    private final HistoriqueProfilDAO      profilDAO = new HistoriqueProfilDAO(); // §3

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getParameter("action");
        if (action == null) action = "list";

        try {
            switch (action) {
                case "new":    showNewForm(req, resp);  break;
                case "edit":   showEditForm(req, resp); break;
                case "delete": deleteMembre(req, resp); break;
                default:       listMembres(req, resp);  break;
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    private void listMembres(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setAttribute("membres", dao.findAll());
        req.getRequestDispatcher("/WEB-INF/views/membre/list.jsp").forward(req, resp);
    }

    private void showNewForm(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setAttribute("membre", new Membre());
        req.getRequestDispatcher("/WEB-INF/views/membre/form.jsp").forward(req, resp);
    }

    private void showEditForm(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        Membre m = dao.findById(id);
        req.setAttribute("membre", m);
        req.setAttribute("historiqueAffiliations", histoDAO.findByMembre(id));
        req.setAttribute("historiqueProfil", profilDAO.findByMembre(id)); // §3
        req.getRequestDispatcher("/WEB-INF/views/membre/form.jsp").forward(req, resp);
    }

    private void deleteMembre(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        dao.softDelete(id);
        resp.sendRedirect(req.getContextPath() + "/membres?success=deleted");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String idParam = req.getParameter("id");
        boolean isNew  = (idParam == null || idParam.isBlank());

        Membre m = new Membre();
        if (!isNew) m.setId(Integer.parseInt(idParam));

        m.setNom(req.getParameter("nom"));
        m.setPrenom(req.getParameter("prenom"));
        m.setEmail(req.getParameter("email"));
        m.setBio(req.getParameter("bio"));
        m.setEtablissement(req.getParameter("etablissement"));
        m.setLaboratoireOrigine(req.getParameter("laboratoireOrigine"));
        m.setCentresInteret(req.getParameter("centresInteret"));

        String statutStr = req.getParameter("statut");
        if (statutStr != null) m.setStatut(Membre.Statut.valueOf(statutStr));

        String eqStr = req.getParameter("equipeId");
        if (eqStr != null && !eqStr.isBlank()) m.setEquipeId(Integer.parseInt(eqStr));

        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        try {
            String dn = req.getParameter("dateNaissance");
            if (dn != null && !dn.isBlank()) m.setDateNaissance(sdf.parse(dn));
        } catch (Exception ignored) {}
        try {
            String de = req.getParameter("dateEmbauche");
            if (de != null && !de.isBlank()) m.setDateEmbauche(sdf.parse(de));
        } catch (Exception ignored) {}
        try {
            String da = req.getParameter("dateAffiliation");
            if (da != null && !da.isBlank()) m.setDateAffiliation(sdf.parse(da));
        } catch (Exception ignored) {}

        String pwd = req.getParameter("motDePasse");
        if (isNew || (pwd != null && !pwd.isBlank())) {
            if (isNew && (pwd == null || pwd.isBlank())) {
                req.setAttribute("erreur", "Le mot de passe est obligatoire.");
                req.setAttribute("membre", m);
                req.getRequestDispatcher("/WEB-INF/views/membre/form.jsp").forward(req, resp);
                return;
            }
            if (pwd != null && !pwd.isBlank()) m.setMotDePasse(HashUtil.sha256(pwd));
        }

        if (isNew) {
            dao.insert(m);
        } else {
            Membre ancien = dao.findById(m.getId());

            // §3 : Historisation automatique des changements de profil
            if (ancien != null) {
                Membre connecte = (Membre) req.getSession().getAttribute("membreConnecte");
                int modifieParId = (connecte != null) ? connecte.getId() : m.getId();
                profilDAO.enregistrerChangements(ancien, m, modifieParId);
            }

            // §4.3 : Historisation des affiliations si changement actif/inactif
            if (ancien != null && ancien.getStatut() != m.getStatut()) {
                boolean ancienActif  = ancien.getStatut() != Membre.Statut.RETRAITE
                                    && ancien.getStatut() != Membre.Statut.ANCIEN;
                boolean nouveauActif = m.getStatut() != Membre.Statut.RETRAITE
                                    && m.getStatut() != Membre.Statut.ANCIEN;

                if (ancienActif && !nouveauActif) {
                    histoDAO.cloturerPeriode(m.getId(), null,
                            "Passage au statut " + m.getStatut());
                } else if (!ancienActif && nouveauActif) {
                    histoDAO.ouvrirPeriode(m.getId(), null,
                            "Retour au laboratoire — statut " + m.getStatut());
                }
            }

            dao.update(m);
        }

        resp.sendRedirect(req.getContextPath() + "/membres?success=ok");
    }
}