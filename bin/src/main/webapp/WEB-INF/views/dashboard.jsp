<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>LIAS — Tableau de bord</title>
    <%@ include file="/WEB-INF/views/includes/head_common.jsp" %>
</head>
<body>
<%@ include file="/WEB-INF/views/includes/navbar.jsp" %>
<div class="main-content">
    <div class="page-header">
        <h2>Tableau de bord</h2>
        <p>Bienvenue, <strong>${sessionScope.membreConnecte.nomComplet}</strong> —
           <span class="badge-role">${sessionScope.membreRole}</span>
        </p>
    </div>
    <div class="stats-grid">
        <div class="stat-card blue">
            <div class="stat-icon">👥</div>
            <div class="stat-info">
                <span class="stat-number">${totalMembres}</span>
                <span class="stat-label">Membres actifs</span>
            </div>
        </div>
        <div class="stat-card green">
            <div class="stat-icon">🎓</div>
            <div class="stat-info">
                <span class="stat-number">${permanents}</span>
                <span class="stat-label">Permanents</span>
            </div>
        </div>
        <div class="stat-card orange">
            <div class="stat-icon">📚</div>
            <div class="stat-info">
                <span class="stat-number">${doctorants}</span>
                <span class="stat-label">Doctorants</span>
            </div>
        </div>
        <div class="stat-card purple">
            <div class="stat-icon">🤝</div>
            <div class="stat-info">
                <span class="stat-number">${associes}</span>
                <span class="stat-label">Associés</span>
            </div>
        </div>
    </div>
    <h3 class="section-title">Modules</h3>
    <div class="modules-grid">
        <a href="${pageContext.request.contextPath}/membres" class="module-card">
            <div class="module-icon">👤</div>
            <div class="module-name">Membres</div>
            <div class="module-desc">Gérer les profils et rôles</div>
        </a>
        <a href="${pageContext.request.contextPath}/publications" class="module-card">
            <div class="module-icon">📄</div>
            <div class="module-name">Publications</div>
            <div class="module-desc">Production scientifique</div>
        </a>
        <a href="${pageContext.request.contextPath}/evenements" class="module-card">
            <div class="module-icon">📅</div>
            <div class="module-name">Événements</div>
            <div class="module-desc">Conférences et workshops</div>
        </a>
        <a href="#" class="module-card disabled">
            <div class="module-icon">📁</div>
            <div class="module-name">Documents</div>
            <div class="module-desc">GED — à venir</div>
        </a>
        <a href="#" class="module-card disabled">
            <div class="module-icon">🔧</div>
            <div class="module-name">Matériel</div>
            <div class="module-desc">Inventaire — à venir</div>
        </a>
        <a href="#" class="module-card disabled">
            <div class="module-icon">📊</div>
            <div class="module-name">Rapport annuel</div>
            <div class="module-desc">Génération auto — à venir</div>
        </a>
    </div>
</div>
</body>
</html>