package ma.fsbm.lias.model;

import java.io.Serializable;
import java.util.Date;

/**
 * Modèle représentant un événement scientifique du laboratoire LIAS.
 */
public class Evenement implements Serializable {

    public enum Type {
        CONFERENCE,
        SEMINAIRE,
        WORKSHOP,
        JOURNEE_ETUDE,
        SOUTENANCE,
        REUNION
    }

    public enum Statut {
        PLANIFIE,
        EN_COURS,
        TERMINE,
        ANNULE
    }

    private int     id;
    private String  titre;
    private Type    type;
    private Statut  statut;
    private Date    dateDebut;
    private Date    dateFin;
    private String  lieu;
    private String  description;
    private String  urlProgramme;
    private boolean actif;
    private Date    createdAt;
    private int     organisateurId;
    private String  organisateurNom; // champ joint

    public Evenement() {}

    // ── Getters / Setters ────────────────────────────────────
    public int     getId()                       { return id; }
    public void    setId(int id)                 { this.id = id; }

    public String  getTitre()                    { return titre; }
    public void    setTitre(String v)            { this.titre = v; }

    public Type    getType()                     { return type; }
    public void    setType(Type v)               { this.type = v; }

    public Statut  getStatut()                   { return statut; }
    public void    setStatut(Statut v)           { this.statut = v; }

    public Date    getDateDebut()                { return dateDebut; }
    public void    setDateDebut(Date v)          { this.dateDebut = v; }

    public Date    getDateFin()                  { return dateFin; }
    public void    setDateFin(Date v)            { this.dateFin = v; }

    public String  getLieu()                     { return lieu; }
    public void    setLieu(String v)             { this.lieu = v; }

    public String  getDescription()              { return description; }
    public void    setDescription(String v)      { this.description = v; }

    public String  getUrlProgramme()             { return urlProgramme; }
    public void    setUrlProgramme(String v)     { this.urlProgramme = v; }

    public boolean isActif()                     { return actif; }
    public void    setActif(boolean v)           { this.actif = v; }

    public Date    getCreatedAt()                { return createdAt; }
    public void    setCreatedAt(Date v)          { this.createdAt = v; }

    public int     getOrganisateurId()           { return organisateurId; }
    public void    setOrganisateurId(int v)      { this.organisateurId = v; }

    public String  getOrganisateurNom()          { return organisateurNom; }
    public void    setOrganisateurNom(String v)  { this.organisateurNom = v; }

    public String getTypeLabel() {
        if (type == null) return "";
        switch (type) {
            case CONFERENCE:      return "Conférence";
            case SEMINAIRE:       return "Séminaire";
            case WORKSHOP:        return "Workshop";
            case JOURNEE_ETUDE:   return "Journée d'étude";
            case SOUTENANCE:      return "Soutenance";
            case REUNION:         return "Réunion";
            default:              return type.name();
        }
    }
}