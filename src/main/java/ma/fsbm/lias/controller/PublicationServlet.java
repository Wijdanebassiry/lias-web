package ma.fsbm.lias.controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import ma.fsbm.lias.dao.EquipeDAO;
import ma.fsbm.lias.dao.MembreDAO;
import ma.fsbm.lias.dao.PublicationDAO;
import ma.fsbm.lias.model.Membre;
import ma.fsbm.lias.model.Publication;

import java.io.IOException;

@jakarta.servlet.annotation.WebServlet("/publications")
public class PublicationServlet extends HttpServlet {

    private final PublicationDAO dao       = new PublicationDAO();
    private final MembreDAO      membreDAO = new MembreDAO();
    private final EquipeDAO      equipeDAO = new EquipeDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getParameter("action");
        if (action == null) action = "list";

        try {
            switch (action) {
                case "new":    showNewForm(req, resp);       break;
                case "edit":   showEditForm(req, resp);      break;
                case "delete": deletePublication(req, resp); break;
                default:       listPublications(req, resp);  break;
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    private void listPublications(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String anneeStr  = req.getParameter("annee");
        String typeStr   = req.getParameter("type");
        String auteurStr = req.getParameter("auteurId");
        String equipeStr = req.getParameter("equipeId"); // §12 filtre par équipe

        java.util.List<Publication> liste;

        if (anneeStr != null && !anneeStr.isBlank()) {
            liste = dao.findByAnnee(Integer.parseInt(anneeStr));
            req.setAttribute("filtreAnnee", anneeStr);
        } else if (typeStr != null && !typeStr.isBlank()) {
            liste = dao.findByType(Publication.Type.valueOf(typeStr));
            req.setAttribute("filtreType", typeStr);
        } else if (auteurStr != null && !auteurStr.isBlank()) {
            liste = dao.findByMembre(Integer.parseInt(auteurStr));
            req.setAttribute("filtreAuteurId", auteurStr);
        } else if (equipeStr != null && !equipeStr.isBlank()) {
            liste = dao.findByEquipe(Integer.parseInt(equipeStr));
            req.setAttribute("filtreEquipeId", equipeStr);
        } else {
            liste = dao.findAll();
        }

        req.setAttribute("publications", liste);
        req.setAttribute("totalPublications", dao.countTotal());
        req.setAttribute("statsParAnnee", dao.statsParAnnee());
        req.setAttribute("membres", membreDAO.findAll());
        req.setAttribute("equipes", equipeDAO.findAll());
        req.getRequestDispatcher("/WEB-INF/views/publication/list.jsp").forward(req, resp);
    }

    private void showNewForm(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setAttribute("publication", new Publication());
        req.setAttribute("membres", membreDAO.findAll());
        req.getRequestDispatcher("/WEB-INF/views/publication/form.jsp").forward(req, resp);
    }

    private void showEditForm(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        Publication pub = dao.findById(id);
        Membre connecte = (Membre) req.getSession().getAttribute("membreConnecte");
        if (pub == null || !peutModifier(connecte, pub)) {
            resp.sendRedirect(req.getContextPath() + "/publications?error=access_denied");
            return;
        }
        req.setAttribute("publication", pub);
        req.setAttribute("membres", membreDAO.findAll());
        req.getRequestDispatcher("/WEB-INF/views/publication/form.jsp").forward(req, resp);
    }

    private void deletePublication(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        Publication pub = dao.findById(id);
        Membre connecte = (Membre) req.getSession().getAttribute("membreConnecte");
        if (pub == null || !peutModifier(connecte, pub)) {
            resp.sendRedirect(req.getContextPath() + "/publications?error=access_denied");
            return;
        }
        dao.softDelete(id);
        resp.sendRedirect(req.getContextPath() + "/publications?success=deleted");
    }

    /**
     * Un membre peut modifier/supprimer une publication seulement s'il en est
     * l'auteur principal, ou s'il occupe un rôle de gouvernance (Directeur,
     * Vice-directeur, Chef d'équipe). Empêche un doctorant/associé de
     * toucher aux publications des autres membres.
     */
    private boolean peutModifier(Membre connecte, Publication pub) {
        if (connecte == null) return false;
        if (connecte.getId() == pub.getAuteurPrincipalId()) return true;
        Membre.Role role = connecte.getRoleActuel();
        return role == Membre.Role.DIRECTEUR
            || role == Membre.Role.VICE_DIRECTEUR
            || role == Membre.Role.CHEF_EQUIPE;
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        Membre connecte = (Membre) req.getSession().getAttribute("membreConnecte");
        String idParam = req.getParameter("id");
        boolean isNew  = (idParam == null || idParam.isBlank());

        // Sécurité : en modification, vérifier que le membre a le droit de toucher à CETTE publication
        if (!isNew) {
            Publication existante = dao.findById(Integer.parseInt(idParam));
            if (existante == null || !peutModifier(connecte, existante)) {
                resp.sendRedirect(req.getContextPath() + "/publications?error=access_denied");
                return;
            }
        }

        Publication p = new Publication();
        if (!isNew) p.setId(Integer.parseInt(idParam));

        p.setTitre(req.getParameter("titre"));
        String typeStr = req.getParameter("type");
        if (typeStr != null && !typeStr.isBlank()) p.setType(Publication.Type.valueOf(typeStr));

        String anneeStr = req.getParameter("annee");
        if (anneeStr != null && !anneeStr.isBlank()) p.setAnnee(Integer.parseInt(anneeStr));

        p.setDoi(req.getParameter("doi"));
        p.setRevue(req.getParameter("revue"));
        p.setResume(req.getParameter("resume"));
        p.setUrlDocument(req.getParameter("urlDocument"));

        // §2.C/§2.B : un doctorant ou un associé ne peut pas déclarer un autre auteur que lui-même
        boolean roleRestreint = connecte != null &&
                (connecte.getStatut() == Membre.Statut.DOCTORANT || connecte.getStatut() == Membre.Statut.ASSOCIE);
        if (roleRestreint) {
            p.setAuteurPrincipalId(connecte.getId());
        } else {
            String auteurStr = req.getParameter("auteurPrincipalId");
            if (auteurStr != null && !auteurStr.isBlank()) p.setAuteurPrincipalId(Integer.parseInt(auteurStr));
        }

        if (p.getTitre() == null || p.getTitre().isBlank() || p.getType() == null) {
            req.setAttribute("erreur", "Le titre et le type sont obligatoires.");
            req.setAttribute("publication", p);
            req.setAttribute("membres", membreDAO.findAll());
            req.getRequestDispatcher("/WEB-INF/views/publication/form.jsp").forward(req, resp);
            return;
        }

        if (isNew) dao.insert(p);
        else       dao.update(p);

        resp.sendRedirect(req.getContextPath() + "/publications?success=ok");
    }
}