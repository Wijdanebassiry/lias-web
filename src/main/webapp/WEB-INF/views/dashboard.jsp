<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>LIAS — Tableau de bord</title>
    <%@ include file="/WEB-INF/views/includes/head_common.jsp" %>
    <style>
        /* ── Background IA animé ── */
        body {
            background: #0a0e1a;
            min-height: 100vh;
        }
        .main-content {
            background: transparent;
            position: relative;
            z-index: 1;
        }

        /* Particules / grille IA */
        .ai-bg {
            position: fixed;
            top: 0; left: 0;
            width: 100%; height: 100%;
            z-index: 0;
            overflow: hidden;
            pointer-events: none;
        }
        .ai-bg canvas { width:100%; height:100%; }

        /* ── Layout ── */
        .dashboard-wrap {
            position: relative;
            z-index: 2;
            padding: 28px 32px;
            max-width: 1400px;
            margin: 0 auto;
        }

        /* ── Welcome banner ── */
        .welcome-card {
            background: linear-gradient(135deg, rgba(26,58,92,0.9), rgba(22,160,133,0.7));
            backdrop-filter: blur(12px);
            border: 1px solid rgba(255,255,255,0.1);
            border-radius: 20px;
            padding: 32px 36px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 28px;
            color: white;
        }
        .welcome-card h2 { font-size: 24px; font-weight: 800; margin-bottom: 6px; }
        .welcome-card p  { font-size: 13px; opacity: 0.8; }
        .welcome-badge {
            background: rgba(255,255,255,0.15);
            border: 1px solid rgba(255,255,255,0.2);
            padding: 10px 20px;
            border-radius: 12px;
            font-size: 13px;
            font-weight: 700;
            color: white;
            letter-spacing: 1px;
        }
        .ai-pulse {
            width: 10px; height: 10px;
            background: #2ecc71;
            border-radius: 50%;
            display: inline-block;
            margin-right: 8px;
            animation: pulse 1.5s infinite;
        }
        @keyframes pulse {
            0%,100% { box-shadow: 0 0 0 0 rgba(46,204,113,0.5); }
            50%      { box-shadow: 0 0 0 8px rgba(46,204,113,0); }
        }

        /* ── KPI Cards ── */
        .kpi-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(200px, 1fr));
            gap: 16px;
            margin-bottom: 28px;
        }
        .kpi-card {
            background: rgba(255,255,255,0.05);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255,255,255,0.08);
            border-radius: 16px;
            padding: 22px 20px;
            position: relative;
            overflow: hidden;
            transition: transform 0.2s, border-color 0.2s;
            cursor: default;
        }
        .kpi-card:hover {
            transform: translateY(-4px);
            border-color: rgba(255,255,255,0.2);
        }
        .kpi-card::before {
            content: '';
            position: absolute;
            top: 0; left: 0; right: 0;
            height: 3px;
            border-radius: 16px 16px 0 0;
        }
        .kpi-card.blue::before   { background: linear-gradient(90deg,#3498db,#2980b9); }
        .kpi-card.green::before  { background: linear-gradient(90deg,#2ecc71,#27ae60); }
        .kpi-card.orange::before { background: linear-gradient(90deg,#f39c12,#e67e22); }
        .kpi-card.purple::before { background: linear-gradient(90deg,#9b59b6,#8e44ad); }
        .kpi-card.teal::before   { background: linear-gradient(90deg,#1abc9c,#16a085); }
        .kpi-card.red::before    { background: linear-gradient(90deg,#e74c3c,#c0392b); }

        .kpi-icon { font-size: 28px; margin-bottom: 12px; }
        .kpi-num  { font-size: 36px; font-weight: 900; color: white; line-height: 1; margin-bottom: 6px; }
        .kpi-lbl  { font-size: 12px; color: rgba(255,255,255,0.5); font-weight: 500; text-transform: uppercase; letter-spacing: 0.5px; }

        /* ── Grid 2 cols ── */
        .grid-2 { display: grid; grid-template-columns: 1fr 1fr; gap: 20px; margin-bottom: 28px; }
        @media (max-width: 900px) { .grid-2 { grid-template-columns: 1fr; } }

        /* ── Glass panels ── */
        .glass-panel {
            background: rgba(255,255,255,0.04);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255,255,255,0.08);
            border-radius: 16px;
            padding: 22px;
        }
        .panel-title {
            font-size: 14px;
            font-weight: 700;
            color: rgba(255,255,255,0.85);
            margin-bottom: 18px;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }
        .panel-title a {
            font-size: 12px;
            color: #3498db;
            text-decoration: none;
            font-weight: 500;
        }

        /* ── Événements ── */
        .event-item {
            display: flex;
            align-items: center;
            gap: 14px;
            padding: 12px 0;
            border-bottom: 1px solid rgba(255,255,255,0.05);
        }
        .event-item:last-child { border-bottom: none; }
        .event-dot {
            width: 8px; height: 8px;
            border-radius: 50%;
            background: #e67e22;
            flex-shrink: 0;
        }
        .event-dot.active { background: #2ecc71; animation: pulse 1.5s infinite; }
        .event-info strong { font-size: 13px; color: rgba(255,255,255,0.85); display: block; }
        .event-info span   { font-size: 11px; color: rgba(255,255,255,0.4); }
        .event-date { font-size: 11px; color: #3498db; font-weight: 600; white-space: nowrap; }

        /* ── Barres publications ── */
        .pub-bar-row { display: flex; align-items: center; gap: 10px; margin-bottom: 12px; }
        .pub-bar-year { font-size: 12px; color: rgba(255,255,255,0.5); width: 36px; text-align: right; }
        .pub-bar-track { flex: 1; background: rgba(255,255,255,0.06); border-radius: 6px; height: 8px; }
        .pub-bar-fill { background: linear-gradient(90deg,#3498db,#1abc9c); border-radius: 6px; height: 8px; transition: width 0.8s ease; }
        .pub-bar-count { font-size: 12px; color: #3498db; font-weight: 700; width: 24px; }

        /* ── Modules ── */
        .modules-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(160px, 1fr));
            gap: 14px;
        }
        .module-btn {
            background: rgba(255,255,255,0.04);
            border: 1px solid rgba(255,255,255,0.08);
            border-radius: 14px;
            padding: 20px 16px;
            text-align: center;
            text-decoration: none;
            transition: all 0.2s;
            display: block;
        }
        .module-btn:hover {
            background: rgba(52,152,219,0.15);
            border-color: rgba(52,152,219,0.4);
            transform: translateY(-2px);
        }
        .module-btn.disabled {
            opacity: 0.35;
            cursor: not-allowed;
        }
        .module-btn .m-icon { font-size: 28px; margin-bottom: 10px; }
        .module-btn .m-name { font-size: 13px; font-weight: 600; color: rgba(255,255,255,0.85); }
        .module-btn .m-desc { font-size: 11px; color: rgba(255,255,255,0.35); margin-top: 4px; }

        /* ── Section header ── */
        .section-hdr {
            font-size: 13px;
            font-weight: 700;
            color: rgba(255,255,255,0.4);
            text-transform: uppercase;
            letter-spacing: 1px;
            margin: 28px 0 16px;
        }
    </style>
</head>
<body>
<%@ include file="/WEB-INF/views/includes/navbar.jsp" %>

<%-- Background IA animé --%>
<div class="ai-bg">
    <canvas id="aiCanvas"></canvas>
</div>

<div class="dashboard-wrap">

    <%-- Welcome --%>
    <div class="welcome-card">
        <div>
            <h2>Bonjour, ${sessionScope.membreConnecte.nomComplet} 👋</h2>
            <p>
                <span class="ai-pulse"></span>
                Laboratoire d'Intelligence Artificielle et Syst&egrave;mes &mdash; FSBM Casablanca
            </p>
        </div>
        <div class="welcome-badge">${sessionScope.membreRole != null ? sessionScope.membreRole : 'MEMBRE'}</div>
    </div>

    <%-- KPI --%>
    <div class="kpi-grid">
        <div class="kpi-card blue">
            <div class="kpi-icon">👥</div>
            <div class="kpi-num">${totalMembres}</div>
            <div class="kpi-lbl">Membres actifs</div>
        </div>
        <div class="kpi-card green">
            <div class="kpi-icon">🎓</div>
            <div class="kpi-num">${permanents}</div>
            <div class="kpi-lbl">Permanents</div>
        </div>
        <div class="kpi-card orange">
            <div class="kpi-icon">📚</div>
            <div class="kpi-num">${doctorants}</div>
            <div class="kpi-lbl">Doctorants</div>
        </div>
        <div class="kpi-card purple">
            <div class="kpi-icon">📄</div>
            <div class="kpi-num">${totalPublications}</div>
            <div class="kpi-lbl">Publications</div>
        </div>
        <div class="kpi-card teal">
            <div class="kpi-icon">📅</div>
            <div class="kpi-num">${totalEvenements}</div>
            <div class="kpi-lbl">Événements</div>
        </div>
        <div class="kpi-card red">
            <div class="kpi-icon">🔔</div>
            <div class="kpi-num">${planifies}</div>
            <div class="kpi-lbl">Planifiés</div>
        </div>
    </div>

    <%-- Deux colonnes --%>
    <div class="grid-2">

        <%-- Événements à venir --%>
        <div class="glass-panel">
            <div class="panel-title">
                📅 Prochains événements
                <a href="${pageContext.request.contextPath}/evenements">Voir tous →</a>
            </div>
            <c:choose>
                <c:when test="${not empty evenementsAVenir}">
                    <c:forEach var="ev" items="${evenementsAVenir}">
                    <div class="event-item">
                        <div class="event-dot ${ev.statut == 'EN_COURS' ? 'active' : ''}"></div>
                        <div class="event-info" style="flex:1;">
                            <strong>${ev.titre}</strong>
                            <span>${ev.typeLabel} &mdash; ${ev.lieu}</span>
                        </div>
                        <div class="event-date">
                            <fmt:formatDate value="${ev.dateDebut}" pattern="dd MMM"/>
                        </div>
                    </div>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <p style="color:rgba(255,255,255,0.3);font-size:13px;text-align:center;padding:20px;">
                        Aucun événement planifié.
                    </p>
                </c:otherwise>
            </c:choose>
        </div>

        <%-- Publications par année --%>
        <div class="glass-panel">
            <div class="panel-title">
                📊 Publications par année
                <a href="${pageContext.request.contextPath}/publications">Voir toutes →</a>
            </div>
            <c:choose>
                <c:when test="${not empty statsParAnnee}">
                    <c:set var="maxPub" value="1"/>
                    <c:forEach var="s" items="${statsParAnnee}">
                        <c:if test="${s[1] > maxPub}"><c:set var="maxPub" value="${s[1]}"/></c:if>
                    </c:forEach>
                    <c:forEach var="s" items="${statsParAnnee}">
                    <div class="pub-bar-row">
                        <span class="pub-bar-year">${s[0]}</span>
                        <div class="pub-bar-track">
                            <div class="pub-bar-fill" style="width:${s[1]*100/maxPub}%"></div>
                        </div>
                        <span class="pub-bar-count">${s[1]}</span>
                    </div>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <p style="color:rgba(255,255,255,0.3);font-size:13px;text-align:center;padding:20px;">
                        Aucune publication enregistrée.
                    </p>
                </c:otherwise>
            </c:choose>
        </div>
    </div>

    <%-- Modules --%>
    <div class="section-hdr">Modules</div>
    <div class="modules-grid">
        <a href="${pageContext.request.contextPath}/membres" class="module-btn">
            <div class="m-icon">👤</div>
            <div class="m-name">Membres</div>
            <div class="m-desc">Profils et statuts</div>
        </a>
        <a href="${pageContext.request.contextPath}/equipes" class="module-btn">
            <div class="m-icon">🏛</div>
            <div class="m-name">Équipes</div>
            <div class="m-desc">Groupes de recherche</div>
        </a>
        <a href="${pageContext.request.contextPath}/roles" class="module-btn">
            <div class="m-icon">🎖</div>
            <div class="m-name">Rôles</div>
            <div class="m-desc">Gouvernance</div>
        </a>
        <a href="${pageContext.request.contextPath}/publications" class="module-btn">
            <div class="m-icon">📄</div>
            <div class="m-name">Publications</div>
            <div class="m-desc">Production scientifique</div>
        </a>
        <a href="${pageContext.request.contextPath}/evenements" class="module-btn">
            <div class="m-icon">📅</div>
            <div class="m-name">Événements</div>
            <div class="m-desc">Conférences & workshops</div>
        </a>
        <a href="${pageContext.request.contextPath}/materiel" class="module-btn">
            <div class="m-icon">🔧</div>
            <div class="m-name">Matériel</div>
            <div class="m-desc">Inventaire</div>
        </a>
        <a href="${pageContext.request.contextPath}/adhesion" class="module-btn">
            <div class="m-icon">📋</div>
            <div class="m-name">Adhésions</div>
            <div class="m-desc">Candidatures</div>
        </a>
        <a href="${pageContext.request.contextPath}/rapport" class="module-btn">
            <div class="m-icon">📊</div>
            <div class="m-name">Rapport</div>
            <div class="m-desc">Rapport annuel</div>
        </a>
        <a href="${pageContext.request.contextPath}/public" class="module-btn">
            <div class="m-icon">🌐</div>
            <div class="m-name">Site public</div>
            <div class="m-desc">Vue visiteur</div>
        </a>
    </div>

</div>

<%-- Script background IA --%>
<script>
const canvas = document.getElementById('aiCanvas');
const ctx = canvas.getContext('2d');

function resize() {
    canvas.width  = window.innerWidth;
    canvas.height = window.innerHeight;
}
resize();
window.addEventListener('resize', resize);

const NODES = 60;
const nodes = [];

for (let i = 0; i < NODES; i++) {
    nodes.push({
        x: Math.random() * canvas.width,
        y: Math.random() * canvas.height,
        vx: (Math.random() - 0.5) * 0.4,
        vy: (Math.random() - 0.5) * 0.4,
        r: Math.random() * 2 + 1
    });
}

function draw() {
    ctx.clearRect(0, 0, canvas.width, canvas.height);

    // Connexions
    for (let i = 0; i < NODES; i++) {
        for (let j = i + 1; j < NODES; j++) {
            const dx = nodes[i].x - nodes[j].x;
            const dy = nodes[i].y - nodes[j].y;
            const dist = Math.sqrt(dx*dx + dy*dy);
            if (dist < 160) {
                ctx.beginPath();
                ctx.moveTo(nodes[i].x, nodes[i].y);
                ctx.lineTo(nodes[j].x, nodes[j].y);
                ctx.strokeStyle = `rgba(52,152,219,${0.12 * (1 - dist/160)})`;
                ctx.lineWidth = 0.8;
                ctx.stroke();
            }
        }
    }

    // Noeuds
    nodes.forEach(n => {
        ctx.beginPath();
        ctx.arc(n.x, n.y, n.r, 0, Math.PI * 2);
        ctx.fillStyle = 'rgba(52,152,219,0.5)';
        ctx.fill();
    });

    // Mouvement
    nodes.forEach(n => {
        n.x += n.vx;
        n.y += n.vy;
        if (n.x < 0 || n.x > canvas.width)  n.vx *= -1;
        if (n.y < 0 || n.y > canvas.height) n.vy *= -1;
    });

    requestAnimationFrame(draw);
}
draw();
</script>

</body>
</html>