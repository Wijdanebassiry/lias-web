package ma.fsbm.lias.controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;
import ma.fsbm.lias.dao.EquipeDAO;
import ma.fsbm.lias.dao.MembreDAO;
import ma.fsbm.lias.model.Equipe;

import java.io.IOException;

@WebServlet("/equipes")
public class EquipeServlet extends HttpServlet {

    private final EquipeDAO equipeDAO = new EquipeDAO();
    private final MembreDAO membreDAO = new MembreDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getParameter("action");
        if (action == null) action = "list";

        try {
            switch (action) {
                case "new":
                    req.setAttribute("equipe", new Equipe());
                    req.getRequestDispatcher("/WEB-INF/views/equipe/form.jsp").forward(req, resp);
                    break;
                case "edit":
                    int id = Integer.parseInt(req.getParameter("id"));
                    req.setAttribute("equipe", equipeDAO.findById(id));
                    req.setAttribute("membres", membreDAO.findAll());
                    req.getRequestDispatcher("/WEB-INF/views/equipe/form.jsp").forward(req, resp);
                    break;
                case "delete":
                    equipeDAO.softDelete(Integer.parseInt(req.getParameter("id")));
                    resp.sendRedirect(req.getContextPath() + "/equipes?success=deleted");
                    break;
                default:
                    req.setAttribute("equipes", equipeDAO.findAll());
                    req.setAttribute("totalEquipes", equipeDAO.countTotal());
                    req.getRequestDispatcher("/WEB-INF/views/equipe/list.jsp").forward(req, resp);
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String idParam = req.getParameter("id");
        boolean isNew  = (idParam == null || idParam.isBlank());

        Equipe eq = new Equipe();
        if (!isNew) eq.setId(Integer.parseInt(idParam));
        eq.setNom(req.getParameter("nom"));
        eq.setDescription(req.getParameter("description"));

        if (eq.getNom() == null || eq.getNom().isBlank()) {
            req.setAttribute("erreur", "Le nom est obligatoire.");
            req.setAttribute("equipe", eq);
            req.getRequestDispatcher("/WEB-INF/views/equipe/form.jsp").forward(req, resp);
            return;
        }

        // Affecter membres sélectionnés à cette équipe
        if (isNew) {
            equipeDAO.insert(eq);
        } else {
            equipeDAO.update(eq);
        }

        // Mise à jour équipe des membres sélectionnés
        String[] membresIds = req.getParameterValues("membresIds");
        if (membresIds != null) {
            for (String mid : membresIds) {
                membreDAO.updateEquipe(Integer.parseInt(mid), eq.getId());
            }
        }

        resp.sendRedirect(req.getContextPath() + "/equipes?success=ok");
    }
}