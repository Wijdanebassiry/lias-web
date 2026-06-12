package ma.fsbm.lias.model;

import java.io.Serializable;
import java.util.Date;

public class RoleMembre implements Serializable {

    public enum Role {
        DIRECTEUR, VICE_DIRECTEUR, CHEF_EQUIPE, MEMBRE
    }

    private int    id;
    private int    membreId;
    private String membreNom;
    private Role   role;
    private Date   dateDebut;
    private Date   dateFin;
    private String commentaire;

    public RoleMembre() {}

    public int    getId()                    { return id; }
    public void   setId(int v)               { this.id = v; }
    public int    getMembreId()              { return membreId; }
    public void   setMembreId(int v)         { this.membreId = v; }
    public String getMembreNom()             { return membreNom; }
    public void   setMembreNom(String v)     { this.membreNom = v; }
    public Role   getRole()                  { return role; }
    public void   setRole(Role v)            { this.role = v; }
    public Date   getDateDebut()             { return dateDebut; }
    public void   setDateDebut(Date v)       { this.dateDebut = v; }
    public Date   getDateFin()               { return dateFin; }
    public void   setDateFin(Date v)         { this.dateFin = v; }
    public String getCommentaire()           { return commentaire; }
    public void   setCommentaire(String v)   { this.commentaire = v; }

    public boolean isActuel() { return dateFin == null; }

    public String getRoleLabel() {
        if (role == null) return "";
        switch (role) {
            case DIRECTEUR:      return "Directeur";
            case VICE_DIRECTEUR: return "Vice-Directeur";
            case CHEF_EQUIPE:    return "Chef d'équipe";
            case MEMBRE:         return "Membre";
            default:             return role.name();
        }
    }
}