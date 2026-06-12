<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>LIAS — Formulaire membre</title>
    <%@ include file="/WEB-INF/views/includes/head_common.jsp" %>
</head>
<body>
<%@ include file="/WEB-INF/views/includes/navbar.jsp" %>
<div class="main-content">
    <div class="page-header">
        <h2>${empty membre.id || membre.id == 0 ? '➕ Nouveau membre' : '✏ Modifier le membre'}</h2>
        <p><a href="${pageContext.request.contextPath}/membres" style="color:#1a3a5c;">← Retour à la liste</a></p>
    </div>
    <c:if test="${not empty erreur}">
        <div class="alert alert-error">⚠ ${erreur}</div>
    </c:if>
    <div class="form-card">
        <form method="post" action="${pageContext.request.contextPath}/membres?action=save">
            <c:if test="${not empty membre.id && membre.id != 0}">
                <input type="hidden" name="id" value="${membre.id}">
            </c:if>
            <div class="form-row">
                <div class="form-group">
                    <label for="prenom">Prénom *</label>
                    <input type="text" id="prenom" name="prenom" value="${membre.prenom}" required placeholder="Prénom">
                </div>
                <div class="form-group">
                    <label for="nom">Nom *</label>
                    <input type="text" id="nom" name="nom" value="${membre.nom}" required placeholder="Nom de famille">
                </div>
            </div>
            <div class="form-group">
                <label for="email">Email *</label>
                <input type="email" id="email" name="email" value="${membre.email}" required placeholder="email@lias.ma">
            </div>
            <div class="form-group">
                <label for="motDePasse">Mot de passe
                    <c:if test="${not empty membre.id && membre.id != 0}">
                        <span style="font-weight:400; color:#999">(laisser vide pour ne pas changer)</span>
                    </c:if>
                </label>
                <input type="password" id="motDePasse" name="motDePasse" placeholder="Mot de passe">
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label for="statut">Statut *</label>
                    <select id="statut" name="statut" required>
                        <option value="">-- Choisir --</option>
                        <option value="PERMANENT"  ${membre.statut == 'PERMANENT'  ? 'selected' : ''}>Permanent</option>
                        <option value="ASSOCIE"    ${membre.statut == 'ASSOCIE'    ? 'selected' : ''}>Associé</option>
                        <option value="DOCTORANT"  ${membre.statut == 'DOCTORANT'  ? 'selected' : ''}>Doctorant</option>
                        <option value="RETRAITE"   ${membre.statut == 'RETRAITE'   ? 'selected' : ''}>Retraité</option>
                        <option value="ANCIEN"     ${membre.statut == 'ANCIEN'     ? 'selected' : ''}>Ancien</option>
                    </select>
                </div>
                <div class="form-group">
                    <label for="etablissement">Établissement</label>
                    <input type="text" id="etablissement" name="etablissement" value="${membre.etablissement}" placeholder="FSBM, EMI…">
                </div>
            </div>
            <div class="form-group">
                <label for="bio">Bio / Description</label>
                <textarea id="bio" name="bio" rows="4" placeholder="Domaines de recherche, expertise…">${membre.bio}</textarea>
            </div>
            <div style="display:flex; gap:12px; margin-top:8px;">
                <button type="submit" class="btn btn-success">
                    ${empty membre.id || membre.id == 0 ? '➕ Ajouter le membre' : '💾 Enregistrer'}
                </button>
                <a href="${pageContext.request.contextPath}/membres" class="btn btn-primary">Annuler</a>
            </div>
        </form>
    </div>
</div>
</body>
</html>