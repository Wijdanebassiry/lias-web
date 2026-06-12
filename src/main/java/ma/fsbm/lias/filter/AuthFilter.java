package ma.fsbm.lias.filter;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.*;
import ma.fsbm.lias.model.Membre;

import java.io.IOException;

/**
 * Filtre d'authentification et de contrôle d'accès.
 * Pages publiques accessibles sans login.
 */
@WebFilter("/*")
public class AuthFilter implements Filter {

    // URLs accessibles sans authentification
    private static final String[] PUBLIC_URLS = {
        "/login", "/logout", "/public", "/adhesion"
    };

    // Extensions de ressources statiques
    private static final String[] STATIC_EXT = {
        ".css", ".js", ".png", ".jpg", ".jpeg",
        ".gif", ".ico", ".svg", ".woff", ".woff2"
    };

    @Override
    public void doFilter(ServletRequest request, ServletResponse response,
                         FilterChain chain) throws IOException, ServletException {

        HttpServletRequest  req  = (HttpServletRequest)  request;
        HttpServletResponse resp = (HttpServletResponse) response;

        String path = req.getServletPath();

        // Laisser passer les ressources statiques
        for (String ext : STATIC_EXT) {
            if (path.endsWith(ext)) {
                chain.doFilter(request, response);
                return;
            }
        }

        // Laisser passer les URLs publiques
        for (String pub : PUBLIC_URLS) {
            if (path.startsWith(pub)) {
                chain.doFilter(request, response);
                return;
            }
        }

        // Vérifier la session
        HttpSession session = req.getSession(false);
        Membre membre = (session != null)
                ? (Membre) session.getAttribute("membreConnecte")
                : null;

        if (membre == null) {
            // Pas connecté → rediriger vers login
            resp.sendRedirect(req.getContextPath() + "/login?redirect=" +
                    java.net.URLEncoder.encode(path, "UTF-8"));
            return;
        }

        // Vérifier si le compte est actif
        if (!membre.isActif()) {
            session.invalidate();
            resp.sendRedirect(req.getContextPath() + "/login?error=compte_inactif");
            return;
        }

        // Retraité → accès bloqué sauf dashboard
        if (membre.getStatut() == Membre.Statut.RETRAITE
                && !path.equals("/dashboard") && !path.equals("/logout")) {
            resp.sendRedirect(req.getContextPath() + "/dashboard?error=acces_refuse");
            return;
        }

        // Headers de sécurité
        resp.setHeader("X-Content-Type-Options", "nosniff");
        resp.setHeader("X-Frame-Options", "SAMEORIGIN");
        resp.setHeader("X-XSS-Protection", "1; mode=block");

        chain.doFilter(request, response);
    }
}