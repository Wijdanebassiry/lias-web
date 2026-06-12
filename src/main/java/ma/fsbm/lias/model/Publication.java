package ma.fsbm.lias.model;

import java.io.Serializable;
import java.util.Date;
import java.util.List;
import java.util.ArrayList;

/**
 * Modèle représentant une publication scientifique du laboratoire LIAS.
 */
public class Publication implements Serializable {

    public enum Type {
        ARTICLE_JOURNAL,
        CONFERENCE,
        CHAPITRE_LIVRE,
        THESE,
        RAPPORT_TECHNIQUE,
        BREVET
    }

    private int     id;
    private String  titre;
    private Type    type;
    private int     annee;
    private String  doi;
    private String  revue;          // Nom de la revue / conférence
    private String  resume;
    private String  urlDocument;
    private boolean actif;
    private Date    createdAt;
    private int     auteurPrincipalId;
    private String  auteurPrincipalNom; // champ joint
    private String  equipeNom;          // champ joint
    private List<String> auteurs = new ArrayList<>(); // co-auteurs (noms)

    public Publication() {}

    // ── Getters / Setters ────────────────────────────────────
    public int    getId()                        { return id; }
    public void   setId(int id)                  { this.id = id; }

    public String getTitre()                     { return titre; }
    public void   setTitre(String v)             { this.titre = v; }

    public Type   getType()                      { return type; }
    public void   setType(Type v)                { this.type = v; }

    public int    getAnnee()                     { return annee; }
    public void   setAnnee(int v)                { this.annee = v; }

    public String getDoi()                       { return doi; }
    public void   setDoi(String v)               { this.doi = v; }

    public String getRevue()                     { return revue; }
    public void   setRevue(String v)             { this.revue = v; }

    public String getResume()                    { return resume; }
    public void   setResume(String v)            { this.resume = v; }

    public String getUrlDocument()               { return urlDocument; }
    public void   setUrlDocument(String v)       { this.urlDocument = v; }

    public boolean isActif()                     { return actif; }
    public void    setActif(boolean v)           { this.actif = v; }

    public Date   getCreatedAt()                 { return createdAt; }
    public void   setCreatedAt(Date v)           { this.createdAt = v; }

    public int    getAuteurPrincipalId()         { return auteurPrincipalId; }
    public void   setAuteurPrincipalId(int v)    { this.auteurPrincipalId = v; }

    public String getAuteurPrincipalNom()        { return auteurPrincipalNom; }
    public void   setAuteurPrincipalNom(String v){ this.auteurPrincipalNom = v; }

    public String getEquipeNom()                 { return equipeNom; }
    public void   setEquipeNom(String v)         { this.equipeNom = v; }

    public List<String> getAuteurs()             { return auteurs; }
    public void   setAuteurs(List<String> v)     { this.auteurs = v; }

    public String getTypeLabel() {
        if (type == null) return "";
        switch (type) {
            case ARTICLE_JOURNAL:    return "Article de journal";
            case CONFERENCE:         return "Conférence";
            case CHAPITRE_LIVRE:     return "Chapitre de livre";
            case THESE:              return "Thèse";
            case RAPPORT_TECHNIQUE:  return "Rapport technique";
            case BREVET:             return "Brevet";
            default:                 return type.name();
        }
    }
}