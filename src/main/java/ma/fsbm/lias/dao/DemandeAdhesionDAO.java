package ma.fsbm.lias.dao;

import ma.fsbm.lias.model.DemandeAdhesion;
import ma.fsbm.lias.model.Membre;
import ma.fsbm.lias.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class DemandeAdhesionDAO {

    public List<DemandeAdhesion> findAll() {
        String sql = "SELECT * FROM demande_adhesion ORDER BY date_demande DESC";
        List<DemandeAdhesion> list = new ArrayList<>();
        try (Connection c = DBConnection.getConnection();
             Statement st = c.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) list.add(map(rs));
        } catch (SQLException e) {
            throw new RuntimeException("Erreur findAll demandes", e);
        }
        return list;
    }

    public List<DemandeAdhesion> findEnAttente() {
        String sql = "SELECT * FROM demande_adhesion WHERE statut='EN_ATTENTE' ORDER BY date_demande DESC";
        List<DemandeAdhesion> list = new ArrayList<>();
        try (Connection c = DBConnection.getConnection();
             Statement st = c.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) list.add(map(rs));
        } catch (SQLException e) {
            throw new RuntimeException("Erreur findEnAttente", e);
        }
        return list;
    }

    public DemandeAdhesion findById(int id) {
        String sql = "SELECT * FROM demande_adhesion WHERE id=?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return map(rs);
        } catch (SQLException e) {
            throw new RuntimeException("Erreur findById demande", e);
        }
        return null;
    }

    public int countEnAttente() {
        String sql = "SELECT COUNT(*) FROM demande_adhesion WHERE statut='EN_ATTENTE'";
        try (Connection c = DBConnection.getConnection();
             Statement st = c.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) {
            throw new RuntimeException("Erreur countEnAttente", e);
        }
        return 0;
    }

    public void insert(DemandeAdhesion d) {
        String sql = "INSERT INTO demande_adhesion (nom,prenom,email,telephone,etablissement,statut_demande,motivation,cv_url,statut) VALUES (?,?,?,?,?,?,?,?,'EN_ATTENTE')";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, d.getNom());
            ps.setString(2, d.getPrenom());
            ps.setString(3, d.getEmail());
            ps.setString(4, d.getTelephone());
            ps.setString(5, d.getEtablissement());
            ps.setString(6, d.getStatutDemande() != null ? d.getStatutDemande().name() : "DOCTORANT");
            ps.setString(7, d.getMotivation());
            ps.setString(8, d.getCvUrl());
            ps.executeUpdate();
            ResultSet keys = ps.getGeneratedKeys();
            if (keys.next()) d.setId(keys.getInt(1));
        } catch (SQLException e) {
            throw new RuntimeException("Erreur insert demande", e);
        }
    }

    public void traiter(int id, DemandeAdhesion.Statut statut, String commentaire) {
        String sql = "UPDATE demande_adhesion SET statut=?, commentaire_dir=?, date_traitement=NOW() WHERE id=?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, statut.name());
            ps.setString(2, commentaire);
            ps.setInt(3, id);
            ps.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Erreur traiter demande", e);
        }
    }

    private DemandeAdhesion map(ResultSet rs) throws SQLException {
        DemandeAdhesion d = new DemandeAdhesion();
        d.setId(rs.getInt("id"));
        d.setNom(rs.getString("nom"));
        d.setPrenom(rs.getString("prenom"));
        d.setEmail(rs.getString("email"));
        d.setTelephone(rs.getString("telephone"));
        d.setEtablissement(rs.getString("etablissement"));
        String sd = rs.getString("statut_demande");
        if (sd != null) d.setStatutDemande(Membre.Statut.valueOf(sd));
        d.setMotivation(rs.getString("motivation"));
        d.setCvUrl(rs.getString("cv_url"));
        String st = rs.getString("statut");
        if (st != null) d.setStatut(DemandeAdhesion.Statut.valueOf(st));
        d.setCommentaireDir(rs.getString("commentaire_dir"));
        d.setDateDemande(rs.getTimestamp("date_demande"));
        d.setDateTraitement(rs.getTimestamp("date_traitement"));
        return d;
    }
}