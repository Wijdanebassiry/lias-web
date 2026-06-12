package ma.fsbm.lias.model;

import java.io.Serializable;
import java.util.Date;

public class DemandeAdhesion implements Serializable {

    public enum Statut { EN_ATTENTE, ACCEPTE, REFUSE }

    private int     id;
    private String  nom;
    private String  prenom;
    private String  email;
    private String  telephone;
    private String  etablissement;
    private Membre.Statut statutDemande;
    private String  motivation;
    private String  cvUrl;
    private Statut  statut;
    private String  commentaireDir;
    private Date    dateDemande;
    private Date    dateTraitement;

    public DemandeAdhesion() {}

    public int     getId()                        { return id; }
    public void    setId(int id)                  { this.id = id; }
    public String  getNom()                       { return nom; }
    public void    setNom(String v)               { this.nom = v; }
    public String  getPrenom()                    { return prenom; }
    public void    setPrenom(String v)            { this.prenom = v; }
    public String  getNomComplet()                { return prenom + " " + nom; }
    public String  getEmail()                     { return email; }
    public void    setEmail(String v)             { this.email = v; }
    public String  getTelephone()                 { return telephone; }
    public void    setTelephone(String v)         { this.telephone = v; }
    public String  getEtablissement()             { return etablissement; }
    public void    setEtablissement(String v)     { this.etablissement = v; }
    public Membre.Statut getStatutDemande()       { return statutDemande; }
    public void    setStatutDemande(Membre.Statut v) { this.statutDemande = v; }
    public String  getMotivation()                { return motivation; }
    public void    setMotivation(String v)        { this.motivation = v; }
    public String  getCvUrl()                     { return cvUrl; }
    public void    setCvUrl(String v)             { this.cvUrl = v; }
    public Statut  getStatut()                    { return statut; }
    public void    setStatut(Statut v)            { this.statut = v; }
    public String  getCommentaireDir()            { return commentaireDir; }
    public void    setCommentaireDir(String v)    { this.commentaireDir = v; }
    public Date    getDateDemande()               { return dateDemande; }
    public void    setDateDemande(Date v)         { this.dateDemande = v; }
    public Date    getDateTraitement()            { return dateTraitement; }
    public void    setDateTraitement(Date v)      { this.dateTraitement = v; }
}