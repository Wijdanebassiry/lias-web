package ma.fsbm.lias.controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import ma.fsbm.lias.dao.EvenementDAO;
import ma.fsbm.lias.dao.MembreDAO;
import ma.fsbm.lias.model.Evenement;

import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.List;

@jakarta.servlet.annotation.WebServlet("/evenements")
public class EvenementServlet extends HttpServlet {

    private final EvenementDAO dao       = new EvenementDAO();
    private final MembreDAO    membreDAO = new MembreDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getParameter("action");
        if (action == null) action = "list";

        try {
            switch (action) {
                case "new":    showNewForm(req, resp);     break;
                case "edit":   showEditForm(req, resp);    break;
                case "delete": deleteEvenement(req, resp); break;
                default:       listEvenements(req, resp);  break;
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    private void listEvenements(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setAttribute("evenements", dao.findAll());
        req.setAttribute("totalEvenements", dao.countTotal());
        req.setAttribute("planifies", dao.countByStatut(Evenement.Statut.PLANIFIE));
        req.setAttribute("termines",  dao.countByStatut(Evenement.Statut.TERMINE));
        req.getRequestDispatcher("/WEB-INF/views/evenement/list.jsp").forward(req, resp);
    }

    private void showNewForm(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setAttribute("evenement", new Evenement());
        req.setAttribute("membres", membreDAO.findAll());
        req.getRequestDispatcher("/WEB-INF/views/evenement/form.jsp").forward(req, resp);
    }

    private void showEditForm(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        req.setAttribute("evenement", dao.findById(id));
        req.setAttribute("membres", membreDAO.findAll());
        req.getRequestDispatcher("/WEB-INF/views/evenement/form.jsp").forward(req, resp);
    }

    private void deleteEvenement(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        dao.softDelete(id);
        resp.sendRedirect(req.getContextPath() + "/evenements?success=deleted");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String idParam = req.getParameter("id");
        boolean isNew  = (idParam == null || idParam.isBlank());

        Evenement ev = new Evenement();
        if (!isNew) ev.setId(Integer.parseInt(idParam));

        ev.setTitre(req.getParameter("titre"));

        String typeStr = req.getParameter("type");
        if (typeStr != null && !typeStr.isBlank()) ev.setType(Evenement.Type.valueOf(typeStr));

        String statutStr = req.getParameter("statut");
        if (statutStr != null && !statutStr.isBlank()) ev.setStatut(Evenement.Statut.valueOf(statutStr));
        else ev.setStatut(Evenement.Statut.PLANIFIE);

        ev.setLieu(req.getParameter("lieu"));
        ev.setDescription(req.getParameter("description"));
        ev.setUrlProgramme(req.getParameter("urlProgramme"));

        // §9 : numéro d'édition
        String editionStr = req.getParameter("edition");
        if (editionStr != null && !editionStr.isBlank()) {
            try { ev.setEdition(Integer.parseInt(editionStr)); } catch (NumberFormatException ignored) {}
        }

        String orgStr = req.getParameter("organisateurId");
        if (orgStr != null && !orgStr.isBlank()) ev.setOrganisateurId(Integer.parseInt(orgStr));

        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        try {
            String dd = req.getParameter("dateDebut");
            if (dd != null && !dd.isBlank()) ev.setDateDebut(sdf.parse(dd));
            String df = req.getParameter("dateFin");
            if (df != null && !df.isBlank()) ev.setDateFin(sdf.parse(df));
        } catch (Exception ignored) {}

        if (ev.getTitre() == null || ev.getTitre().isBlank() || ev.getType() == null) {
            req.setAttribute("erreur", "Le titre et le type sont obligatoires.");
            req.setAttribute("evenement", ev);
            req.setAttribute("membres", membreDAO.findAll());
            req.getRequestDispatcher("/WEB-INF/views/evenement/form.jsp").forward(req, resp);
            return;
        }

        if (isNew) dao.insert(ev);
        else       dao.update(ev);

        resp.sendRedirect(req.getContextPath() + "/evenements?success=ok");
    }
}