package ma.fsbm.lias.model;

import java.io.Serializable;
import java.util.Date;

public class Materiel implements Serializable {

    public enum Categorie { INFORMATIQUE, BUREAU, LABORATOIRE, AUTRE }
    public enum Statut    { DISPONIBLE, AFFECTE, EN_REPARATION, HORS_SERVICE }

    private int      id;
    private String   nom;
    private String   reference;
    private Categorie categorie;
    private Statut   statut;
    private Date     dateAcquisition;
    private double   valeur;
    private String   description;
    private int      affecteA;
    private String   affecteANom;
    private boolean  actif;
    private Date     createdAt;

    public Materiel() {}

    public int       getId()                      { return id; }
    public void      setId(int v)                 { this.id = v; }
    public String    getNom()                     { return nom; }
    public void      setNom(String v)             { this.nom = v; }
    public String    getReference()               { return reference; }
    public void      setReference(String v)       { this.reference = v; }
    public Categorie getCategorie()               { return categorie; }
    public void      setCategorie(Categorie v)    { this.categorie = v; }
    public Statut    getStatut()                  { return statut; }
    public void      setStatut(Statut v)          { this.statut = v; }
    public Date      getDateAcquisition()         { return dateAcquisition; }
    public void      setDateAcquisition(Date v)   { this.dateAcquisition = v; }
    public double    getValeur()                  { return valeur; }
    public void      setValeur(double v)          { this.valeur = v; }
    public String    getDescription()             { return description; }
    public void      setDescription(String v)     { this.description = v; }
    public int       getAffecteA()               { return affecteA; }
    public void      setAffecteA(int v)          { this.affecteA = v; }
    public String    getAffecteANom()            { return affecteANom; }
    public void      setAffecteANom(String v)    { this.affecteANom = v; }
    public boolean   isActif()                   { return actif; }
    public void      setActif(boolean v)         { this.actif = v; }
    public Date      getCreatedAt()              { return createdAt; }
    public void      setCreatedAt(Date v)        { this.createdAt = v; }
}