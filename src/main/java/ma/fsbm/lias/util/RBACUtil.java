package ma.fsbm.lias.util;

import ma.fsbm.lias.model.Membre;

/**
 * Gestion des droits d'accès basée sur les rôles (RBAC).
 */
public class RBACUtil {

    public enum Permission {
        VOIR_MEMBRES,
        MODIFIER_MEMBRES,
        SUPPRIMER_MEMBRES,
        VOIR_PUBLICATIONS,
        AJOUTER_PUBLICATION,
        MODIFIER_PUBLICATION,
        SUPPRIMER_PUBLICATION,
        VOIR_EVENEMENTS,
        MODIFIER_EVENEMENTS,
        VOIR_MATERIEL,
        MODIFIER_MATERIEL,
        VOIR_ADHESIONS,
        TRAITER_ADHESIONS,
        VOIR_RAPPORT,
        MODIFIER_EQUIPES,
        MODIFIER_ROLES,
        ACCES_ADMIN
    }

    /**
     * Vérifie si un membre a une permission donnée selon son statut.
     */
    public static boolean hasPermission(Membre membre, Permission permission) {
        if (membre == null) return false;

        Membre.Statut statut = membre.getStatut();

        switch (permission) {

            // Tout le monde authentifié peut voir
            case VOIR_MEMBRES:
            case VOIR_PUBLICATIONS:
            case VOIR_EVENEMENTS:
                return statut != Membre.Statut.RETRAITE;

            // Doctorants : seulement publications
            case AJOUTER_PUBLICATION:
                return statut == Membre.Statut.DOCTORANT
                    || statut == Membre.Statut.PERMANENT
                    || statut == Membre.Statut.ASSOCIE;

            // Permanents et associés
            case MODIFIER_PUBLICATION:
            case VOIR_MATERIEL:
            case VOIR_ADHESIONS:
            case VOIR_RAPPORT:
                return statut == Membre.Statut.PERMANENT
                    || statut == Membre.Statut.ASSOCIE;

            // Permanents seulement
            case MODIFIER_MEMBRES:
            case MODIFIER_EVENEMENTS:
            case MODIFIER_MATERIEL:
            case TRAITER_ADHESIONS:
            case MODIFIER_EQUIPES:
                return statut == Membre.Statut.PERMANENT;

            // Admin seulement
            case SUPPRIMER_MEMBRES:
            case SUPPRIMER_PUBLICATION:
            case MODIFIER_ROLES:
            case ACCES_ADMIN:
                return statut == Membre.Statut.PERMANENT;

            default:
                return false;
        }
    }

    /**
     * Retourne le label du rôle affiché dans l'interface.
     */
    public static String getRoleLabel(Membre membre) {
        if (membre == null) return "Visiteur";
        switch (membre.getStatut()) {
            case PERMANENT: return "Chercheur Permanent";
            case DOCTORANT: return "Doctorant";
            case ASSOCIE:   return "Membre Associé";
            case RETRAITE:  return "Retraité";
            case ANCIEN:    return "Ancien Membre";
            default:        return "Membre";
        }
    }
}