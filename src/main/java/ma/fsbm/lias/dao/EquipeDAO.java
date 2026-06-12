package ma.fsbm.lias.dao;

import ma.fsbm.lias.model.Equipe;
import ma.fsbm.lias.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class EquipeDAO {

    public List<Equipe> findAll() {
        String sql = "SELECT e.*, COUNT(m.id) AS nb_membres " +
                     "FROM equipe e " +
                     "LEFT JOIN membre m ON m.equipe_id = e.id AND m.actif = 1 " +
                     "WHERE e.actif = 1 GROUP BY e.id ORDER BY e.nom";
        List<Equipe> list = new ArrayList<>();
        try (Connection c = DBConnection.getConnection();
             Statement st = c.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) list.add(map(rs));
        } catch (SQLException e) {
            throw new RuntimeException("Erreur findAll equipes", e);
        }
        return list;
    }

    public Equipe findById(int id) {
        String sql = "SELECT e.*, COUNT(m.id) AS nb_membres " +
                     "FROM equipe e " +
                     "LEFT JOIN membre m ON m.equipe_id = e.id AND m.actif = 1 " +
                     "WHERE e.id = ? GROUP BY e.id";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return map(rs);
        } catch (SQLException e) {
            throw new RuntimeException("Erreur findById equipe", e);
        }
        return null;
    }

    public int countTotal() {
        String sql = "SELECT COUNT(*) FROM equipe WHERE actif = 1";
        try (Connection c = DBConnection.getConnection();
             Statement st = c.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) {
            throw new RuntimeException("Erreur countTotal equipes", e);
        }
        return 0;
    }

    public void insert(Equipe eq) {
        String sql = "INSERT INTO equipe (nom, description, actif) VALUES (?, ?, 1)";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, eq.getNom());
            ps.setString(2, eq.getDescription());
            ps.executeUpdate();
            ResultSet keys = ps.getGeneratedKeys();
            if (keys.next()) eq.setId(keys.getInt(1));
        } catch (SQLException e) {
            throw new RuntimeException("Erreur insert equipe", e);
        }
    }

    public void update(Equipe eq) {
        String sql = "UPDATE equipe SET nom=?, description=? WHERE id=?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, eq.getNom());
            ps.setString(2, eq.getDescription());
            ps.setInt(3, eq.getId());
            ps.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Erreur update equipe", e);
        }
    }

    public void softDelete(int id) {
        String sql = "UPDATE equipe SET actif = 0 WHERE id = ?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Erreur softDelete equipe", e);
        }
    }

    private Equipe map(ResultSet rs) throws SQLException {
        Equipe eq = new Equipe();
        eq.setId(rs.getInt("id"));
        eq.setNom(rs.getString("nom"));
        eq.setDescription(rs.getString("description"));
        eq.setActif(rs.getInt("actif") == 1);
        eq.setCreatedAt(rs.getTimestamp("created_at"));
        eq.setNbMembres(rs.getInt("nb_membres"));
        return eq;
    }
}