<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>LIAS — Membres</title>
    <%@ include file="/WEB-INF/views/includes/head_common.jsp" %>
</head>
<body>
<%@ include file="/WEB-INF/views/includes/navbar.jsp" %>
<div class="main-content">
    <div class="page-header">
        <h2>Gestion des membres</h2>
        <p>Liste complète des membres actifs du laboratoire LIAS</p>
    </div>
    <c:if test="${param.success == 'ok'}">
        <div class="alert alert-success">✔ Membre enregistré avec succès.</div>
    </c:if>
    <c:if test="${param.success == 'supprime'}">
        <div class="alert alert-success">✔ Membre désactivé (historique conservé).</div>
    </c:if>
    <div class="card">
        <div class="card-header">
            <h3>👥 Membres (${membres.size()})</h3>
            <a href="${pageContext.request.contextPath}/membres?action=form" class="btn btn-primary">+ Nouveau membre</a>
        </div>
        <table>
            <thead>
                <tr>
                    <th>#</th>
                    <th>Nom complet</th>
                    <th>Email</th>
                    <th>Statut</th>
                    <th>Rôle</th>
                    <th>Équipe</th>
                    <th>Établissement</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="m" items="${membres}" varStatus="st">
                <tr>
                    <td style="color:#999">${st.count}</td>
                    <td><strong>${m.nomComplet}</strong></td>
                    <td>${m.email}</td>
                    <td><span class="badge badge-${m.statut}">${m.statut}</span></td>
                    <td>
                        <c:choose>
                            <c:when test="${m.roleActuel != null}">${m.roleActuel}</c:when>
                            <c:otherwise><span style="color:#bbb">—</span></c:otherwise>
                        </c:choose>
                    </td>
                    <td>
                        <c:choose>
                            <c:when test="${not empty m.equipeNom}">${m.equipeNom}</c:when>
                            <c:otherwise><span style="color:#bbb">—</span></c:otherwise>
                        </c:choose>
                    </td>
                    <td>${m.etablissement}</td>
                    <td>
                        <a href="${pageContext.request.contextPath}/membres?action=edit&id=${m.id}" class="btn btn-warning btn-sm">Modifier</a>
                        <a href="${pageContext.request.contextPath}/membres?action=delete&id=${m.id}" class="btn btn-danger btn-sm" onclick="return confirm('Désactiver ce membre ?')">Désactiver</a>
                    </td>
                </tr>
                </c:forEach>
                <c:if test="${empty membres}">
                <tr>
                    <td colspan="8" style="text-align:center; color:#bbb; padding:32px;">Aucun membre trouvé.</td>
                </tr>
                </c:if>
            </tbody>
        </table>
    </div>
</div>
</body>
</html>