package ma.fsbm.lias.controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import ma.fsbm.lias.dao.MembreDAO;
import ma.fsbm.lias.model.Membre;
import ma.fsbm.lias.util.HashUtil;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@jakarta.servlet.annotation.WebServlet("/membres")
public class MembreServlet extends HttpServlet {

    private final MembreDAO dao = new MembreDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getParameter("action");
        if (action == null) action = "list";

        try {
            switch (action) {
                case "new":
                    showNewForm(req, resp);
                    break;
                case "edit":
                    showEditForm(req, resp);
                    break;
                case "delete":
                    deleteMembre(req, resp);
                    break;
                default:
                    listMembres(req, resp);
                    break;
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    private void listMembres(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        List<Membre> liste = dao.findAll();
        req.setAttribute("membres", liste);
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
        req.getRequestDispatcher("/WEB-INF/views/membre/form.jsp").forward(req, resp);
    }

    private void deleteMembre(HttpServletRequest req, HttpServletResponse resp) 
            throws IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        dao.softDelete(id); // <--- CHANGEZ 'delete' PAR 'softDelete' ICI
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
        
        String statutStr = req.getParameter("statut");
        if(statutStr != null) {
            m.setStatut(Membre.Statut.valueOf(statutStr));
        }

        String eqStr = req.getParameter("equipeId");
        if (eqStr != null && !eqStr.isBlank()) m.setEquipeId(Integer.parseInt(eqStr));

        String pwd = req.getParameter("motDePasse");
        if (isNew || (pwd != null && !pwd.isBlank())) {
            if (isNew && (pwd == null || pwd.isBlank())) {
                req.setAttribute("erreur", "Le mot de passe est obligatoire.");
                req.setAttribute("membre", m);
                req.getRequestDispatcher("/WEB-INF/views/membre/form.jsp").forward(req, resp);
                return;
            }
            if(pwd != null && !pwd.isBlank()) {
                m.setMotDePasse(HashUtil.sha256(pwd));
            }
        }

        if (isNew) {
            dao.insert(m);
        } else {
            dao.update(m);
        }

        resp.sendRedirect(req.getContextPath() + "/membres?success=ok");
    }
}