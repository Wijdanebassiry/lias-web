package ma.fsbm.lias.filter;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.*;
import ma.fsbm.lias.model.Membre;

import java.io.IOException;

@WebFilter("/*")
public class AuthFilter implements Filter {

    private static final String[] PUBLIC_URLS = { "/login", "/logout", "/public" };

    private static final String[] STATIC_EXT = {
        ".css", ".js", ".png", ".jpg", ".jpeg",
        ".gif", ".ico", ".svg", ".woff", ".woff2"
    };

    // Modules accessibles aux ASSOCIÉS
    private static final String[] ASSOCIE_ALLOWED = {
        "/dashboard", "/publications", "/evenements",
        "/messages", "/profil", "/notifications", "/recherche", "/calendrier"
    };

    // Modules accessibles aux DOCTORANTS (§2.C + §13 communication interne)
    private static final String[] DOCTORANT_ALLOWED = {
        "/dashboard", "/publications", "/evenements",
        "/messages",       // ✅ §13 : discussions entre membres
        "/profil", "/notifications", "/recherche", "/calendrier"
    };

    @Override
    public void doFilter(ServletRequest request, ServletResponse response,
                         FilterChain chain) throws IOException, ServletException {

        HttpServletRequest  req  = (HttpServletRequest)  request;
        HttpServletResponse resp = (HttpServletResponse) response;
        String path = req.getServletPath();

        for (String ext : STATIC_EXT) {
            if (path.endsWith(ext)) { chain.doFilter(request, response); return; }
        }
        for (String pub : PUBLIC_URLS) {
            if (path.startsWith(pub)) { chain.doFilter(request, response); return; }
        }

        if (path.equals("/adhesion")) {
            String action = req.getParameter("action");
            boolean estSoumission = "POST".equalsIgnoreCase(req.getMethod()) || "new".equals(action);
            if (estSoumission) { chain.doFilter(request, response); return; }
        }

        HttpSession session = req.getSession(false);
        Membre membre = (session != null) ? (Membre) session.getAttribute("membreConnecte") : null;

        if (membre == null) {
            resp.sendRedirect(req.getContextPath() + "/login?redirect=" +
                    java.net.URLEncoder.encode(path, "UTF-8"));
            return;
        }

        // §8.1 Retraité → compte gelé
        if (membre.getStatut() == Membre.Statut.RETRAITE) {
            session.invalidate();
            resp.sendRedirect(req.getContextPath() + "/login?error=compte_gele");
            return;
        }

        // §8.2 Ancien → compte désactivé
        if (!membre.isActif() || membre.getStatut() == Membre.Statut.ANCIEN) {
            session.invalidate();
            resp.sendRedirect(req.getContextPath() + "/login?error=compte_desactive");
            return;
        }

        // §2.C Doctorant → accès limité
        if (membre.getStatut() == Membre.Statut.DOCTORANT) {
            if (!isAllowed(path, DOCTORANT_ALLOWED)) {
                resp.sendRedirect(req.getContextPath() + "/dashboard?error=access_denied");
                return;
            }
        }

        // §2.B Associé → accès limité
        if (membre.getStatut() == Membre.Statut.ASSOCIE) {
            if (!isAllowed(path, ASSOCIE_ALLOWED)) {
                resp.sendRedirect(req.getContextPath() + "/dashboard?error=access_denied");
                return;
            }
        }

        resp.setHeader("X-Content-Type-Options", "nosniff");
        resp.setHeader("X-Frame-Options", "SAMEORIGIN");
        resp.setHeader("X-XSS-Protection", "1; mode=block");

        chain.doFilter(request, response);
    }

    private boolean isAllowed(String path, String[] allowed) {
        for (String a : allowed) { if (path.startsWith(a)) return true; }
        return false;
    }
}