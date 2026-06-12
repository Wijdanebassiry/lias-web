package ma.fsbm.lias.dao;

import ma.fsbm.lias.model.RoleMembre;
import ma.fsbm.lias.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class RoleMembreDAO {

    public List<RoleMembre> findAll() {
        String sql = "SELECT r.*, CONCAT(m.prenom,' ',m.nom) AS membre_nom " +
                     "FROM role_membre r " +
                     "JOIN membre m ON r.membre_id = m.id " +
                     "ORDER BY r.date_fin IS NULL DESC, r.date_debut DESC";
        List<RoleMembre> list = new ArrayList<>();
        try (Connection c = DBConnection.getConnection();
             Statement st = c.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) list.add(map(rs));
        } catch (SQLException e) {
            throw new RuntimeException("Erreur findAll roles", e);
        }
        return list;
    }

    public List<RoleMembre> findActuels() {
        String sql = "SELECT r.*, CONCAT(m.prenom,' ',m.nom) AS membre_nom " +
                     "FROM role_membre r " +
                     "JOIN membre m ON r.membre_id = m.id " +
                     "WHERE r.date_fin IS NULL " +
                     "ORDER BY r.role ASC";
        List<RoleMembre> list = new ArrayList<>();
        try (Connection c = DBConnection.getConnection();
             Statement st = c.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) list.add(map(rs));
        } catch (SQLException e) {
            throw new RuntimeException("Erreur findActuels roles", e);
        }
        return list;
    }

    public List<RoleMembre> findByMembre(int membreId) {
        String sql = "SELECT r.*, CONCAT(m.prenom,' ',m.nom) AS membre_nom " +
                     "FROM role_membre r " +
                     "JOIN membre m ON r.membre_id = m.id " +
                     "WHERE r.membre_id = ? ORDER BY r.date_debut DESC";
        List<RoleMembre> list = new ArrayList<>();
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, membreId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(map(rs));
        } catch (SQLException e) {
            throw new RuntimeException("Erreur findByMembre roles", e);
        }
        return list;
    }

    public void insert(RoleMembre r) {
        // Clôturer l'ancien rôle actuel du membre si même type
        String cloture = "UPDATE role_membre SET date_fin = ? WHERE membre_id = ? AND role = ? AND date_fin IS NULL";
        String insert  = "INSERT INTO role_membre (membre_id, role, date_debut, commentaire) VALUES (?,?,?,?)";
        try (Connection c = DBConnection.getConnection()) {
            // Clôture
            PreparedStatement ps1 = c.prepareStatement(cloture);
            ps1.setDate(1, new java.sql.Date(r.getDateDebut().getTime()));
            ps1.setInt(2, r.getMembreId());
            ps1.setString(3, r.getRole().name());
            ps1.executeUpdate();
            // Insertion
            PreparedStatement ps2 = c.prepareStatement(insert, Statement.RETURN_GENERATED_KEYS);
            ps2.setInt(1, r.getMembreId());
            ps2.setString(2, r.getRole().name());
            ps2.setDate(3, new java.sql.Date(r.getDateDebut().getTime()));
            ps2.setString(4, r.getCommentaire());
            ps2.executeUpdate();
            ResultSet keys = ps2.getGeneratedKeys();
            if (keys.next()) r.setId(keys.getInt(1));
        } catch (SQLException e) {
            throw new RuntimeException("Erreur insert role", e);
        }
    }

    public void cloturerRole(int id) {
        String sql = "UPDATE role_membre SET date_fin = CURDATE() WHERE id = ?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Erreur cloturerRole", e);
        }
    }

    private RoleMembre map(ResultSet rs) throws SQLException {
        RoleMembre r = new RoleMembre();
        r.setId(rs.getInt("id"));
        r.setMembreId(rs.getInt("membre_id"));
        r.setMembreNom(rs.getString("membre_nom"));
        String role = rs.getString("role");
        if (role != null) r.setRole(RoleMembre.Role.valueOf(role));
        r.setDateDebut(rs.getDate("date_debut"));
        r.setDateFin(rs.getDate("date_fin"));
        r.setCommentaire(rs.getString("commentaire"));
        return r;
    }
}