package ma.fsbm.lias.model;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

public class Equipe implements Serializable {

    private int    id;
    private String nom;
    private String description;
    private boolean actif;
    private Date   createdAt;
    private int    nbMembres;
    private List<Membre> membres = new ArrayList<>();

    public Equipe() {}

    public int     getId()                    { return id; }
    public void    setId(int v)               { this.id = v; }
    public String  getNom()                   { return nom; }
    public void    setNom(String v)           { this.nom = v; }
    public String  getDescription()           { return description; }
    public void    setDescription(String v)   { this.description = v; }
    public boolean isActif()                  { return actif; }
    public void    setActif(boolean v)        { this.actif = v; }
    public Date    getCreatedAt()             { return createdAt; }
    public void    setCreatedAt(Date v)       { this.createdAt = v; }
    public int     getNbMembres()             { return nbMembres; }
    public void    setNbMembres(int v)        { this.nbMembres = v; }
    public List<Membre> getMembres()          { return membres; }
    public void    setMembres(List<Membre> v) { this.membres = v; }
}