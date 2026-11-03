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
                     "WHERE m.email = ? AND m.mot_de_passe = ?";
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
                     "WHERE m.email = ? AND m.mot_de_passe = ?";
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
                     "ORDER BY m.actif DESC, m.nom, m.prenom";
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
    public Membre findByEmail(String email) {
        String sql = "SELECT m.*, e.nom AS equipe_nom, " +
                     "(SELECT r.role FROM role_membre r WHERE r.membre_id = m.id AND r.date_fin IS NULL ORDER BY r.id DESC LIMIT 1) AS role_actuel " +
                     "FROM membre m LEFT JOIN equipe e ON m.equipe_id = e.id WHERE m.email = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return map(rs);
        } catch (SQLException e) {
            throw new RuntimeException("Erreur findByEmail membre", e);
        }
        return null;
    }

    public List<Membre> findByStatut(Membre.Statut statut) {
        String sql = "SELECT m.*, e.nom AS equipe_nom, " +
                     "(SELECT r.role FROM role_membre r WHERE r.membre_id = m.id AND r.date_fin IS NULL ORDER BY r.id DESC LIMIT 1) AS role_actuel " +
                     "FROM membre m LEFT JOIN equipe e ON m.equipe_id = e.id " +
                     "WHERE m.statut = ? ORDER BY m.nom";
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
    /** §18 : recherche globale — par nom, prénom ou email. */
    public List<Membre> search(String terme) {
        String sql = "SELECT m.*, e.nom AS equipe_nom, " +
                     "(SELECT r.role FROM role_membre r WHERE r.membre_id = m.id AND r.date_fin IS NULL ORDER BY r.id DESC LIMIT 1) AS role_actuel " +
                     "FROM membre m LEFT JOIN equipe e ON m.equipe_id = e.id " +
                     "WHERE m.nom LIKE ? OR m.prenom LIKE ? OR m.email LIKE ? " +
                     "ORDER BY m.nom LIMIT 20";
        List<Membre> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            String p = "%" + terme + "%";
            ps.setString(1, p); ps.setString(2, p); ps.setString(3, p);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(map(rs));
        } catch (SQLException e) {
            throw new RuntimeException("Erreur search membres", e);
        }
        return list;
    }
    /** Trouve tous les membres actifs d'une équipe donnée. */
    public List<Membre> findByEquipe(int equipeId) {
        String sql = "SELECT m.*, e.nom AS equipe_nom, " +
                     "(SELECT r.role FROM role_membre r WHERE r.membre_id = m.id AND r.date_fin IS NULL ORDER BY r.id DESC LIMIT 1) AS role_actuel " +
                     "FROM membre m LEFT JOIN equipe e ON m.equipe_id = e.id " +
                     "WHERE m.equipe_id = ? AND m.actif = 1 ORDER BY m.nom";
        List<Membre> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, equipeId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(map(rs));
        } catch (SQLException e) {
            throw new RuntimeException("Erreur findByEquipe membres", e);
        }
        return list;
    }

    /** Trouve tous les membres ayant un rôle actif donné. */
    public List<Membre> findByRole(Membre.Role role) {
        String sql = "SELECT m.*, e.nom AS equipe_nom, rm.role AS role_actuel " +
                     "FROM membre m " +
                     "LEFT JOIN equipe e ON m.equipe_id = e.id " +
                     "JOIN role_membre rm ON rm.membre_id = m.id AND rm.date_fin IS NULL " +
                     "WHERE rm.role = ? AND m.actif = 1";
        List<Membre> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, role.name());
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(map(rs));
        } catch (SQLException e) {
            throw new RuntimeException("Erreur findByRole membres", e);
        }
        return list;
    }

    // ── Statistiques ─────────────────────────────────────────

    public int countByStatut(Membre.Statut statut) {
        String sql = "SELECT COUNT(*) FROM membre WHERE statut = ?";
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
        String sql = "SELECT COUNT(*) FROM membre";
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
        String sql = "INSERT INTO membre (nom, prenom, email, mot_de_passe, statut, etablissement, laboratoire_origine, centres_interet, bio, equipe_id, date_naissance, date_embauche, date_affiliation, actif) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 1)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, m.getNom());
            ps.setString(2, m.getPrenom());
            ps.setString(3, m.getEmail());
            ps.setString(4, m.getMotDePasse());
            ps.setString(5, m.getStatut().name());
            ps.setString(6, m.getEtablissement());
            ps.setString(7, m.getLaboratoireOrigine());
            ps.setString(8, m.getCentresInteret());
            ps.setString(9, m.getBio());
            if (m.getEquipeId() != null) ps.setInt(10, m.getEquipeId());
            else                          ps.setNull(10, Types.INTEGER);
            ps.setDate(11, m.getDateNaissance() != null ? new java.sql.Date(m.getDateNaissance().getTime()) : null);
            ps.setDate(12, m.getDateEmbauche() != null ? new java.sql.Date(m.getDateEmbauche().getTime()) : null);
            java.util.Date dateAffil = m.getDateAffiliation() != null ? m.getDateAffiliation() : new java.util.Date();
            ps.setDate(13, new java.sql.Date(dateAffil.getTime()));
            ps.executeUpdate();
            ResultSet keys = ps.getGeneratedKeys();
            if (keys.next()) {
                int newId = keys.getInt(1);
                m.setId(newId);
                insertRole(conn, newId, Membre.Role.MEMBRE);
                try (PreparedStatement psHist = conn.prepareStatement(
                        "INSERT INTO historique_affiliation (membre_id, date_debut, date_fin) VALUES (?, ?, NULL)")) {
                    psHist.setInt(1, newId);
                    psHist.setDate(2, new java.sql.Date(dateAffil.getTime()));
                    psHist.executeUpdate();
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Erreur insertion membre", e);
        }
    }

    public void update(Membre m) {
        String sql = "UPDATE membre SET nom=?, prenom=?, email=?, statut=?, etablissement=?, laboratoire_origine=?, centres_interet=?, bio=?, equipe_id=?, actif=?, date_naissance=?, date_embauche=?, date_affiliation=? WHERE id=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, m.getNom());
            ps.setString(2, m.getPrenom());
            ps.setString(3, m.getEmail());
            ps.setString(4, m.getStatut().name());
            ps.setString(5, m.getEtablissement());
            ps.setString(6, m.getLaboratoireOrigine());
            ps.setString(7, m.getCentresInteret());
            ps.setString(8, m.getBio());
            if (m.getEquipeId() != null) ps.setInt(9, m.getEquipeId());
            else                          ps.setNull(9, Types.INTEGER);
            ps.setInt(10, m.isActif() ? 1 : 0);
            ps.setDate(11, m.getDateNaissance() != null ? new java.sql.Date(m.getDateNaissance().getTime()) : null);
            ps.setDate(12, m.getDateEmbauche() != null ? new java.sql.Date(m.getDateEmbauche().getTime()) : null);
            ps.setDate(13, m.getDateAffiliation() != null ? new java.sql.Date(m.getDateAffiliation().getTime()) : null);
            ps.setInt(14, m.getId());
            ps.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Erreur update membre", e);
        }
    }
    public void updateMotDePasse(int membreId, String motDePasseHash) {
        String sql = "UPDATE membre SET mot_de_passe = ? WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, motDePasseHash);
            ps.setInt(2, membreId);
            ps.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Erreur updateMotDePasse", e);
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

    public void changeMembreRole(int membreId, Membre.Role nouveauRole) {
        String closeCurrentRoleSql = "UPDATE role_membre SET date_fin = CURDATE() WHERE membre_id = ? AND date_fin IS NULL";
        String openNewRoleSql = "INSERT INTO role_membre (membre_id, role, date_debut) VALUES (?, ?, CURDATE())";
        
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false);
            
            try (PreparedStatement ps1 = conn.prepareStatement(closeCurrentRoleSql)) {
                ps1.setInt(1, membreId);
                ps1.executeUpdate();
            }
            
            try (PreparedStatement ps2 = conn.prepareStatement(openNewRoleSql)) {
                ps2.setInt(1, membreId);
                ps2.setString(2, nouveauRole.name());
                ps2.executeUpdate();
            }
            
            conn.commit();
        } catch (SQLException e) {
            if (conn != null) {
                try { conn.rollback(); } catch (SQLException ex) { ex.printStackTrace(); }
            }
            throw new RuntimeException("Erreur lors du changement de rôle historisé", e);
        } finally {
            if (conn != null) {
                try { conn.close(); } catch (SQLException ex) { ex.printStackTrace(); }
            }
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
        m.setLaboratoireOrigine(rs.getString("laboratoire_origine"));
        m.setCentresInteret(rs.getString("centres_interet"));
        m.setBio(rs.getString("bio"));
        m.setPhotoUrl(rs.getString("photo_url"));
        m.setActif(rs.getInt("actif") == 1);
        m.setCreatedAt(rs.getTimestamp("created_at"));
        int eqId = rs.getInt("equipe_id");
        if (!rs.wasNull()) m.setEquipeId(eqId);
        m.setEquipeNom(rs.getString("equipe_nom"));
        String role = rs.getString("role_actuel");
        if (role != null) m.setRoleActuel(Membre.Role.valueOf(role));
        m.setDateNaissance(rs.getDate("date_naissance"));
        m.setDateEmbauche(rs.getDate("date_embauche"));
        m.setDateAffiliation(rs.getDate("date_affiliation"));
        return m;
    }
}