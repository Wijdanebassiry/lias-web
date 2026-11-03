package ma.fsbm.lias.dao;

import ma.fsbm.lias.model.Evenement;
import ma.fsbm.lias.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * DAO pour la table `evenement`.
 * Règle LIAS : soft delete uniquement (actif = 0).
 */
public class EvenementDAO {

    // ── Lecture ─────────────────────────────────────────────

    public List<Evenement> findAll() {
        String sql = "SELECT ev.*, CONCAT(m.prenom, ' ', m.nom) AS organisateur_nom " +
                     "FROM evenement ev " +
                     "LEFT JOIN membre m ON ev.organisateur_id = m.id " +
                     "WHERE ev.actif = 1 ORDER BY ev.date_debut DESC";
        List<Evenement> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) list.add(map(rs));
        } catch (SQLException e) {
            throw new RuntimeException("Erreur findAll evenements", e);
        }
        return list;
    }
    /** §18 : recherche globale — par titre ou lieu. */
    public List<Evenement> search(String terme) {
        String sql = "SELECT ev.*, CONCAT(m.prenom, ' ', m.nom) AS organisateur_nom " +
                     "FROM evenement ev " +
                     "LEFT JOIN membre m ON ev.organisateur_id = m.id " +
                     "WHERE ev.actif = 1 AND (ev.titre LIKE ? OR ev.lieu LIKE ?) " +
                     "ORDER BY ev.date_debut DESC LIMIT 20";
        List<Evenement> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            String p = "%" + terme + "%";
            ps.setString(1, p); ps.setString(2, p);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(map(rs));
            }
        } catch (SQLException e) {
            throw new RuntimeException("Erreur search evenements", e);
        }
        return list;
    }

    public Evenement findById(int id) {
        String sql = "SELECT ev.*, CONCAT(m.prenom, ' ', m.nom) AS organisateur_nom " +
                     "FROM evenement ev " +
                     "LEFT JOIN membre m ON ev.organisateur_id = m.id " +
                     "WHERE ev.id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return map(rs);
        } catch (SQLException e) {
            throw new RuntimeException("Erreur findById evenement", e);
        }
        return null;
    }

    public List<Evenement> findAVenir() {
        String sql = "SELECT ev.*, CONCAT(m.prenom, ' ', m.nom) AS organisateur_nom " +
                     "FROM evenement ev " +
                     "LEFT JOIN membre m ON ev.organisateur_id = m.id " +
                     "WHERE ev.actif = 1 AND ev.date_debut >= CURDATE() " +
                     "ORDER BY ev.date_debut ASC LIMIT 5";
        List<Evenement> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) list.add(map(rs));
        } catch (SQLException e) {
            throw new RuntimeException("Erreur findAVenir evenements", e);
        }
        return list;
    }

    // ── Statistiques ─────────────────────────────────────────

    public int countTotal() {
        String sql = "SELECT COUNT(*) FROM evenement WHERE actif = 1";
        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) {
            throw new RuntimeException("Erreur countTotal evenements", e);
        }
        return 0;
    }

    public int countByStatut(Evenement.Statut statut) {
        String sql = "SELECT COUNT(*) FROM evenement WHERE statut = ? AND actif = 1";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, statut.name());
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) {
            throw new RuntimeException("Erreur countByStatut evenements", e);
        }
        return 0;
    }

    // ── Écriture ─────────────────────────────────────────────

    public void insert(Evenement ev) {
        String sql = "INSERT INTO evenement (titre, type, statut, date_debut, date_fin, lieu, description, url_programme, organisateur_id, actif) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, 1)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, ev.getTitre());
            ps.setString(2, ev.getType().name());
            ps.setString(3, ev.getStatut() != null ? ev.getStatut().name() : Evenement.Statut.PLANIFIE.name());
            if (ev.getDateDebut() != null) ps.setDate(4, new java.sql.Date(ev.getDateDebut().getTime()));
            else ps.setNull(4, Types.DATE);
            if (ev.getDateFin() != null) ps.setDate(5, new java.sql.Date(ev.getDateFin().getTime()));
            else ps.setNull(5, Types.DATE);
            ps.setString(6, ev.getLieu());
            ps.setString(7, ev.getDescription());
            ps.setString(8, ev.getUrlProgramme());
            ps.setInt(9, ev.getOrganisateurId());
            ps.executeUpdate();
            ResultSet keys = ps.getGeneratedKeys();
            if (keys.next()) ev.setId(keys.getInt(1));
        } catch (SQLException e) {
            throw new RuntimeException("Erreur insertion evenement", e);
        }
    }

    public void update(Evenement ev) {
        String sql = "UPDATE evenement SET titre=?, type=?, statut=?, date_debut=?, date_fin=?, lieu=?, description=?, url_programme=?, organisateur_id=? WHERE id=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, ev.getTitre());
            ps.setString(2, ev.getType().name());
            ps.setString(3, ev.getStatut().name());
            if (ev.getDateDebut() != null) ps.setDate(4, new java.sql.Date(ev.getDateDebut().getTime()));
            else ps.setNull(4, Types.DATE);
            if (ev.getDateFin() != null) ps.setDate(5, new java.sql.Date(ev.getDateFin().getTime()));
            else ps.setNull(5, Types.DATE);
            ps.setString(6, ev.getLieu());
            ps.setString(7, ev.getDescription());
            ps.setString(8, ev.getUrlProgramme());
            ps.setInt(9, ev.getOrganisateurId());
            ps.setInt(10, ev.getId());
            ps.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Erreur update evenement", e);
        }
    }

    public void softDelete(int id) {
        String sql = "UPDATE evenement SET actif = 0 WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Erreur softDelete evenement", e);
        }
    }

    // ── Helpers ──────────────────────────────────────────────

    private Evenement map(ResultSet rs) throws SQLException {
        Evenement ev = new Evenement();
        ev.setId(rs.getInt("id"));
        ev.setTitre(rs.getString("titre"));
        String typeStr = rs.getString("type");
        if (typeStr != null) ev.setType(Evenement.Type.valueOf(typeStr));
        String statutStr = rs.getString("statut");
        if (statutStr != null) ev.setStatut(Evenement.Statut.valueOf(statutStr));
        ev.setDateDebut(rs.getDate("date_debut"));
        ev.setDateFin(rs.getDate("date_fin"));
        ev.setLieu(rs.getString("lieu"));
        ev.setDescription(rs.getString("description"));
        ev.setUrlProgramme(rs.getString("url_programme"));
        ev.setActif(rs.getInt("actif") == 1);
        ev.setCreatedAt(rs.getTimestamp("created_at"));
        ev.setOrganisateurId(rs.getInt("organisateur_id"));
        ev.setOrganisateurNom(rs.getString("organisateur_nom"));
        return ev;
    }
}