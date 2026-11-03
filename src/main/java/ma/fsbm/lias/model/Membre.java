package ma.fsbm.lias.model;

import java.io.Serializable;
import java.util.Date;

/**
 * Modèle représentant un membre du laboratoire LIAS.
 */
public class Membre implements Serializable {

    public enum Statut { PERMANENT, ASSOCIE, DOCTORANT, RETRAITE, ANCIEN }
    public enum Role   { DIRECTEUR, VICE_DIRECTEUR, CHEF_EQUIPE, MEMBRE }

    private int     id;
    private String  nom;
    private String  prenom;
    private String  email;
    private String  motDePasse;
    private Statut  statut;
    private String  etablissement;
    private String  laboratoireOrigine; // laboratoire d'origine (§3)
    private String  centresInteret;     // centres d'intérêt (§3)
    private String  bio;
    private String  photoUrl;
    private Integer equipeId;
    private String  equipeNom;      // champ joint (lecture seule)
    private boolean actif;
    private Date    createdAt;
    private Role    roleActuel;     // champ joint (lecture seule)
    private Date    dateNaissance;  // confidentielle (§4.2)
    private Date    dateEmbauche;    // date d'embauche (§4.2)
    private Date    dateAffiliation; // date d'affiliation au laboratoire — clé métier (§4.2)

    // ── Constructeurs ────────────────────────────────────────
    public Membre() {}

    public Membre(int id, String nom, String prenom, String email,
                  Statut statut, String etablissement, boolean actif) {
        this.id = id; this.nom = nom; this.prenom = prenom;
        this.email = email; this.statut = statut;
        this.etablissement = etablissement; this.actif = actif;
    }

    // ── Getters / Setters ────────────────────────────────────
    public int     getId()            { return id; }
    public void    setId(int id)      { this.id = id; }

    public String  getNom()           { return nom; }
    public void    setNom(String v)   { this.nom = v; }

    public String  getPrenom()        { return prenom; }
    public void    setPrenom(String v){ this.prenom = v; }

    public String  getNomComplet()    { return prenom + " " + nom; }

    public String  getEmail()         { return email; }
    public void    setEmail(String v) { this.email = v; }

    public String  getMotDePasse()    { return motDePasse; }
    public void    setMotDePasse(String v) { this.motDePasse = v; }

    public Statut  getStatut()        { return statut; }
    public void    setStatut(Statut v){ this.statut = v; }

    public String  getEtablissement() { return etablissement; }
    public void    setEtablissement(String v) { this.etablissement = v; }
    
    public String  getLaboratoireOrigine() { return laboratoireOrigine; }
    public void    setLaboratoireOrigine(String v) { this.laboratoireOrigine = v; }

    public String  getCentresInteret() { return centresInteret; }
    public void    setCentresInteret(String v) { this.centresInteret = v; }

    public String  getBio()           { return bio; }
    public void    setBio(String v)   { this.bio = v; }

    public String  getPhotoUrl()      { return photoUrl; }
    public void    setPhotoUrl(String v) { this.photoUrl = v; }

    public Integer getEquipeId()      { return equipeId; }
    public void    setEquipeId(Integer v) { this.equipeId = v; }

    public String  getEquipeNom()     { return equipeNom; }
    public void    setEquipeNom(String v) { this.equipeNom = v; }

    public boolean isActif()          { return actif; }
    public void    setActif(boolean v){ this.actif = v; }

    public Date    getCreatedAt()     { return createdAt; }
    public void    setCreatedAt(Date v) { this.createdAt = v; }

    public Role    getRoleActuel()    { return roleActuel; }
    public void    setRoleActuel(Role v) { this.roleActuel = v; }

    public Date    getDateNaissance()      { return dateNaissance; }
    public void    setDateNaissance(Date v) { this.dateNaissance = v; }

    public Date    getDateEmbauche()       { return dateEmbauche; }
    public void    setDateEmbauche(Date v)  { this.dateEmbauche = v; }

    public Date    getDateAffiliation()      { return dateAffiliation; }
    public void    setDateAffiliation(Date v) { this.dateAffiliation = v; }

    @Override
    public String toString() {
        return "Membre{id=" + id + ", email='" + email + "', statut=" + statut + "}";
    }
}