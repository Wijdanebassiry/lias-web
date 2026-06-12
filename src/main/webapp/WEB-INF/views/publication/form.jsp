<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>LIAS — Formulaire publication</title>
    <%@ include file="/WEB-INF/views/includes/head_common.jsp" %>
</head>
<body>
<%@ include file="/WEB-INF/views/includes/navbar.jsp" %>
<div class="main-content">
    <div class="page-header">
        <h2>${empty publication.id || publication.id == 0 ? '➕ Nouvelle publication' : '✏ Modifier la publication'}</h2>
        <p><a href="${pageContext.request.contextPath}/publications" style="color:#1a3a5c;">← Retour à la liste</a></p>
    </div>

    <c:if test="${not empty erreur}">
        <div class="alert alert-error">⚠ ${erreur}</div>
    </c:if>

    <div class="form-card" style="max-width:760px;">
        <form method="post" action="${pageContext.request.contextPath}/publications">
            <c:if test="${not empty publication.id && publication.id != 0}">
                <input type="hidden" name="id" value="${publication.id}">
            </c:if>

            <div class="form-group">
                <label for="titre">Titre de la publication *</label>
                <input type="text" id="titre" name="titre" value="${publication.titre}" required placeholder="Titre complet de la publication">
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label for="type">Type *</label>
                    <select id="type" name="type" required>
                        <option value="">-- Choisir --</option>
                        <option value="ARTICLE_JOURNAL"   ${publication.type == 'ARTICLE_JOURNAL'   ? 'selected' : ''}>Article de journal</option>
                        <option value="CONFERENCE"        ${publication.type == 'CONFERENCE'        ? 'selected' : ''}>Conférence</option>
                        <option value="CHAPITRE_LIVRE"    ${publication.type == 'CHAPITRE_LIVRE'    ? 'selected' : ''}>Chapitre de livre</option>
                        <option value="THESE"             ${publication.type == 'THESE'             ? 'selected' : ''}>Thèse</option>
                        <option value="RAPPORT_TECHNIQUE" ${publication.type == 'RAPPORT_TECHNIQUE' ? 'selected' : ''}>Rapport technique</option>
                        <option value="BREVET"            ${publication.type == 'BREVET'            ? 'selected' : ''}>Brevet</option>
                    </select>
                </div>
                <div class="form-group">
                    <label for="annee">Année *</label>
                    <input type="number" id="annee" name="annee" value="${publication.annee != 0 ? publication.annee : 2025}"
                           min="1990" max="2030" required>
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label for="auteurPrincipalId">Auteur principal *</label>
                    <select id="auteurPrincipalId" name="auteurPrincipalId" required>
                        <option value="">-- Choisir un membre --</option>
                        <c:forEach var="m" items="${membres}">
                            <option value="${m.id}" ${publication.auteurPrincipalId == m.id ? 'selected' : ''}>${m.nomComplet}</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="form-group">
                    <label for="revue">Revue / Conférence</label>
                    <input type="text" id="revue" name="revue" value="${publication.revue}" placeholder="Ex: IEEE Transactions, ICML 2024…">
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label for="doi">DOI</label>
                    <input type="text" id="doi" name="doi" value="${publication.doi}" placeholder="Ex: 10.1109/ACCESS.2024.1234567">
                </div>
                <div class="form-group">
                    <label for="urlDocument">URL du document</label>
                    <input type="url" id="urlDocument" name="urlDocument" value="${publication.urlDocument}" placeholder="https://…">
                </div>
            </div>

            <div class="form-group">
                <label for="resume">Résumé / Abstract</label>
                <textarea id="resume" name="resume" rows="5" placeholder="Résumé de la publication…">${publication.resume}</textarea>
            </div>

            <div style="display:flex;gap:12px;margin-top:8px;">
                <button type="submit" class="btn btn-success">
                    ${empty publication.id || publication.id == 0 ? '➕ Ajouter' : '💾 Enregistrer'}
                </button>
                <a href="${pageContext.request.contextPath}/publications" class="btn btn-primary">Annuler</a>
            </div>
        </form>
    </div>
</div>
</body>
</html>
