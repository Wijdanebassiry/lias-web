<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>LIAS — Demande d'adhésion</title>
    <%@ include file="/WEB-INF/views/includes/head_common.jsp" %>
</head>
<body>
<%@ include file="/WEB-INF/views/includes/navbar.jsp" %>
<div class="main-content">
    <div class="page-header">
        <h2>📋 Demande d'adhésion au laboratoire LIAS</h2>
        <p>Remplissez ce formulaire pour soumettre votre candidature au laboratoire.</p>
    </div>

    <c:if test="${param.success == 'submitted'}">
        <div class="alert alert-success">✔ Votre demande a été soumise avec succès. Le directeur vous contactera.</div>
    </c:if>
    <c:if test="${not empty erreur}">
        <div class="alert alert-error">⚠ ${erreur}</div>
    </c:if>

    <div class="form-card" style="max-width:700px;">
        <form method="post" action="${pageContext.request.contextPath}/adhesion">

            <div class="form-row">
                <div class="form-group">
                    <label>Nom *</label>
                    <input type="text" name="nom" value="${demande.nom}" required placeholder="Votre nom">
                </div>
                <div class="form-group">
                    <label>Prénom *</label>
                    <input type="text" name="prenom" value="${demande.prenom}" required placeholder="Votre prénom">
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label>Email *</label>
                    <input type="email" name="email" value="${demande.email}" required placeholder="votre@email.com">
                </div>
                <div class="form-group">
                    <label>Téléphone</label>
                    <input type="tel" name="telephone" value="${demande.telephone}" placeholder="+212 6XX XXX XXX">
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label>Établissement</label>
                    <input type="text" name="etablissement" value="${demande.etablissement}" placeholder="Université, école...">
                </div>
                <div class="form-group">
                    <label>Type de membership souhaité</label>
                    <select name="statutDemande">
                        <option value="DOCTORANT">Doctorant</option>
                        <option value="ASSOCIE">Associé</option>
                        <option value="PERMANENT">Permanent</option>
                    </select>
                </div>
            </div>

            <div class="form-group">
                <label>Lettre de motivation *</label>
                <textarea name="motivation" rows="6" required
                    placeholder="Décrivez vos motivations, vos thématiques de recherche, vos travaux antérieurs...">${demande.motivation}</textarea>
            </div>

            <div class="form-group">
                <label>URL de votre CV (optionnel)</label>
                <input type="url" name="cvUrl" value="${demande.cvUrl}" placeholder="https://...">
            </div>

            <div style="display:flex;gap:12px;margin-top:8px;">
                <button type="submit" class="btn btn-success">📤 Soumettre ma candidature</button>
                <a href="${pageContext.request.contextPath}/dashboard" class="btn btn-primary">Annuler</a>
            </div>
        </form>
    </div>
</div>
</body>
</html>