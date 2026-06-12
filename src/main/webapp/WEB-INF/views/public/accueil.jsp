<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Laboratoire LIAS — FSBM Casablanca</title>
    <style>
        * { margin:0; padding:0; box-sizing:border-box; }
        body { font-family:'Segoe UI',sans-serif; color:#333; background:#f8f9fa; }

        /* NAVBAR PUBLIQUE */
        .pub-nav { background:#1a3a5c; padding:0 40px; display:flex; align-items:center; justify-content:space-between; height:60px; position:sticky; top:0; z-index:100; }
        .pub-nav .brand { color:white; font-size:18px; font-weight:700; text-decoration:none; }
        .pub-nav .nav-links { display:flex; gap:24px; }
        .pub-nav .nav-links a { color:rgba(255,255,255,0.85); text-decoration:none; font-size:14px; }
        .pub-nav .nav-links a:hover { color:white; }
        .pub-nav .btn-login { background:#e67e22; color:white; padding:8px 18px; border-radius:6px; text-decoration:none; font-size:13px; font-weight:600; }

        /* HERO */
        .hero { background:linear-gradient(135deg,#1a3a5c 0%,#2c5364 60%,#16a085 100%); color:white; padding:80px 40px; text-align:center; }
        .hero h1 { font-size:42px; font-weight:800; margin-bottom:16px; }
        .hero h1 span { color:#f39c12; }
        .hero p { font-size:18px; opacity:0.9; max-width:680px; margin:0 auto 32px; line-height:1.7; }
        .hero-btns { display:flex; gap:16px; justify-content:center; flex-wrap:wrap; }
        .hero-btns a { padding:12px 28px; border-radius:8px; font-size:14px; font-weight:600; text-decoration:none; }
        .btn-primary-pub { background:#e67e22; color:white; }
        .btn-outline-pub { border:2px solid white; color:white; }

        /* STATS */
        .stats-section { background:white; padding:40px; display:flex; justify-content:center; gap:60px; flex-wrap:wrap; box-shadow:0 2px 12px rgba(0,0,0,0.06); }
        .stat-item { text-align:center; }
        .stat-item .num { font-size:42px; font-weight:800; color:#1a3a5c; }
        .stat-item .lbl { font-size:14px; color:#888; margin-top:4px; }

        /* SECTIONS */
        .section { padding:60px 40px; max-width:1100px; margin:0 auto; }
        .section-title { font-size:26px; font-weight:700; color:#1a3a5c; margin-bottom:8px; }
        .section-sub { color:#888; font-size:14px; margin-bottom:32px; }
        .section-header { display:flex; justify-content:space-between; align-items:center; margin-bottom:32px; }
        .see-all { color:#1a3a5c; font-size:13px; text-decoration:none; font-weight:600; }

        /* CARDS ÉVÉNEMENTS */
        .events-grid { display:grid; grid-template-columns:repeat(auto-fill,minmax(300px,1fr)); gap:20px; }
        .event-card { background:white; border-radius:12px; padding:20px; box-shadow:0 2px 12px rgba(0,0,0,0.06); border-left:4px solid #e67e22; }
        .event-card .ev-type { font-size:11px; font-weight:700; color:#e67e22; text-transform:uppercase; letter-spacing:1px; margin-bottom:8px; }
        .event-card h4 { font-size:15px; color:#1a3a5c; margin-bottom:8px; line-height:1.4; }
        .event-card .ev-meta { font-size:12px; color:#999; display:flex; gap:12px; flex-wrap:wrap; }

        /* CARDS PUBLICATIONS */
        .pub-list { display:flex; flex-direction:column; gap:12px; }
        .pub-item { background:white; border-radius:10px; padding:16px 20px; box-shadow:0 2px 8px rgba(0,0,0,0.05); display:flex; gap:16px; align-items:flex-start; }
        .pub-year { background:#1a3a5c; color:white; border-radius:8px; padding:6px 12px; font-size:13px; font-weight:700; min-width:52px; text-align:center; flex-shrink:0; }
        .pub-info h4 { font-size:14px; color:#333; margin-bottom:4px; }
        .pub-info span { font-size:12px; color:#999; }

        /* AXES DE RECHERCHE */
        .axes-grid { display:grid; grid-template-columns:repeat(auto-fill,minmax(240px,1fr)); gap:20px; }
        .axe-card { background:white; border-radius:12px; padding:24px; box-shadow:0 2px 12px rgba(0,0,0,0.06); text-align:center; }
        .axe-icon { font-size:36px; margin-bottom:12px; }
        .axe-card h4 { font-size:15px; color:#1a3a5c; font-weight:700; margin-bottom:8px; }
        .axe-card p { font-size:13px; color:#888; line-height:1.6; }

        /* FOOTER */
        .footer { background:#1a3a5c; color:rgba(255,255,255,0.7); padding:32px 40px; text-align:center; font-size:13px; margin-top:40px; }
        .footer strong { color:white; }
    </style>
</head>
<body>

<%-- Navbar publique --%>
<nav class="pub-nav">
    <a href="${pageContext.request.contextPath}/public" class="brand">🔬 Laboratoire LIAS</a>
    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/public">Accueil</a>
        <a href="${pageContext.request.contextPath}/public?page=equipes">Équipes</a>
        <a href="${pageContext.request.contextPath}/public?page=publications">Publications</a>
        <a href="${pageContext.request.contextPath}/public?page=evenements">Événements</a>
    </div>
    <a href="${pageContext.request.contextPath}/login" class="btn-login">🔐 Espace membres</a>
</nav>

<%-- Hero --%>
<div class="hero">
    <h1>Laboratoire <span>LIAS</span></h1>
    <p>Laboratoire d'Intelligence Artificielle et Systèmes — Faculté des Sciences Ben M'Sik, Université Hassan II de Casablanca</p>
    <div class="hero-btns">
        <a href="${pageContext.request.contextPath}/public?page=publications" class="btn-primary-pub">Nos publications</a>
        <a href="${pageContext.request.contextPath}/public?page=equipes" class="btn-outline-pub">Nos équipes</a>
        <a href="${pageContext.request.contextPath}/adhesion?action=new" class="btn-outline-pub">Rejoindre le labo</a>
    </div>
</div>

<%-- Stats --%>
<div class="stats-section">
    <div class="stat-item">
        <div class="num">${totalMembres}</div>
        <div class="lbl">Membres actifs</div>
    </div>
    <div class="stat-item">
        <div class="num">${totalPublications}</div>
        <div class="lbl">Publications</div>
    </div>
    <div class="stat-item">
        <div class="num">${totalEvenements}</div>
        <div class="lbl">Événements organisés</div>
    </div>
    <div class="stat-item">
        <div class="num">3</div>
        <div class="lbl">Équipes de recherche</div>
    </div>
</div>

<%-- Axes de recherche --%>
<div class="section">
    <div class="section-header">
        <div>
            <div class="section-title">🔬 Axes de recherche</div>
            <div class="section-sub">Nos domaines d'expertise scientifique</div>
        </div>
    </div>
    <div class="axes-grid">
        <div class="axe-card">
            <div class="axe-icon">🤖</div>
            <h4>Intelligence Artificielle & ML</h4>
            <p>Deep Learning, NLP, Vision par ordinateur, apprentissage fédéré</p>
        </div>
        <div class="axe-card">
            <div class="axe-icon">📊</div>
            <h4>Big Data & Cloud</h4>
            <p>Traitement massif, architectures distribuées, streaming temps-réel</p>
        </div>
        <div class="axe-card">
            <div class="axe-icon">🔒</div>
            <h4>Sécurité & Réseaux</h4>
            <p>Cybersécurité, détection d'intrusions, protocoles sécurisés</p>
        </div>
        <div class="axe-card">
            <div class="axe-icon">🌐</div>
            <h4>Web Sémantique & KG</h4>
            <p>Graphes de connaissances, ontologies, SPARQL, données liées</p>
        </div>
    </div>
</div>

<%-- Événements à venir --%>
<div style="background:white;padding:20px 0;">
<div class="section">
    <div class="section-header">
        <div>
            <div class="section-title">📅 Prochains événements</div>
            <div class="section-sub">Conférences, séminaires et workshops à venir</div>
        </div>
        <a href="${pageContext.request.contextPath}/public?page=evenements" class="see-all">Voir tous →</a>
    </div>
    <div class="events-grid">
        <c:choose>
            <c:when test="${not empty evenementsAVenir}">
                <c:forEach var="ev" items="${evenementsAVenir}">
                <div class="event-card">
                    <div class="ev-type">${ev.typeLabel}</div>
                    <h4>${ev.titre}</h4>
                    <div class="ev-meta">
                        <span>📍 ${ev.lieu}</span>
                        <span>📅 <fmt:formatDate value="${ev.dateDebut}" pattern="dd MMM yyyy"/></span>
                    </div>
                </div>
                </c:forEach>
            </c:when>
            <c:otherwise>
                <p style="color:#bbb;">Aucun événement à venir pour le moment.</p>
            </c:otherwise>
        </c:choose>
    </div>
</div>
</div>

<%-- Dernières publications --%>
<div class="section">
    <div class="section-header">
        <div>
            <div class="section-title">📄 Dernières publications</div>
            <div class="section-sub">Production scientifique récente du laboratoire</div>
        </div>
        <a href="${pageContext.request.contextPath}/public?page=publications" class="see-all">Voir toutes →</a>
    </div>
    <div class="pub-list">
        <c:forEach var="p" items="${dernieresPubs}" varStatus="st">
            <c:if test="${st.index < 5}">
            <div class="pub-item">
                <div class="pub-year">${p.annee}</div>
                <div class="pub-info">
                    <h4>${p.titre}</h4>
                    <span>${p.typeLabel} — ${p.revue} — ${p.auteurPrincipalNom}</span>
                </div>
            </div>
            </c:if>
        </c:forEach>
        <c:if test="${empty dernieresPubs}">
            <p style="color:#bbb;">Aucune publication enregistrée.</p>
        </c:if>
    </div>
</div>

<%-- Footer --%>
<div class="footer">
    <strong>Laboratoire LIAS</strong> — Faculté des Sciences Ben M'Sik, Université Hassan II de Casablanca<br>
    © 2025-2026 — Master Data Science & Big Data
</div>

</body>
</html>