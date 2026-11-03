package ma.fsbm.lias.controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;
import ma.fsbm.lias.dao.EquipeDAO;
import ma.fsbm.lias.dao.EvenementDAO;
import ma.fsbm.lias.dao.MembreDAO;
import ma.fsbm.lias.dao.PublicationDAO;
import ma.fsbm.lias.model.Equipe;

import java.io.IOException;
import java.util.List;

@WebServlet("/public")
public class PublicServlet extends HttpServlet {

    private final MembreDAO      membreDAO      = new MembreDAO();
    private final PublicationDAO publicationDAO = new PublicationDAO();
    private final EvenementDAO   evenementDAO   = new EvenementDAO();
    private final EquipeDAO      equipeDAO      = new EquipeDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String page = req.getParameter("page");
        if (page == null) page = "accueil";

        switch (page) {
            case "equipes":
                // §2.1 : les visiteurs consultent les équipes du laboratoire (nom, description, membres)
                List<Equipe> equipes = equipeDAO.findAll();
                for (Equipe eq : equipes) {
                    eq.setMembres(membreDAO.findByEquipe(eq.getId()));
                }
                req.setAttribute("equipes", equipes);
                req.getRequestDispatcher("/WEB-INF/views/public/equipes.jsp").forward(req, resp);
                break;
            case "publications":
                req.setAttribute("publications", publicationDAO.findAll());
                req.setAttribute("totalPublications", publicationDAO.countTotal());
                req.getRequestDispatcher("/WEB-INF/views/public/publications.jsp").forward(req, resp);
                break;
            case "evenements":
                req.setAttribute("evenements", evenementDAO.findAll());
                req.setAttribute("aVenir", evenementDAO.findAVenir());
                req.getRequestDispatcher("/WEB-INF/views/public/evenements.jsp").forward(req, resp);
                break;
            default:
                req.setAttribute("totalMembres",      membreDAO.countTotal());
                req.setAttribute("totalPublications", publicationDAO.countTotal());
                req.setAttribute("totalEvenements",   evenementDAO.countTotal());
                req.setAttribute("totalEquipes",      equipeDAO.countTotal());
                req.setAttribute("evenementsAVenir",  evenementDAO.findAVenir());
                req.setAttribute("dernieresPubs",     publicationDAO.findAll());
                req.getRequestDispatcher("/WEB-INF/views/public/accueil.jsp").forward(req, resp);
        }
    }
}