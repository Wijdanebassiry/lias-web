package ma.fsbm.lias.controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import ma.fsbm.lias.dao.EquipeDAO;
import ma.fsbm.lias.dao.MembreDAO;
import ma.fsbm.lias.dao.PublicationDAO;
import ma.fsbm.lias.dao.EvenementDAO;
import ma.fsbm.lias.model.Equipe;
import ma.fsbm.lias.model.Membre;

import java.io.IOException;
import java.util.List;

@jakarta.servlet.annotation.WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

    private final EquipeDAO      equipeDAO      = new EquipeDAO();
    private final MembreDAO      membreDAO      = new MembreDAO();
    private final PublicationDAO publicationDAO = new PublicationDAO();
    private final EvenementDAO   evenementDAO   = new EvenementDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        Membre connecte = (Membre) req.getSession().getAttribute("membreConnecte");

        // §2.C Doctorant → espace restreint (uniquement ses publications)
        if (connecte != null && connecte.getStatut() == Membre.Statut.DOCTORANT) {
            req.setAttribute("mesPublications", publicationDAO.findByMembre(connecte.getId()));
            req.getRequestDispatcher("/WEB-INF/views/dashboard_doctorant.jsp").forward(req, resp);
            return;
        }

        // §2.B Associé → espace limité (consultation + événements + publications)
        if (connecte != null && connecte.getStatut() == Membre.Statut.ASSOCIE) {
            req.setAttribute("totalPublications", publicationDAO.countTotal());
            req.setAttribute("totalEvenements",   evenementDAO.countTotal());
            req.setAttribute("evenementsAVenir",  evenementDAO.findAVenir());
            req.setAttribute("statsParAnnee",     publicationDAO.statsParAnnee());
            req.getRequestDispatcher("/WEB-INF/views/dashboard_associe.jsp").forward(req, resp);
            return;
        }

        // Membres permanents / gouvernance → dashboard complet
        List<Equipe> equipes = equipeDAO.findAll();
        for (Equipe eq : equipes) {
            eq.setMembres(membreDAO.findByEquipe(eq.getId()));
        }
        req.setAttribute("equipes", equipes);

        // Statistiques calculées en temps réel depuis la base
        req.setAttribute("totalMembres",      membreDAO.countTotal());
        req.setAttribute("totalPublications", publicationDAO.countTotal());
        req.setAttribute("totalEvenements",   evenementDAO.countTotal());
        req.setAttribute("totalEquipes",      equipeDAO.countTotal());

        // Widgets : publications récentes et événements à venir
        req.setAttribute("recentPublications", publicationDAO.findAll());
        req.setAttribute("prochainEvenements", evenementDAO.findAVenir());

        req.getRequestDispatcher("/WEB-INF/views/dashboard.jsp").forward(req, resp);
    }
}