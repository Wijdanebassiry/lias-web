package ma.fsbm.lias.controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;
import ma.fsbm.lias.dao.MembreDAO;
import ma.fsbm.lias.model.Membre;
import ma.fsbm.lias.util.RBACUtil;
import ma.fsbm.lias.util.SecurityUtil;

import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private final MembreDAO membreDAO = new MembreDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // Si déjà connecté, rediriger vers dashboard
        HttpSession session = req.getSession(false);
        if (session != null && session.getAttribute("membreConnecte") != null) {
            resp.sendRedirect(req.getContextPath() + "/dashboard");
            return;
        }

        // Générer token CSRF
        HttpSession newSession = req.getSession(true);
        String csrfToken = SecurityUtil.generateCsrfToken();
        newSession.setAttribute("csrfToken", csrfToken);
        req.setAttribute("csrfToken", csrfToken);

        req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String email    = req.getParameter("email");
        String password = req.getParameter("password");

        // Validation basique
        if (!SecurityUtil.isNotEmpty(email, password)) {
            req.setAttribute("error", "Email et mot de passe obligatoires.");
            req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, resp);
            return;
        }

        if (!SecurityUtil.isValidEmail(email)) {
            req.setAttribute("error", "Format d'email invalide.");
            req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, resp);
            return;
        }

        // Hashage du mot de passe
        String hashedPassword = SecurityUtil.sha256(password);

        // Recherche en base
        Membre membre = membreDAO.findByEmailAndPassword(email, hashedPassword);

        if (membre == null) {
            // Tentative avec mot de passe en clair (migration)
            membre = membreDAO.findByEmailAndPassword(email, password);
        }

        if (membre == null) {
            req.setAttribute("error", "Email ou mot de passe incorrect.");
            req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, resp);
            return;
        }

        if (!membre.isActif()) {
            req.setAttribute("error", "Votre compte est désactivé. Contactez l'administrateur.");
            req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, resp);
            return;
        }

        if (membre.getStatut() == Membre.Statut.RETRAITE) {
            req.setAttribute("error", "Votre compte est gelé (statut Retraité).");
            req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, resp);
            return;
        }

        // Créer la session
        HttpSession session = req.getSession(true);
        session.setAttribute("membreConnecte", membre);
        session.setAttribute("membreRole", RBACUtil.getRoleLabel(membre));
        session.setAttribute("lastAccessTime", System.currentTimeMillis());
        session.setMaxInactiveInterval(30 * 60); // 30 minutes

        // Redirection post-login
        String redirect = req.getParameter("redirect");
        if (redirect != null && !redirect.isBlank()
                && redirect.startsWith("/")
                && !redirect.contains("//")) {
            resp.sendRedirect(req.getContextPath() + redirect);
        } else {
            resp.sendRedirect(req.getContextPath() + "/dashboard");
        }
    }
}