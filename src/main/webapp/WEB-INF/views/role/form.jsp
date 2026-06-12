<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>LIAS — Attribuer un rôle</title>
    <%@ include file="/WEB-INF/views/includes/head_common.jsp" %>
</head>
<body>
<%@ include file="/WEB-INF/views/includes/navbar.jsp" %>
<div class="main-content">
    <div class="page-header">
        <h2>🎖 Attribuer un rôle</h2>
        <p><a href="${pageContext.request.contextPath}/roles" style="color:#1a3a5c;">← Retour</a></p>
    </div>

    <c:if test="${not empty erreur}">
        <div class="alert alert-error">⚠ ${erreur}</div>
    </c:if>

    <div class="form-card" style="max-width:560px;">
        <form method="post" action="${pageContext.request.contextPath}/roles">

            <div class="form-group">
                <label>Membre *</label>
                <select name="membreId" required>
                    <option value="">-- Choisir un membre --</option>
                    <c:forEach var="m" items="${membres}">
                        <option value="${m.id}">${m.nomComplet} — ${m.statut}</option>
                    </c:forEach>
                </select>
            </div>

            <div class="form-group">
                <label>Rôle *</label>
                <select name="role" required>
                    <option value="">-- Choisir --</option>
                    <option value="DIRECTEUR">Directeur</option>
                    <option value="VICE_DIRECTEUR">Vice-Directeur</option>
                    <option value="CHEF_EQUIPE">Chef d'équipe</option>
                    <option value="MEMBRE">Membre</option>
                </select>
            </div>

            <div class="form-group">
                <label>Date de début *</label>
                <input type="date" name="dateDebut" required
                       value="${pageContext.response.locale}">
            </div>

            <div class="form-group">
                <label>Commentaire (optionnel)</label>
                <input type="text" name="commentaire" placeholder="Ex: Nommé lors de l'AG du 01/09/2025">
            </div>

            <div style="display:flex;gap:12px;margin-top:8px;">
                <button type="submit" class="btn btn-success">✔ Attribuer le rôle</button>
                <a href="${pageContext.request.contextPath}/roles" class="btn btn-primary">Annuler</a>
            </div>
        </form>
    </div>
</div>
</body>
</html>