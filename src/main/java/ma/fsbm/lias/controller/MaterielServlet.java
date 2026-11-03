package ma.fsbm.lias.controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;
import ma.fsbm.lias.dao.DistributionMaterielDAO;
import ma.fsbm.lias.dao.MaterielDAO;
import ma.fsbm.lias.dao.MembreDAO;
import ma.fsbm.lias.model.Materiel;
import ma.fsbm.lias.model.Membre;

import java.io.IOException;
import java.text.SimpleDateFormat;

@WebServlet("/materiel")
public class MaterielServlet extends HttpServlet {

    private final MaterielDAO dao             = new MaterielDAO();
    private final MembreDAO   membreDAO       = new MembreDAO();
    private final DistributionMaterielDAO distribDAO = new DistributionMaterielDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getParameter("action");
        if (action == null) action = "list";

        try {
            switch (action) {
                case "new":
                    req.setAttribute("materiel", new Materiel());
                    req.setAttribute("membres", membreDAO.findAll());
                    req.getRequestDispatcher("/WEB-INF/views/materiel/form.jsp").forward(req, resp);
                    break;
                case "edit":
                    int idEdit = Integer.parseInt(req.getParameter("id"));
                    req.setAttribute("materiel", dao.findById(idEdit));
                    req.setAttribute("membres", membreDAO.findAll());
                    req.setAttribute("distributions", distribDAO.findByMateriel(idEdit));
                    req.getRequestDispatcher("/WEB-INF/views/materiel/form.jsp").forward(req, resp);
                    break;
                case "delete":
                    dao.softDelete(Integer.parseInt(req.getParameter("id")));
                    resp.sendRedirect(req.getContextPath() + "/materiel?success=deleted");
                    break;
                case "distributions":
                    // §14 : historique complet "qui a reçu quoi"
                    req.setAttribute("distributions", distribDAO.findAll());
                    req.getRequestDispatcher("/WEB-INF/views/materiel/distributions.jsp").forward(req, resp);
                    break;
                case "qui-na-pas-recu":
                    // §14 : "qui n'a pas reçu" (filtre optionnel par catégorie)
                    String categorie = req.getParameter("categorie");
                    java.util.List<Integer> ids = distribDAO.membresNAyantJamaisRecu(categorie);
                    java.util.List<Membre> tousActifs = membreDAO.findAll();
                    java.util.List<Membre> nAyantPasRecu = new java.util.ArrayList<>();
                    for (Membre mb : tousActifs) {
                        if (mb.isActif() && ids.contains(mb.getId())) nAyantPasRecu.add(mb);
                    }
                    req.setAttribute("membresNAyantPasRecu", nAyantPasRecu);
                    req.setAttribute("categorie", categorie);
                    req.getRequestDispatcher("/WEB-INF/views/materiel/qui-na-pas-recu.jsp").forward(req, resp);
                    break;
                default:
                    req.setAttribute("materiels", dao.findAll());
                    req.setAttribute("totalMateriel",   dao.countTotal());
                    req.setAttribute("disponible",      dao.countDisponible());
                    req.setAttribute("affecte",         dao.countAffecte());
                    req.getRequestDispatcher("/WEB-INF/views/materiel/list.jsp").forward(req, resp);
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String idParam = req.getParameter("id");
        boolean isNew  = (idParam == null || idParam.isBlank());

        Materiel m = new Materiel();
        if (!isNew) m.setId(Integer.parseInt(idParam));
        m.setNom(req.getParameter("nom"));
        m.setReference(req.getParameter("reference"));
        m.setDescription(req.getParameter("description"));

        String cat = req.getParameter("categorie");
        if (cat != null && !cat.isBlank()) m.setCategorie(Materiel.Categorie.valueOf(cat));
        else m.setCategorie(Materiel.Categorie.AUTRE);

        String st = req.getParameter("statut");
        if (st != null && !st.isBlank()) m.setStatut(Materiel.Statut.valueOf(st));
        else m.setStatut(Materiel.Statut.DISPONIBLE);

        String valStr = req.getParameter("valeur");
        if (valStr != null && !valStr.isBlank()) m.setValeur(Double.parseDouble(valStr));

        String affStr = req.getParameter("affecteA");
        if (affStr != null && !affStr.isBlank()) m.setAffecteA(Integer.parseInt(affStr));

        try {
            String dateStr = req.getParameter("dateAcquisition");
            if (dateStr != null && !dateStr.isBlank())
                m.setDateAcquisition(new SimpleDateFormat("yyyy-MM-dd").parse(dateStr));
        } catch (Exception ignored) {}

        if (m.getNom() == null || m.getNom().isBlank()) {
            req.setAttribute("erreur", "Le nom est obligatoire.");
            req.setAttribute("materiel", m);
            req.setAttribute("membres", membreDAO.findAll());
            req.getRequestDispatcher("/WEB-INF/views/materiel/form.jsp").forward(req, resp);
            return;
        }

        // §14 : détecter un changement d'affectation pour historiser la distribution
        Materiel ancien = isNew ? null : dao.findById(m.getId());

        if (isNew) {
            dao.insert(m);
        } else {
            dao.update(m);
        }

        // Si une nouvelle affectation est faite (ou changée), enregistrer la distribution
        boolean affectationChangee = m.getAffecteA() > 0
                && (ancien == null || ancien.getAffecteA() != m.getAffecteA());
        boolean retourSansNouvelleAffectation = m.getAffecteA() == 0
                && ancien != null && ancien.getAffecteA() > 0;

        if (affectationChangee) {
            Membre connecte = (Membre) req.getSession().getAttribute("membreConnecte");
            int responsableId = connecte != null ? connecte.getId() : 0;
            distribDAO.distribuer(m.getId(), m.getAffecteA(), responsableId,
                    "Affectation depuis la fiche matériel");
        } else if (retourSansNouvelleAffectation) {
            distribDAO.retourner(m.getId(), "Retour de matériel — plus affecté");
        }

        resp.sendRedirect(req.getContextPath() + "/materiel?success=ok");
    }
}