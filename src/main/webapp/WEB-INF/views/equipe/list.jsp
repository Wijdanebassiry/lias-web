<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>LIAS — Équipes</title>
    <%@ include file="/WEB-INF/views/includes/head_common.jsp" %>
    <style>
        .equipe-grid { display:grid; grid-template-columns:repeat(auto-fill,minmax(300px,1fr)); gap:20px; margin-bottom:28px; }
        .equipe-card { background:white; border-radius:12px; padding:24px; box-shadow:0 2px 12px rgba(0,0,0,0.06); border-top:4px solid #1a3a5c; }
        .equipe-card h4 { font-size:16px; color:#1a3a5c; font-weight:700; margin-bottom:8px; }
        .equipe-card p  { font-size:13px; color:#888; line-height:1.6; margin-bottom:14px; }
        .equipe-card .nb { display:inline-block; background:#e3f2fd; color:#1565c0; padding:4px 12px; border-radius:20px; font-size:12px; font-weight:600; }
        .equipe-card .actions { display:flex; gap:8px; margin-top:14px; }
    </style>
</head>
<body>
<%@ include file="/WEB-INF/views/includes/navbar.jsp" %>
<div class="main-content">
    <div class="page-header">
        <h2>🏛 Équipes de recherche</h2>
        <p><strong>${totalEquipes}</strong> équipe(s) active(s)</p>
    </div>

    <c:if test="${param.success == 'ok'}">
        <div class="alert alert-success">✔ Équipe enregistrée avec succès.</div>
    </c:if>
    <c:if test="${param.success == 'deleted'}">
        <div class="alert alert-success">✔ Équipe archivée.</div>
    </c:if>

    <div style="display:flex;justify-content:flex-end;margin-bottom:20px;">
        <a href="${pageContext.request.contextPath}/equipes?action=new" class="btn btn-success">+ Nouvelle équipe</a>
    </div>

    <div class="equipe-grid">
        <c:forEach var="equipe" items="${equipes}">
        <div class="equipe-card">
            <h4>🔬 ${equipe.nom}</h4>
            <p>${not empty equipe.description ? equipe.description : 'Aucune description.'}</p>
            <span class="nb">👥 ${equipe.nbMembres} membre(s)</span>
            <div class="actions">
                <a href="${pageContext.request.contextPath}/equipes?action=edit&id=${equipe.id}" class="btn btn-warning btn-sm">Modifier</a>
                <a href="${pageContext.request.contextPath}/equipes?action=delete&id=${equipe.id}" class="btn btn-danger btn-sm"
                   onclick="return confirm('Archiver cette équipe ?')">Archiver</a>
            </div>
        </div>
        </c:forEach>
        <c:if test="${empty equipes}">
            <p style="color:#bbb;padding:20px;">Aucune équipe enregistrée.</p>
        </c:if>
    </div>
</div>
</body>
</html>