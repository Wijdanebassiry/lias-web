<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>LIAS — Membre</title>
    <%@ include file="/WEB-INF/views/includes/head_common.jsp" %>
</head>
<body>
<%@ include file="/WEB-INF/views/includes/navbar.jsp" %>
<div class="main-content">
    <div class="page-header">
        <h2>${empty membre.id || membre.id == 0 ? '➕ Nouveau membre' : '✏ Modifier le membre'}</h2>
        <p><a href="${pageContext.request.contextPath}/membres" style="color:#3498db;">← Retour à la liste</a></p>
    </div>

    <c:if test="${not empty erreur}">
        <div class="alert alert-error">⚠ ${erreur}</div>
    </c:if>

    <div class="form-card" style="max-width:720px;">
        <form method="post" action="${pageContext.request.contextPath}/membres">
            <c:if test="${not empty membre.id && membre.id != 0}">
                <input type="hidden" name="id" value="${membre.id}">
            </c:if>

            <div class="form-row">
                <div class="form-group">
                    <label>Nom *</label>
                    <input type="text" name="nom" value="${membre.nom}" required placeholder="Nom de famille">
                </div>
                <div class="form-group">
                    <label>Prénom *</label>
                    <input type="text" name="prenom" value="${membre.prenom}" required placeholder="Prénom">
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label>Email *</label>
                    <input type="email" name="email" value="${membre.email}" required placeholder="email@lias.ma">
                </div>
                <div class="form-group">
                    <label>Mot de passe ${empty membre.id || membre.id == 0 ? '*' : '(laisser vide = inchangé)'}</label>
                    <input type="password" name="motDePasse" placeholder="••••••••"
                           ${empty membre.id || membre.id == 0 ? 'required' : ''}>
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label>Statut *</label>
                    <select name="statut" required>
                        <option value="">-- Choisir --</option>
                        <option value="PERMANENT" ${membre.statut == 'PERMANENT' ? 'selected':''}>Permanent</option>
                        <option value="ASSOCIE"   ${membre.statut == 'ASSOCIE'   ? 'selected':''}>Associé</option>
                        <option value="DOCTORANT" ${membre.statut == 'DOCTORANT' ? 'selected':''}>Doctorant</option>
                        <option value="RETRAITE"  ${membre.statut == 'RETRAITE'  ? 'selected':''}>Retraité</option>
                        <option value="ANCIEN"    ${membre.statut == 'ANCIEN'    ? 'selected':''}>Ancien</option>
                    </select>
                </div>
                <div class="form-group">
                    <label>Équipe</label>
                    <select name="equipeId">
                        <option value="">-- Aucune équipe --</option>
                        <c:forEach var="eq" items="${equipes}">
                            <option value="${eq.id}" ${membre.equipeId == eq.id ? 'selected':''}>${eq.nom}</option>
                        </c:forEach>
                    </select>
                </div>
            </div>

            <div class="form-group">
                <label>Établissement</label>
                <input type="text" name="etablissement" value="${membre.etablissement}" placeholder="FSBM Casablanca...">
            </div>

            <div class="form-group">
                <label>Biographie</label>
                <textarea name="bio" rows="4" placeholder="Thématiques de recherche, parcours...">${membre.bio}</textarea>
            </div>

            <div style="display:flex;gap:12px;margin-top:8px;">
                <button type="submit" class="btn btn-success">
                    ${empty membre.id || membre.id == 0 ? '➕ Ajouter' : '💾 Enregistrer'}
                </button>
                <a href="${pageContext.request.contextPath}/membres" class="btn btn-primary">Annuler</a>
            </div>
        </form>
    </div>
</div>
</body>
</html>