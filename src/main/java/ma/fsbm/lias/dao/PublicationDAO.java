package ma.fsbm.lias.dao;

import ma.fsbm.lias.model.Publication;
import ma.fsbm.lias.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * DAO pour la table `publication`.
 * Règle LIAS : soft delete uniquement (actif = 0).
 */
public class PublicationDAO {

    // ── Lecture ─────────────────────────────────────────────

    public List<Publication> findAll() {
        String sql = "SELECT p.*, CONCAT(m.prenom, ' ', m.nom) AS auteur_principal_nom, " +
                     "e.nom AS equipe_nom " +
                     "FROM publication p " +
                     "LEFT JOIN membre m ON p.auteur_principal_id = m.id " +
                     "LEFT JOIN equipe e ON m.equipe_id = e.id " +
                     "WHERE p.actif = 1 ORDER BY p.annee DESC, p.titre";

        List<Publication> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) list.add(map(rs));
        } catch (SQLException e) {
            throw new RuntimeException("Erreur findAll publications", e);
        }
        return list;
    }
    /** §18 : recherche globale — par titre ou revue. */
    public List<Publication> search(String terme) {
        String sql = "SELECT p.*, CONCAT(m.prenom, ' ', m.nom) AS auteur_principal_nom, " +
                     "e.nom AS equipe_nom " +
                     "FROM publication p " +
                     "LEFT JOIN membre m ON p.auteur_principal_id = m.id " +
                     "LEFT JOIN equipe e ON m.equipe_id = e.id " +
                     "WHERE p.actif = 1 AND (p.titre LIKE ? OR p.revue LIKE ?) " +
                     "ORDER BY p.annee DESC LIMIT 20";
        List<Publication> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            String p = "%" + terme + "%";
            ps.setString(1, p); ps.setString(2, p);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(map(rs));
            }
        } catch (SQLException e) {
            throw new RuntimeException("Erreur search publications", e);
        }
        return list;
    }

    public Publication findById(int id) {
        String sql = "SELECT p.*, CONCAT(m.prenom, ' ', m.nom) AS auteur_principal_nom, " +
                     "e.nom AS equipe_nom " +
                     "FROM publication p " +
                     "LEFT JOIN membre m ON p.auteur_principal_id = m.id " +
                     "LEFT JOIN equipe e ON m.equipe_id = e.id " +
                     "WHERE p.id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return map(rs);
        } catch (SQLException e) {
            throw new RuntimeException("Erreur findById publication", e);
        }
        return null;
    }

    public List<Publication> findByAnnee(int annee) {
        String sql = "SELECT p.*, CONCAT(m.prenom, ' ', m.nom) AS auteur_principal_nom, " +
                     "e.nom AS equipe_nom " +
                     "FROM publication p " +
                     "LEFT JOIN membre m ON p.auteur_principal_id = m.id " +
                     "LEFT JOIN equipe e ON m.equipe_id = e.id " +
                     "WHERE p.annee = ? AND p.actif = 1 ORDER BY p.titre";
        List<Publication> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, annee);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(map(rs));
        } catch (SQLException e) {
            throw new RuntimeException("Erreur findByAnnee publications", e);
        }
        return list;
    }

    public List<Publication> findByType(Publication.Type type) {
        String sql = "SELECT p.*, CONCAT(m.prenom, ' ', m.nom) AS auteur_principal_nom, " +
                     "e.nom AS equipe_nom " +
                     "FROM publication p " +
                     "LEFT JOIN membre m ON p.auteur_principal_id = m.id " +
                     "LEFT JOIN equipe e ON m.equipe_id = e.id " +
                     "WHERE p.type = ? AND p.actif = 1 ORDER BY p.annee DESC";
        List<Publication> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, type.name());
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(map(rs));
        } catch (SQLException e) {
            throw new RuntimeException("Erreur findByType publications", e);
        }
        return list;
    }

    public List<Publication> findByMembre(int membreId) {
        String sql = "SELECT p.*, CONCAT(m.prenom, ' ', m.nom) AS auteur_principal_nom, " +
                     "e.nom AS equipe_nom " +
                     "FROM publication p " +
                     "LEFT JOIN membre m ON p.auteur_principal_id = m.id " +
                     "LEFT JOIN equipe e ON m.equipe_id = e.id " +
                     "WHERE p.auteur_principal_id = ? AND p.actif = 1 ORDER BY p.annee DESC";
        List<Publication> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, membreId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(map(rs));
        } catch (SQLException e) {
            throw new RuntimeException("Erreur findByMembre publications", e);
        }
        return list;
    }

    // ── Statistiques ─────────────────────────────────────────

    public int countTotal() {
        String sql = "SELECT COUNT(*) FROM publication WHERE actif = 1";
        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) {
            throw new RuntimeException("Erreur countTotal publications", e);
        }
        return 0;
    }

    public int countByType(Publication.Type type) {
        String sql = "SELECT COUNT(*) FROM publication WHERE type = ? AND actif = 1";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, type.name());
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) {
            throw new RuntimeException("Erreur countByType publications", e);
        }
        return 0;
    }

    public int countByAnnee(int annee) {
        String sql = "SELECT COUNT(*) FROM publication WHERE annee = ? AND actif = 1";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, annee);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) {
            throw new RuntimeException("Erreur countByAnnee publications", e);
        }
        return 0;
    }

    public List<int[]> statsParAnnee() {
        String sql = "SELECT annee, COUNT(*) AS nb FROM publication WHERE actif = 1 GROUP BY annee ORDER BY annee DESC LIMIT 5";
        List<int[]> result = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                result.add(new int[]{ rs.getInt("annee"), rs.getInt("nb") });
            }
        } catch (SQLException e) {
            throw new RuntimeException("Erreur statsParAnnee", e);
        }
        return result;
    }

    // ── Écriture ─────────────────────────────────────────────

    public void insert(Publication p) {
        String sql = "INSERT INTO publication (titre, type, annee, doi, revue, resume, url_document, auteur_principal_id, actif) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?, ?, 1)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, p.getTitre());
            ps.setString(2, p.getType().name());
            ps.setInt(3, p.getAnnee());
            ps.setString(4, p.getDoi());
            ps.setString(5, p.getRevue());
            ps.setString(6, p.getResume());
            ps.setString(7, p.getUrlDocument());
            ps.setInt(8, p.getAuteurPrincipalId());
            ps.executeUpdate();
            ResultSet keys = ps.getGeneratedKeys();
            if (keys.next()) p.setId(keys.getInt(1));
        } catch (SQLException e) {
            throw new RuntimeException("Erreur insertion publication", e);
        }
    }

    public void update(Publication p) {
        String sql = "UPDATE publication SET titre=?, type=?, annee=?, doi=?, revue=?, resume=?, url_document=?, auteur_principal_id=? WHERE id=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, p.getTitre());
            ps.setString(2, p.getType().name());
            ps.setInt(3, p.getAnnee());
            ps.setString(4, p.getDoi());
            ps.setString(5, p.getRevue());
            ps.setString(6, p.getResume());
            ps.setString(7, p.getUrlDocument());
            ps.setInt(8, p.getAuteurPrincipalId());
            ps.setInt(9, p.getId());
            ps.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Erreur update publication", e);
        }
    }

    public void softDelete(int id) {
        String sql = "UPDATE publication SET actif = 0 WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Erreur softDelete publication", e);
        }
    }
 // §12 : Classement par équipe
    public List<Publication> findByEquipe(int equipeId) {
        String sql = "SELECT p.*, CONCAT(m.prenom, ' ', m.nom) AS auteur_principal_nom, " +
                     "e.nom AS equipe_nom " +
                     "FROM publication p " +
                     "LEFT JOIN membre m ON p.auteur_principal_id = m.id " +
                     "LEFT JOIN equipe e ON m.equipe_id = e.id " +
                     "WHERE m.equipe_id = ? AND p.actif = 1 ORDER BY p.annee DESC, p.titre";
        List<Publication> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, equipeId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(map(rs));
        } catch (SQLException e) {
            throw new RuntimeException("Erreur findByEquipe publications", e);
        }
        return list;
    }

    // ── Helpers ──────────────────────────────────────────────

    private Publication map(ResultSet rs) throws SQLException {
        Publication p = new Publication();
        p.setId(rs.getInt("id"));
        p.setTitre(rs.getString("titre"));
        String typeStr = rs.getString("type");
        if (typeStr != null) p.setType(Publication.Type.valueOf(typeStr));
        p.setAnnee(rs.getInt("annee"));
        p.setDoi(rs.getString("doi"));
        p.setRevue(rs.getString("revue"));
        p.setResume(rs.getString("resume"));
        p.setUrlDocument(rs.getString("url_document"));
        p.setActif(rs.getInt("actif") == 1);
        p.setCreatedAt(rs.getTimestamp("created_at"));
        p.setAuteurPrincipalId(rs.getInt("auteur_principal_id"));
        p.setAuteurPrincipalNom(rs.getString("auteur_principal_nom"));
        p.setEquipeNom(rs.getString("equipe_nom"));
        return p;
    }
}