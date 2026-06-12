package ma.fsbm.lias.filter;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.*;

import java.io.IOException;

/**
 * Filtre de timeout de session — expire après 30 minutes d'inactivité.
 */
@WebFilter("/*")
public class SessionTimeoutFilter implements Filter {

    private static final int TIMEOUT_MINUTES = 30;

    @Override
    public void doFilter(ServletRequest request, ServletResponse response,
                         FilterChain chain) throws IOException, ServletException {

        HttpServletRequest  req  = (HttpServletRequest)  request;
        HttpServletResponse resp = (HttpServletResponse) response;

        HttpSession session = req.getSession(false);

        if (session != null && !session.isNew()) {
            Long lastAccess = (Long) session.getAttribute("lastAccessTime");
            long now = System.currentTimeMillis();

            if (lastAccess != null) {
                long idleMinutes = (now - lastAccess) / 60000;
                if (idleMinutes >= TIMEOUT_MINUTES) {
                    session.invalidate();
                    resp.sendRedirect(req.getContextPath() + "/login?error=session_expiree");
                    return;
                }
            }
            session.setAttribute("lastAccessTime", now);
        } else if (session != null) {
            session.setAttribute("lastAccessTime", System.currentTimeMillis());
        }

        chain.doFilter(request, response);
    }
}