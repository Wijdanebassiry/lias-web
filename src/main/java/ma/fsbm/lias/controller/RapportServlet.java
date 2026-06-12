package ma.fsbm.lias.controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;
import ma.fsbm.lias.dao.EvenementDAO;
import ma.fsbm.lias.dao.MembreDAO;
import ma.fsbm.lias.dao.PublicationDAO;
import ma.fsbm.lias.model.Membre;

import java.io.IOException;
import java.util.Calendar;

@WebServlet("/rapport")
public class RapportServlet extends HttpServlet {

    private final MembreDAO      membreDAO      = new MembreDAO();
    private final PublicationDAO publicationDAO = new PublicationDAO();
    private final EvenementDAO   evenementDAO   = new EvenementDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        int annee = Calendar.getInstance().get(Calendar.YEAR);
        String anneeParam = req.getParameter("annee");
        if (anneeParam != null && !anneeParam.isBlank()) {
            try { annee = Integer.parseInt(anneeParam); } catch (Exception ignored) {}
        }

        // Membres
        req.setAttribute("annee",             annee);
        req.setAttribute("totalMembres",      membreDAO.countTotal());
        req.setAttribute("permanents",        membreDAO.countByStatut(Membre.Statut.PERMANENT));
        req.setAttribute("doctorants",        membreDAO.countByStatut(Membre.Statut.DOCTORANT));
        req.setAttribute("associes",          membreDAO.countByStatut(Membre.Statut.ASSOCIE));
        req.setAttribute("membres",           membreDAO.findAll());

        // Publications
        req.setAttribute("totalPublications", publicationDAO.countTotal());
        req.setAttribute("pubsAnnee",         publicationDAO.findByAnnee(annee));
        req.setAttribute("pubsAnneeCount",    publicationDAO.countByAnnee(annee));
        req.setAttribute("statsParAnnee",     publicationDAO.statsParAnnee());
        req.setAttribute("allPubs",           publicationDAO.findAll());

        // Événements
        req.setAttribute("totalEvenements",   evenementDAO.countTotal());
        req.setAttribute("evenements",        evenementDAO.findAll());

        req.getRequestDispatcher("/WEB-INF/views/rapport/rapport.jsp").forward(req, resp);
    }
}