<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>LIAS — Tableau de bord</title>
    <%@ include file="/WEB-INF/views/includes/head_common.jsp" %>
    <style>
        .welcome-banner { background: linear-gradient(135deg,#1a3a5c,#2c5364); color:white; border-radius:14px; padding:28px 32px; margin-bottom:28px; display:flex; align-items:center; justify-content:space-between; }
        .welcome-banner h2 { font-size:22px; font-weight:700; margin-bottom:4px; }
        .welcome-banner p { font-size:13px; opacity:0.8; }
        .welcome-badge { background:rgba(255,255,255,0.2); padding:6px 14px; border-radius:20px; font-size:12px; font-weight:700; letter-spacing:1px; }
        .section-header { display:flex; align-items:center; justify-content:space-between; margin:28px 0 14px; }
        .section-header h3 { font-size:16px; color:#1a3a5c; font-weight:700; }
        .section-header a { font-size:12px; color:#1a3a5c; text-decoration:none; }
        .events-upcoming { background:white; border-radius:12px; box-shadow:0 2px 12px rgba(0,0,0,0.06); overflow:hidden; }
        .event-row { display:flex; align-items:center; gap:16px; padding:14px 20px; border-bottom:1px solid #f5f5f5; }
        .event-row:last-child { border-bottom:none; }
        .event-dot { width:10px; height:10px; border-radius:50%; background:#e67e22; flex-shrink:0; }
        .event-dot.green { background:#27ae60; }
        .event-info { flex:1; }
        .event-info strong { font-size:13px; color:#333; display:block; }
        .event-info span { font-size:11px; color:#999; }
        .event-date { font-size:12px; color:#1a3a5c; font-weight:600; white-space:nowrap; }
        .pub-stats { background:white; border-radius:12px; box-shadow:0 2px 12px rgba(0,0,0,0.06); padding:20px 24px; }
        .pub-bar { display:flex; align-items:center; gap:10px; margin-top:12px; }
        .pub-bar-label { font-size:12px; color:#666; width:40px; text-align:right; }
        .pub-bar-track { flex:1; background:#f0f0f0; border-radius:10px; height:10px; }
        .pub-bar-fill { background:#1a3a5c; border-radius:10px; height:10px; transition:width 0.5s; }
        .pub-bar-count { font-size:12px; color:#1a3a5c; font-weight:700; width:30px; }
    </style>
</head>
<body>
<%@ include file="/WEB-INF/views/includes/navbar.jsp" %>
<div class="main-content">

    <%-- Bannière de bienvenue --%>
    <div class="welcome-banner">
        <div>
            <h2>Bonjour, ${sessionScope.membreConnecte.nomComplet} 👋</h2>
            <p>Laboratoire d'Intelligence Artificielle et Systèmes — FSBM Casablanca</p>
        </div>
        <span class="welcome-badge">${sessionScope.membreRole}</span>
    </div>

    <%-- Statistiques membres --%>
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
            <div class="stat-icon">📄</div>
            <div class="stat-info">
                <span class="stat-number">${totalPublications}</span>
                <span class="stat-label">Publications</span>
            </div>
        </div>
        <div class="stat-card" style="border-left-color:#16a085;">
            <div class="stat-icon">📅</div>
            <div class="stat-info">
                <span class="stat-number">${totalEvenements}</span>
                <span class="stat-label">Événements</span>
            </div>
        </div>
        <div class="stat-card" style="border-left-color:#e74c3c;">
            <div class="stat-icon">🔔</div>
            <div class="stat-info">
                <span class="stat-number">${planifies}</span>
                <span class="stat-label">Planifiés</span>
            </div>
        </div>
    </div>

    <%-- Deux colonnes --%>
    <div style="display:grid; grid-template-columns:1fr 1fr; gap:20px; margin-top:8px;">

        <%-- Événements à venir --%>
        <div>
            <div class="section-header">
                <h3>🗓 Prochains événements</h3>
                <a href="${pageContext.request.contextPath}/evenements">Voir tous →</a>
            </div>
            <div class="events-upcoming">
                <c:choose>
                    <c:when test="${not empty evenementsAVenir}">
                        <c:forEach var="ev" items="${evenementsAVenir}">
                        <div class="event-row">
                            <div class="event-dot ${ev.statut == 'EN_COURS' ? 'green' : ''}"></div>
                            <div class="event-info">
                                <strong>${ev.titre}</strong>
                                <span>${ev.typeLabel} — ${ev.lieu}</span>
                            </div>
                            <div class="event-date">
                                <fmt:formatDate value="${ev.dateDebut}" pattern="dd MMM yyyy"/>
                            </div>
                        </div>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <div style="padding:24px;text-align:center;color:#bbb;font-size:13px;">
                            Aucun événement à venir planifié.
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>

        <%-- Publications par année --%>
        <div>
            <div class="section-header">
                <h3>📊 Publications par année</h3>
                <a href="${pageContext.request.contextPath}/publications">Voir toutes →</a>
            </div>
            <div class="pub-stats">
                <c:choose>
                    <c:when test="${not empty statsParAnnee}">
                        <c:set var="maxPub" value="1"/>
                        <c:forEach var="s" items="${statsParAnnee}">
                            <c:if test="${s[1] > maxPub}"><c:set var="maxPub" value="${s[1]}"/></c:if>
                        </c:forEach>
                        <c:forEach var="s" items="${statsParAnnee}">
                        <div class="pub-bar">
                            <span class="pub-bar-label">${s[0]}</span>
                            <div class="pub-bar-track">
                                <div class="pub-bar-fill" style="width:${s[1]*100/maxPub}%"></div>
                            </div>
                            <span class="pub-bar-count">${s[1]}</span>
                        </div>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <div style="text-align:center;color:#bbb;font-size:13px;padding:20px;">
                            Aucune publication enregistrée.
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>

    <%-- Modules --%>
    <h3 class="section-title" style="margin-top:28px;">Modules</h3>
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
