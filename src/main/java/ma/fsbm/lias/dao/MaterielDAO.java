package ma.fsbm.lias.dao;

import ma.fsbm.lias.model.Materiel;
import ma.fsbm.lias.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class MaterielDAO {

    public List<Materiel> findAll() {
        String sql = "SELECT m.*, CONCAT(mb.prenom,' ',mb.nom) AS affecte_nom " +
                     "FROM materiel m LEFT JOIN membre mb ON m.affecte_a = mb.id " +
                     "WHERE m.actif=1 ORDER BY m.nom";
        List<Materiel> list = new ArrayList<>();
        try (Connection c = DBConnection.getConnection();
             Statement st = c.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) list.add(map(rs));
        } catch (SQLException e) {
            throw new RuntimeException("Erreur findAll materiel", e);
        }
        return list;
    }

    public Materiel findById(int id) {
        String sql = "SELECT m.*, CONCAT(mb.prenom,' ',mb.nom) AS affecte_nom " +
                     "FROM materiel m LEFT JOIN membre mb ON m.affecte_a = mb.id WHERE m.id=?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return map(rs);
        } catch (SQLException e) {
            throw new RuntimeException("Erreur findById materiel", e);
        }
        return null;
    }

    public int countTotal()       { return count("SELECT COUNT(*) FROM materiel WHERE actif=1"); }
    public int countDisponible()  { return count("SELECT COUNT(*) FROM materiel WHERE statut='DISPONIBLE' AND actif=1"); }
    public int countAffecte()     { return count("SELECT COUNT(*) FROM materiel WHERE statut='AFFECTE' AND actif=1"); }

    private int count(String sql) {
        try (Connection c = DBConnection.getConnection();
             Statement st = c.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) {
            throw new RuntimeException("Erreur count materiel", e);
        }
        return 0;
    }

    public void insert(Materiel m) {
        String sql = "INSERT INTO materiel (nom,reference,categorie,statut,date_acquisition,valeur,description,affecte_a,actif) VALUES (?,?,?,?,?,?,?,?,1)";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, m.getNom());
            ps.setString(2, m.getReference());
            ps.setString(3, m.getCategorie().name());
            ps.setString(4, m.getStatut().name());
            if (m.getDateAcquisition() != null)
                ps.setDate(5, new java.sql.Date(m.getDateAcquisition().getTime()));
            else ps.setNull(5, Types.DATE);
            ps.setDouble(6, m.getValeur());
            ps.setString(7, m.getDescription());
            if (m.getAffecteA() > 0) ps.setInt(8, m.getAffecteA());
            else ps.setNull(8, Types.INTEGER);
            ps.executeUpdate();
            ResultSet keys = ps.getGeneratedKeys();
            if (keys.next()) m.setId(keys.getInt(1));
        } catch (SQLException e) {
            throw new RuntimeException("Erreur insert materiel", e);
        }
    }

    public void update(Materiel m) {
        String sql = "UPDATE materiel SET nom=?,reference=?,categorie=?,statut=?,date_acquisition=?,valeur=?,description=?,affecte_a=? WHERE id=?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, m.getNom());
            ps.setString(2, m.getReference());
            ps.setString(3, m.getCategorie().name());
            ps.setString(4, m.getStatut().name());
            if (m.getDateAcquisition() != null)
                ps.setDate(5, new java.sql.Date(m.getDateAcquisition().getTime()));
            else ps.setNull(5, Types.DATE);
            ps.setDouble(6, m.getValeur());
            ps.setString(7, m.getDescription());
            if (m.getAffecteA() > 0) ps.setInt(8, m.getAffecteA());
            else ps.setNull(8, Types.INTEGER);
            ps.setInt(9, m.getId());
            ps.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Erreur update materiel", e);
        }
    }

    public void softDelete(int id) {
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement("UPDATE materiel SET actif=0 WHERE id=?")) {
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Erreur softDelete materiel", e);
        }
    }

    private Materiel map(ResultSet rs) throws SQLException {
        Materiel m = new Materiel();
        m.setId(rs.getInt("id"));
        m.setNom(rs.getString("nom"));
        m.setReference(rs.getString("reference"));
        String cat = rs.getString("categorie");
        if (cat != null) m.setCategorie(Materiel.Categorie.valueOf(cat));
        String st = rs.getString("statut");
        if (st != null) m.setStatut(Materiel.Statut.valueOf(st));
        m.setDateAcquisition(rs.getDate("date_acquisition"));
        m.setValeur(rs.getDouble("valeur"));
        m.setDescription(rs.getString("description"));
        m.setAffecteA(rs.getInt("affecte_a"));
        m.setAffecteANom(rs.getString("affecte_nom"));
        m.setActif(rs.getInt("actif") == 1);
        m.setCreatedAt(rs.getTimestamp("created_at"));
        return m;
    }
}