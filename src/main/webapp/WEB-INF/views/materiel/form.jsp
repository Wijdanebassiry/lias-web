<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>LIAS — Matériel</title>
    <%@ include file="/WEB-INF/views/includes/head_common.jsp" %>
</head>
<body>
<%@ include file="/WEB-INF/views/includes/navbar.jsp" %>
<div class="main-content">
    <div class="page-header">
        <h2>${empty materiel.id || materiel.id == 0 ? '➕ Nouveau matériel' : '✏ Modifier le matériel'}</h2>
        <p><a href="${pageContext.request.contextPath}/materiel" style="color:#1a3a5c;">← Retour à l'inventaire</a></p>
    </div>

    <c:if test="${not empty erreur}">
        <div class="alert alert-error">⚠ ${erreur}</div>
    </c:if>

    <div class="form-card" style="max-width:700px;">
        <form method="post" action="${pageContext.request.contextPath}/materiel">
            <c:if test="${not empty materiel.id && materiel.id != 0}">
                <input type="hidden" name="id" value="${materiel.id}">
            </c:if>

            <div class="form-row">
                <div class="form-group">
                    <label>Nom de l'équipement *</label>
                    <input type="text" name="nom" value="${materiel.nom}" required placeholder="Ex: MacBook Pro M3">
                </div>
                <div class="form-group">
                    <label>Référence / N° série</label>
                    <input type="text" name="reference" value="${materiel.reference}" placeholder="Ex: SN-2024-001">
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label>Catégorie</label>
                    <select name="categorie">
                        <option value="INFORMATIQUE" ${materiel.categorie == 'INFORMATIQUE' ? 'selected':''}">Informatique</option>
                        <option value="BUREAU"       ${materiel.categorie == 'BUREAU'       ? 'selected':''}">Bureau</option>
                        <option value="LABORATOIRE"  ${materiel.categorie == 'LABORATOIRE'  ? 'selected':''}">Laboratoire</option>
                        <option value="AUTRE"        ${materiel.categorie == 'AUTRE'        ? 'selected':''}">Autre</option>
                    </select>
                </div>
                <div class="form-group">
                    <label>Statut</label>
                    <select name="statut">
                        <option value="DISPONIBLE"    ${materiel.statut == 'DISPONIBLE'    ? 'selected':''}">Disponible</option>
                        <option value="AFFECTE"       ${materiel.statut == 'AFFECTE'       ? 'selected':''}">Affecté</option>
                        <option value="EN_REPARATION" ${materiel.statut == 'EN_REPARATION' ? 'selected':''}">En réparation</option>
                        <option value="HORS_SERVICE"  ${materiel.statut == 'HORS_SERVICE'  ? 'selected':''}">Hors service</option>
                    </select>
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label>Date d'acquisition</label>
                    <input type="date" name="dateAcquisition"
                           value="<fmt:formatDate value='${materiel.dateAcquisition}' pattern='yyyy-MM-dd'/>">
                </div>
                <div class="form-group">
                    <label>Valeur (DH)</label>
                    <input type="number" name="valeur" value="${materiel.valeur > 0 ? materiel.valeur : ''}" step="0.01" placeholder="0.00">
                </div>
            </div>

            <div class="form-group">
                <label>Affecté à (membre)</label>
                <select name="affecteA">
                    <option value="">— Non affecté —</option>
                    <c:forEach var="m" items="${membres}">
                        <option value="${m.id}" ${materiel.affecteA == m.id ? 'selected':''}>${m.nomComplet}</option>
                    </c:forEach>
                </select>
            </div>

            <div class="form-group">
                <label>Description</label>
                <textarea name="description" rows="3" placeholder="Caractéristiques, état...">${materiel.description}</textarea>
            </div>

            <div style="display:flex;gap:12px;margin-top:8px;">
                <button type="submit" class="btn btn-success">
                    ${empty materiel.id || materiel.id == 0 ? '➕ Ajouter' : '💾 Enregistrer'}
                </button>
                <a href="${pageContext.request.contextPath}/materiel" class="btn btn-primary">Annuler</a>
            </div>
        </form>
    </div>
</div>
</body>
</html>