<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>LIAS — Rôles & Gouvernance</title>
    <%@ include file="/WEB-INF/views/includes/head_common.jsp" %>
    <style>
        .role-DIRECTEUR      { background:#1a3a5c;color:white;padding:3px 10px;border-radius:20px;font-size:11px;font-weight:600; }
        .role-VICE_DIRECTEUR { background:#2c5364;color:white;padding:3px 10px;border-radius:20px;font-size:11px;font-weight:600; }
        .role-CHEF_EQUIPE    { background:#e3f2fd;color:#1565c0;padding:3px 10px;border-radius:20px;font-size:11px;font-weight:600; }
        .role-MEMBRE         { background:#f5f5f5;color:#666;padding:3px 10px;border-radius:20px;font-size:11px;font-weight:600; }
        .actuel-badge { background:#e8f5e9;color:#27ae60;padding:2px 8px;border-radius:12px;font-size:11px;font-weight:600; }
        .section-title { font-size:16px;font-weight:700;color:#1a3a5c;margin:24px 0 14px;padding-bottom:8px;border-bottom:2px solid #e0e0e0; }
    </style>
</head>
<body>
<%@ include file="/WEB-INF/views/includes/navbar.jsp" %>
<div class="main-content">
    <div class="page-header">
        <h2>🎖 Rôles & Gouvernance</h2>
        <p>Historique complet des rôles et mandats des membres du laboratoire LIAS</p>
    </div>

    <c:if test="${param.success == 'ok'}">
        <div class="alert alert-success">✔ Rôle attribué avec succès.</div>
    </c:if>
    <c:if test="${param.success == 'cloture'}">
        <div class="alert alert-success">✔ Rôle clôturé — historique conservé.</div>
    </c:if>

    <div style="display:flex;justify-content:flex-end;margin-bottom:16px;">
        <a href="${pageContext.request.contextPath}/roles?action=new" class="btn btn-success">+ Attribuer un rôle</a>
    </div>

    <%-- Rôles actuels --%>
    <div class="section-title">👑 Gouvernance actuelle</div>
    <div class="card">
        <table>
            <thead>
                <tr><th>Membre</th><th>Rôle</th><th>Depuis</th><th>Statut</th><th>Action</th></tr>
            </thead>
            <tbody>
                <c:forEach var="r" items="${rolesActuels}">
                <tr>
                    <td><strong>${r.membreNom}</strong></td>
                    <td><span class="role-${r.role}">${r.roleLabel}</span></td>
                    <td><fmt:formatDate value="${r.dateDebut}" pattern="dd/MM/yyyy"/></td>
                    <td><span class="actuel-badge">● En cours</span></td>
                    <td>
                        <a href="${pageContext.request.contextPath}/roles?action=cloturer&id=${r.id}"
                           class="btn btn-warning btn-sm"
                           onclick="return confirm('Clôturer ce mandat ?')">Clôturer</a>
                    </td>
                </tr>
                </c:forEach>
                <c:if test="${empty rolesActuels}">
                    <tr><td colspan="5" style="text-align:center;color:#bbb;padding:24px;">Aucun rôle actif.</td></tr>
                </c:if>
            </tbody>
        </table>
    </div>

    <%-- Historique complet --%>
    <div class="section-title">📜 Historique complet des mandats</div>
    <div class="card">
        <table>
            <thead>
                <tr><th>Membre</th><th>Rôle</th><th>Début</th><th>Fin</th><th>Commentaire</th></tr>
            </thead>
            <tbody>
                <c:forEach var="r" items="${tousLesRoles}">
                <tr>
                    <td><strong>${r.membreNom}</strong></td>
                    <td><span class="role-${r.role}">${r.roleLabel}</span></td>
                    <td><fmt:formatDate value="${r.dateDebut}" pattern="dd/MM/yyyy"/></td>
                    <td>
                        <c:choose>
                            <c:when test="${empty r.dateFin}">
                                <span class="actuel-badge">En cours</span>
                            </c:when>
                            <c:otherwise>
                                <fmt:formatDate value="${r.dateFin}" pattern="dd/MM/yyyy"/>
                            </c:otherwise>
                        </c:choose>
                    </td>
                    <td style="color:#888;font-size:12px;">${r.commentaire}</td>
                </tr>
                </c:forEach>
                <c:if test="${empty tousLesRoles}">
                    <tr><td colspan="5" style="text-align:center;color:#bbb;padding:24px;">Aucun historique.</td></tr>
                </c:if>
            </tbody>
        </table>
    </div>
</div>
</body>
</html>