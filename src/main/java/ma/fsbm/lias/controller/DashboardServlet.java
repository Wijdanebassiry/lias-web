package ma.fsbm.lias.controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import ma.fsbm.lias.dao.EvenementDAO;
import ma.fsbm.lias.dao.MembreDAO;
import ma.fsbm.lias.dao.PublicationDAO;
import ma.fsbm.lias.model.Evenement;
import ma.fsbm.lias.model.Membre;

import java.io.IOException;

/**
 * Servlet du tableau de bord principal.
 */
@jakarta.servlet.annotation.WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

    private final MembreDAO      membreDAO      = new MembreDAO();
    private final PublicationDAO publicationDAO = new PublicationDAO();
    private final EvenementDAO   evenementDAO   = new EvenementDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // Stats membres
        req.setAttribute("totalMembres",    membreDAO.countTotal());
        req.setAttribute("permanents",      membreDAO.countByStatut(Membre.Statut.PERMANENT));
        req.setAttribute("doctorants",      membreDAO.countByStatut(Membre.Statut.DOCTORANT));
        req.setAttribute("associes",        membreDAO.countByStatut(Membre.Statut.ASSOCIE));

        // Stats publications
        req.setAttribute("totalPublications", publicationDAO.countTotal());
        req.setAttribute("statsParAnnee",     publicationDAO.statsParAnnee());

        // Stats événements
        req.setAttribute("totalEvenements",   evenementDAO.countTotal());
        req.setAttribute("evenementsAVenir",  evenementDAO.findAVenir());
        req.setAttribute("planifies",         evenementDAO.countByStatut(Evenement.Statut.PLANIFIE));

        req.getRequestDispatcher("/WEB-INF/views/dashboard.jsp").forward(req, resp);
    }
}