<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>LIAS — Événements</title>
    <style>
        :root{
            --black:#0A0A0A; --white:#FFFFFF; --cyan:#00AEEF; --cyan-dim:#00AEEF33;
            --gray:#6B7280; --gray-line:#E5E7EB;
            --sans:'Segoe UI', -apple-system, Helvetica, Arial, sans-serif;
            --mono:'SF Mono', 'Consolas', 'IBM Plex Mono', monospace;
        }
        *{ box-sizing:border-box; margin:0; padding:0; }
        body{ font-family:var(--sans); background:var(--white); color:var(--black); }
        a{ color:inherit; text-decoration:none; }

        nav{ display:flex; align-items:center; justify-content:space-between; padding:14px 56px;
             border-bottom:1px solid var(--gray-line); position:sticky; top:0; background:var(--white); z-index:10; }
        .logo img{ height:40px; width:auto; display:block; }
        nav .links{ display:flex; gap:36px; font-size:13.5px; font-weight:600; color:var(--gray); }
        nav .links a:hover, nav .links a.active{ color:var(--black); }
        nav .cta{ background:var(--black); color:var(--white); padding:10px 20px; border-radius:3px; font-size:13px; font-weight:700; }

        .page-hero{ padding:56px 56px 40px; max-width:1200px; margin:0 auto; }
        .eyebrow{ font-family:var(--mono); font-size:11.5px; letter-spacing:3px; color:var(--cyan);
            text-transform:uppercase; margin-bottom:14px; display:flex; align-items:center; gap:8px; }
        .eyebrow::before{ content:''; width:22px; height:1px; background:var(--cyan); }
        .page-hero h1{ font-size:36px; font-weight:800; letter-spacing:-1px; margin-bottom:10px; }
        .page-hero p{ color:var(--gray); font-size:14.5px; max-width:560px; }

        .section{ max-width:1200px; margin:0 auto; padding:0 56px 80px; }
        .events-grid{ display:grid; grid-template-columns:repeat(auto-fill,minmax(300px,1fr)); gap:18px; }
        .event-card{ border:1px solid var(--gray-line); border-radius:4px; padding:22px; position:relative; }
        .event-card::before{ content:''; position:absolute; top:0; left:0; width:3px; height:100%; background:var(--cyan); }
        .event-type{ font-family:var(--mono); font-size:10px; letter-spacing:1.5px; color:var(--cyan); text-transform:uppercase; margin-bottom:10px; }
        .event-card h4{ font-size:16px; font-weight:700; margin-bottom:10px; line-height:1.4; }
        .event-card .desc{ font-size:13px; color:var(--gray); line-height:1.6; margin-bottom:14px; }
        .event-meta{ font-size:12px; color:var(--gray); display:flex; flex-direction:column; gap:6px; font-family:var(--mono); }
        .event-statut{ display:inline-block; margin-top:12px; font-family:var(--mono); font-size:9.5px; letter-spacing:1px;
            padding:4px 10px; border-radius:20px; border:1px solid var(--cyan-dim); color:var(--cyan); }
        .empty{ color:#B5B5B5; font-size:13px; }

        footer{ background:var(--black); color:var(--white); padding:44px 56px; display:flex; justify-content:space-between; align-items:center; flex-wrap:wrap; gap:16px; }
        footer .logo img{ height:28px; filter:brightness(0) invert(1); }
        footer .meta{ font-family:var(--mono); font-size:11px; color:#8A8F98; }

        @media(max-width:900px){ nav{ padding:14px 20px; } nav .links{ display:none; } .page-hero, .section{ padding-left:24px; padding-right:24px; } }
    </style>
</head>
<body>
<nav>
    <a class="logo" href="${pageContext.request.contextPath}/public"><img src="${pageContext.request.contextPath}/assets/img/lias-logo.jpg" alt="LIAS"></a>
    <div class="links">
        <a href="${pageContext.request.contextPath}/public?page=equipes">Équipes</a>
        <a href="${pageContext.request.contextPath}/public?page=publications">Publications</a>
        <a class="active" href="${pageContext.request.contextPath}/public?page=evenements">Événements</a>
        <a href="${pageContext.request.contextPath}/adhesion?action=new">Rejoindre</a>
    </div>
    <a class="cta" href="${pageContext.request.contextPath}/login">Espace membres →</a>
</nav>

<div class="page-hero">
    <div class="eyebrow">Agenda scientifique</div>
    <h1>Événements</h1>
    <p>Conférences, séminaires et workshops organisés par le laboratoire LIAS.</p>
</div>

<div class="section">
    <div class="events-grid">
        <c:forEach var="ev" items="${evenements}">
        <div class="event-card">
            <div class="event-type">${ev.typeLabel}</div>
            <h4>${ev.titre}</h4>
            <c:if test="${not empty ev.description}"><div class="desc">${ev.description}</div></c:if>
            <div class="event-meta">
                <span>📍 ${ev.lieu}</span>
                <span>📅 <fmt:formatDate value="${ev.dateDebut}" pattern="dd MMM yyyy"/>
                    <c:if test="${not empty ev.dateFin}"> → <fmt:formatDate value="${ev.dateFin}" pattern="dd MMM yyyy"/></c:if>
                </span>
                <c:if test="${not empty ev.organisateurNom}"><span>👤 ${ev.organisateurNom}</span></c:if>
            </div>
            <span class="event-statut">${ev.statut}</span>
        </div>
        </c:forEach>
        <c:if test="${empty evenements}">
            <p class="empty">Aucun événement enregistré.</p>
        </c:if>
    </div>
</div>

<footer>
    <a class="logo" href="${pageContext.request.contextPath}/public"><img src="${pageContext.request.contextPath}/assets/img/lias-logo.jpg" alt="LIAS"></a>
    <div class="meta">FACULTÉ DES SCIENCES BEN M'SIK · CASABLANCA · © 2025–2026</div>
</footer>
</body>
</html>
