<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>LIAS — Formulaire événement</title>
    <%@ include file="/WEB-INF/views/includes/head_common.jsp" %>
</head>
<body>
<%@ include file="/WEB-INF/views/includes/navbar.jsp" %>
<div class="main-content">
    <div class="page-header">
        <h2>${empty evenement.id || evenement.id == 0 ? '➕ Nouvel événement' : '✏ Modifier l\'événement'}</h2>
        <p><a href="${pageContext.request.contextPath}/evenements" style="color:#1a3a5c;">← Retour à la liste</a></p>
    </div>

    <c:if test="${not empty erreur}">
        <div class="alert alert-error">⚠ ${erreur}</div>
    </c:if>

    <div class="form-card" style="max-width:760px;">
        <form method="post" action="${pageContext.request.contextPath}/evenements">
            <c:if test="${not empty evenement.id && evenement.id != 0}">
                <input type="hidden" name="id" value="${evenement.id}">
            </c:if>

            <div class="form-group">
                <label for="titre">Titre de l'événement *</label>
                <input type="text" id="titre" name="titre" value="${evenement.titre}" required placeholder="Ex: Workshop IA & Big Data 2025">
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label for="type">Type *</label>
                    <select id="type" name="type" required>
                        <option value="">-- Choisir --</option>
                        <option value="CONFERENCE"    ${evenement.type == 'CONFERENCE'    ? 'selected' : ''}>Conférence</option>
                        <option value="SEMINAIRE"     ${evenement.type == 'SEMINAIRE'     ? 'selected' : ''}>Séminaire</option>
                        <option value="WORKSHOP"      ${evenement.type == 'WORKSHOP'      ? 'selected' : ''}>Workshop</option>
                        <option value="JOURNEE_ETUDE" ${evenement.type == 'JOURNEE_ETUDE' ? 'selected' : ''}>Journée d'étude</option>
                        <option value="SOUTENANCE"    ${evenement.type == 'SOUTENANCE'    ? 'selected' : ''}>Soutenance</option>
                        <option value="REUNION"       ${evenement.type == 'REUNION'       ? 'selected' : ''}>Réunion</option>
                    </select>
                </div>
                <div class="form-group">
                    <label for="statut">Statut</label>
                    <select id="statut" name="statut">
                        <option value="PLANIFIE"  ${evenement.statut == 'PLANIFIE'  ? 'selected' : ''}>Planifié</option>
                        <option value="EN_COURS"  ${evenement.statut == 'EN_COURS'  ? 'selected' : ''}>En cours</option>
                        <option value="TERMINE"   ${evenement.statut == 'TERMINE'   ? 'selected' : ''}>Terminé</option>
                        <option value="ANNULE"    ${evenement.statut == 'ANNULE'    ? 'selected' : ''}>Annulé</option>
                    </select>
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label for="dateDebut">Date de début</label>
                    <input type="date" id="dateDebut" name="dateDebut"
                           value="<fmt:formatDate value='${evenement.dateDebut}' pattern='yyyy-MM-dd'/>">
                </div>
                <div class="form-group">
                    <label for="dateFin">Date de fin</label>
                    <input type="date" id="dateFin" name="dateFin"
                           value="<fmt:formatDate value='${evenement.dateFin}' pattern='yyyy-MM-dd'/>">
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label for="lieu">Lieu</label>
                    <input type="text" id="lieu" name="lieu" value="${evenement.lieu}" placeholder="FSBM, Casablanca…">
                </div>
                <div class="form-group">
                    <label for="organisateurId">Organisateur principal</label>
                    <select id="organisateurId" name="organisateurId">
                        <option value="">-- Choisir un membre --</option>
                        <c:forEach var="m" items="${membres}">
                            <option value="${m.id}" ${evenement.organisateurId == m.id ? 'selected' : ''}>${m.nomComplet}</option>
                        </c:forEach>
                    </select>
                </div>
            </div>

            <div class="form-group">
                <label for="urlProgramme">URL du programme / document</label>
                <input type="url" id="urlProgramme" name="urlProgramme" value="${evenement.urlProgramme}" placeholder="https://…">
            </div>

            <div class="form-group">
                <label for="description">Description</label>
                <textarea id="description" name="description" rows="4" placeholder="Objectifs, thèmes, intervenants…">${evenement.description}</textarea>
            </div>

            <div style="display:flex;gap:12px;margin-top:8px;">
                <button type="submit" class="btn btn-success">
                    ${empty evenement.id || evenement.id == 0 ? '➕ Créer l\'événement' : '💾 Enregistrer'}
                </button>
                <a href="${pageContext.request.contextPath}/evenements" class="btn btn-primary">Annuler</a>
            </div>
        </form>
    </div>
</div>
</body>
</html>
