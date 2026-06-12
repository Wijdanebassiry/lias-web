<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>LIAS — Équipe</title>
    <%@ include file="/WEB-INF/views/includes/head_common.jsp" %>
</head>
<body>
<%@ include file="/WEB-INF/views/includes/navbar.jsp" %>
<div class="main-content">
    <div class="page-header">
        <h2>${empty equipe.id || equipe.id == 0 ? '➕ Nouvelle équipe' : '✏ Modifier l\'équipe'}</h2>
        <p><a href="${pageContext.request.contextPath}/equipes" style="color:#1a3a5c;">← Retour</a></p>
    </div>

    <c:if test="${not empty erreur}">
        <div class="alert alert-error">⚠ ${erreur}</div>
    </c:if>

    <div class="form-card" style="max-width:660px;">
        <form method="post" action="${pageContext.request.contextPath}/equipes">
            <c:if test="${not empty equipe.id && equipe.id != 0}">
                <input type="hidden" name="id" value="${equipe.id}">
            </c:if>

            <div class="form-group">
                <label>Nom de l'équipe *</label>
                <input type="text" name="nom" value="${equipe.nom}" required placeholder="Ex: IA & Machine Learning">
            </div>

            <div class="form-group">
                <label>Description</label>
                <textarea name="description" rows="4" placeholder="Thématiques, objectifs...">${equipe.description}</textarea>
            </div>

            <c:if test="${not empty membres}">
            <div class="form-group">
                <label>Affecter des membres à cette équipe</label>
                <div style="background:#f8f9fa;border-radius:8px;padding:12px;max-height:200px;overflow-y:auto;">
                    <c:forEach var="m" items="${membres}">
                    <label style="display:flex;align-items:center;gap:8px;padding:4px 0;cursor:pointer;font-weight:normal;">
                        <input type="checkbox" name="membresIds" value="${m.id}"
                               ${m.equipeId == equipe.id ? 'checked' : ''}>
                        ${m.nomComplet} — <span style="color:#999;font-size:12px;">${m.statut}</span>
                    </label>
                    </c:forEach>
                </div>
            </div>
            </c:if>

            <div style="display:flex;gap:12px;margin-top:8px;">
                <button type="submit" class="btn btn-success">
                    ${empty equipe.id || equipe.id == 0 ? '➕ Créer' : '💾 Enregistrer'}
                </button>
                <a href="${pageContext.request.contextPath}/equipes" class="btn btn-primary">Annuler</a>
            </div>
        </form>
    </div>
</div>
</body>
</html>