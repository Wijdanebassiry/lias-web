package ma.fsbm.lias.controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import ma.fsbm.lias.dao.MembreDAO;
import ma.fsbm.lias.dao.PublicationDAO;
import ma.fsbm.lias.model.Publication;

import java.io.IOException;
import java.util.List;

@jakarta.servlet.annotation.WebServlet("/publications")
public class PublicationServlet extends HttpServlet {

    private final PublicationDAO dao      = new PublicationDAO();
    private final MembreDAO      membreDAO = new MembreDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getParameter("action");
        if (action == null) action = "list";

        try {
            switch (action) {
                case "new":    showNewForm(req, resp);    break;
                case "edit":   showEditForm(req, resp);   break;
                case "delete": deletePublication(req, resp); break;
                default:       listPublications(req, resp);  break;
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    private void listPublications(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // Filtrage optionnel par année ou type
        String anneeStr = req.getParameter("annee");
        String typeStr  = req.getParameter("type");

        List<Publication> liste;
        if (anneeStr != null && !anneeStr.isBlank()) {
            liste = dao.findByAnnee(Integer.parseInt(anneeStr));
            req.setAttribute("filtreAnnee", anneeStr);
        } else if (typeStr != null && !typeStr.isBlank()) {
            liste = dao.findByType(Publication.Type.valueOf(typeStr));
            req.setAttribute("filtreType", typeStr);
        } else {
            liste = dao.findAll();
        }

        req.setAttribute("publications", liste);
        req.setAttribute("totalPublications", dao.countTotal());
        req.setAttribute("statsParAnnee", dao.statsParAnnee());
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
        req.setAttribute("publication", dao.findById(id));
        req.setAttribute("membres", membreDAO.findAll());
        req.getRequestDispatcher("/WEB-INF/views/publication/form.jsp").forward(req, resp);
    }

    private void deletePublication(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        dao.softDelete(id);
        resp.sendRedirect(req.getContextPath() + "/publications?success=deleted");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String idParam = req.getParameter("id");
        boolean isNew  = (idParam == null || idParam.isBlank());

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

        String auteurStr = req.getParameter("auteurPrincipalId");
        if (auteurStr != null && !auteurStr.isBlank()) p.setAuteurPrincipalId(Integer.parseInt(auteurStr));

        // Validation basique
        if (p.getTitre() == null || p.getTitre().isBlank() || p.getType() == null) {
            req.setAttribute("erreur", "Le titre et le type sont obligatoires.");
            req.setAttribute("publication", p);
            req.setAttribute("membres", membreDAO.findAll());
            req.getRequestDispatcher("/WEB-INF/views/publication/form.jsp").forward(req, resp);
            return;
        }

        if (isNew) {
            dao.insert(p);
        } else {
            dao.update(p);
        }

        resp.sendRedirect(req.getContextPath() + "/publications?success=ok");
    }
}