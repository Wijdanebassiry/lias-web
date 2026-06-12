package ma.fsbm.lias.dao;

import ma.fsbm.lias.model.Membre;
import ma.fsbm.lias.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class MembreDAO {

    // ── Authentification ────────────────────────────────────

    public Membre authenticate(String email, String motDePasseHash) {
        String sql = "SELECT m.*, e.nom AS equipe_nom, " +
                     "(SELECT r.role FROM role_membre r WHERE r.membre_id = m.id AND r.date_fin IS NULL ORDER BY r.id DESC LIMIT 1) AS role_actuel " +
                     "FROM membre m LEFT JOIN equipe e ON m.equipe_id = e.id " +
                     "WHERE m.email = ? AND m.mot_de_passe = ? AND m.actif = 1";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, email);
            ps.setString(2, motDePasseHash);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return map(rs);
        } catch (SQLException e) {
            throw new RuntimeException("Erreur authentification", e);
        }
        return null;
    }

    public Membre findByEmailAndPassword(String email, String password) {
        String sql = "SELECT m.*, e.nom AS equipe_nom, " +
                     "(SELECT r.role FROM role_membre r WHERE r.membre_id = m.id AND r.date_fin IS NULL ORDER BY r.id DESC LIMIT 1) AS role_actuel " +
                     "FROM membre m " +
                     "LEFT JOIN equipe e ON m.equipe_id = e.id " +
                     "WHERE m.email = ? AND m.mot_de_passe = ? AND m.actif = 1";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, email);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return map(rs);
        } catch (SQLException e) {
            throw new RuntimeException("Erreur findByEmailAndPassword", e);
        }
        return null;
    }

    // ── Lecture ─────────────────────────────────────────────

    public List<Membre> findAll() {
        String sql = "SELECT m.*, e.nom AS equipe_nom, " +
                     "(SELECT r.role FROM role_membre r WHERE r.membre_id = m.id AND r.date_fin IS NULL ORDER BY r.id DESC LIMIT 1) AS role_actuel " +
                     "FROM membre m LEFT JOIN equipe e ON m.equipe_id = e.id " +
                     "WHERE m.actif = 1 ORDER BY m.nom, m.prenom";
        List<Membre> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) list.add(map(rs));
        } catch (SQLException e) {
            throw new RuntimeException("Erreur findAll membres", e);
        }
        return list;
    }

    public Membre findById(int id) {
        String sql = "SELECT m.*, e.nom AS equipe_nom, " +
                     "(SELECT r.role FROM role_membre r WHERE r.membre_id = m.id AND r.date_fin IS NULL ORDER BY r.id DESC LIMIT 1) AS role_actuel " +
                     "FROM membre m LEFT JOIN equipe e ON m.equipe_id = e.id WHERE m.id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return map(rs);
        } catch (SQLException e) {
            throw new RuntimeException("Erreur findById membre", e);
        }
        return null;
    }

    public List<Membre> findByStatut(Membre.Statut statut) {
        String sql = "SELECT m.*, e.nom AS equipe_nom, " +
                     "(SELECT r.role FROM role_membre r WHERE r.membre_id = m.id AND r.date_fin IS NULL ORDER BY r.id DESC LIMIT 1) AS role_actuel " +
                     "FROM membre m LEFT JOIN equipe e ON m.equipe_id = e.id " +
                     "WHERE m.statut = ? AND m.actif = 1 ORDER BY m.nom";
        List<Membre> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, statut.name());
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(map(rs));
        } catch (SQLException e) {
            throw new RuntimeException("Erreur findByStatut membres", e);
        }
        return list;
    }

    // ── Statistiques ─────────────────────────────────────────

    public int countByStatut(Membre.Statut statut) {
        String sql = "SELECT COUNT(*) FROM membre WHERE statut = ? AND actif = 1";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, statut.name());
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) {
            throw new RuntimeException("Erreur countByStatut", e);
        }
        return 0;
    }

    public int countTotal() {
        String sql = "SELECT COUNT(*) FROM membre WHERE actif = 1";
        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) {
            throw new RuntimeException("Erreur countTotal membres", e);
        }
        return 0;
    }

    // ── Écriture ─────────────────────────────────────────────

    public void insert(Membre m) {
        String sql = "INSERT INTO membre (nom, prenom, email, mot_de_passe, statut, etablissement, bio, equipe_id, actif) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?, ?, 1)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, m.getNom());
            ps.setString(2, m.getPrenom());
            ps.setString(3, m.getEmail());
            ps.setString(4, m.getMotDePasse());
            ps.setString(5, m.getStatut().name());
            ps.setString(6, m.getEtablissement());
            ps.setString(7, m.getBio());
            if (m.getEquipeId() != null) ps.setInt(8, m.getEquipeId());
            else                          ps.setNull(8, Types.INTEGER);
            ps.executeUpdate();
            ResultSet keys = ps.getGeneratedKeys();
            if (keys.next()) {
                int newId = keys.getInt(1);
                m.setId(newId);
                insertRole(conn, newId, Membre.Role.MEMBRE);
            }
        } catch (SQLException e) {
            throw new RuntimeException("Erreur insertion membre", e);
        }
    }

    public void update(Membre m) {
        String sql = "UPDATE membre SET nom=?, prenom=?, email=?, statut=?, etablissement=?, bio=?, equipe_id=? WHERE id=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, m.getNom());
            ps.setString(2, m.getPrenom());
            ps.setString(3, m.getEmail());
            ps.setString(4, m.getStatut().name());
            ps.setString(5, m.getEtablissement());
            ps.setString(6, m.getBio());
            if (m.getEquipeId() != null) ps.setInt(7, m.getEquipeId());
            else                          ps.setNull(7, Types.INTEGER);
            ps.setInt(8, m.getId());
            ps.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Erreur update membre", e);
        }
    }

    public void softDelete(int id) {
        String sql = "UPDATE membre SET actif = 0 WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Erreur softDelete membre", e);
        }
    }

    public void updateEquipe(int membreId, int equipeId) {
        String sql = "UPDATE membre SET equipe_id = ? WHERE id = ?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, equipeId);
            ps.setInt(2, membreId);
            ps.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Erreur updateEquipe", e);
        }
    }

    // ── Helpers privés ───────────────────────────────────────

    private void insertRole(Connection conn, int membreId, Membre.Role role) throws SQLException {
        String sql = "INSERT INTO role_membre (membre_id, role, date_debut) VALUES (?, ?, CURDATE())";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, membreId);
            ps.setString(2, role.name());
            ps.executeUpdate();
        }
    }

    private Membre map(ResultSet rs) throws SQLException {
        Membre m = new Membre();
        m.setId(rs.getInt("id"));
        m.setNom(rs.getString("nom"));
        m.setPrenom(rs.getString("prenom"));
        m.setEmail(rs.getString("email"));
        m.setStatut(Membre.Statut.valueOf(rs.getString("statut")));
        m.setEtablissement(rs.getString("etablissement"));
        m.setBio(rs.getString("bio"));
        m.setPhotoUrl(rs.getString("photo_url"));
        m.setActif(rs.getInt("actif") == 1);
        m.setCreatedAt(rs.getTimestamp("created_at"));
        int eqId = rs.getInt("equipe_id");
        if (!rs.wasNull()) m.setEquipeId(eqId);
        m.setEquipeNom(rs.getString("equipe_nom"));
        String role = rs.getString("role_actuel");
        if (role != null) m.setRoleActuel(Membre.Role.valueOf(role));
        return m;
    }
}