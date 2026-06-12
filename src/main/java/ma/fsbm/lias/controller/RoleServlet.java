package ma.fsbm.lias.controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;
import ma.fsbm.lias.dao.MembreDAO;
import ma.fsbm.lias.dao.RoleMembreDAO;
import ma.fsbm.lias.model.RoleMembre;

import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;

@WebServlet("/roles")
public class RoleServlet extends HttpServlet {

    private final RoleMembreDAO roleDAO   = new RoleMembreDAO();
    private final MembreDAO     membreDAO = new MembreDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getParameter("action");
        if (action == null) action = "list";

        try {
            switch (action) {
                case "new":
                    req.setAttribute("role", new RoleMembre());
                    req.setAttribute("membres", membreDAO.findAll());
                    req.getRequestDispatcher("/WEB-INF/views/role/form.jsp").forward(req, resp);
                    break;
                case "cloturer":
                    roleDAO.cloturerRole(Integer.parseInt(req.getParameter("id")));
                    resp.sendRedirect(req.getContextPath() + "/roles?success=cloture");
                    break;
                default:
                    req.setAttribute("rolesActuels",   roleDAO.findActuels());
                    req.setAttribute("tousLesRoles",   roleDAO.findAll());
                    req.getRequestDispatcher("/WEB-INF/views/role/list.jsp").forward(req, resp);
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        RoleMembre r = new RoleMembre();

        String membreStr = req.getParameter("membreId");
        if (membreStr != null && !membreStr.isBlank())
            r.setMembreId(Integer.parseInt(membreStr));

        String roleStr = req.getParameter("role");
        if (roleStr != null && !roleStr.isBlank())
            r.setRole(RoleMembre.Role.valueOf(roleStr));

        r.setCommentaire(req.getParameter("commentaire"));

        try {
            String dateStr = req.getParameter("dateDebut");
            if (dateStr != null && !dateStr.isBlank())
                r.setDateDebut(new SimpleDateFormat("yyyy-MM-dd").parse(dateStr));
            else
                r.setDateDebut(new Date());
        } catch (Exception ignored) { r.setDateDebut(new Date()); }

        if (r.getRole() == null || r.getMembreId() == 0) {
            req.setAttribute("erreur", "Le membre et le rôle sont obligatoires.");
            req.setAttribute("role", r);
            req.setAttribute("membres", membreDAO.findAll());
            req.getRequestDispatcher("/WEB-INF/views/role/form.jsp").forward(req, resp);
            return;
        }

        roleDAO.insert(r);
        resp.sendRedirect(req.getContextPath() + "/roles?success=ok");
    }
}