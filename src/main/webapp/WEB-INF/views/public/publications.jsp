<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>LIAS — Publications</title>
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

        .page-hero{ padding:56px 56px 40px; max-width:1200px; margin:0 auto; display:flex; justify-content:space-between; align-items:flex-end; flex-wrap:wrap; gap:20px; }
        .eyebrow{ font-family:var(--mono); font-size:11.5px; letter-spacing:3px; color:var(--cyan);
            text-transform:uppercase; margin-bottom:14px; display:flex; align-items:center; gap:8px; }
        .eyebrow::before{ content:''; width:22px; height:1px; background:var(--cyan); }
        .page-hero h1{ font-size:36px; font-weight:800; letter-spacing:-1px; margin-bottom:10px; }
        .page-hero p{ color:var(--gray); font-size:14.5px; max-width:560px; }
        .total-badge{ font-family:var(--mono); font-size:12px; border:1px solid var(--gray-line); padding:10px 16px; border-radius:3px; color:var(--gray); }
        .total-badge b{ color:var(--black); font-size:16px; }

        .section{ max-width:1200px; margin:0 auto; padding:0 56px 80px; }
        .biblio{ border:1px solid var(--gray-line); border-radius:6px; }
        .biblio-item{ display:grid; grid-template-columns:70px 1fr auto; gap:18px; align-items:baseline; padding:20px 24px; border-bottom:1px solid var(--gray-line); }
        .biblio-item:last-child{ border-bottom:none; }
        .biblio-item .num{ font-family:var(--mono); font-size:13px; color:var(--cyan); font-weight:700; }
        .biblio-item .ref{ font-size:15px; font-weight:600; }
        .biblio-item .ref .meta{ display:block; font-size:12.5px; color:var(--gray); font-weight:400; margin-top:5px; }
        .biblio-item .tag{ font-family:var(--mono); font-size:9.5px; letter-spacing:1px; color:var(--cyan);
            border:1px solid var(--cyan-dim); padding:4px 10px; border-radius:20px; white-space:nowrap; height:fit-content; }
        .empty{ color:#B5B5B5; font-size:13px; padding:24px; }

        footer{ background:var(--black); color:var(--white); padding:44px 56px; display:flex; justify-content:space-between; align-items:center; flex-wrap:wrap; gap:16px; }
        footer .logo img{ height:28px; filter:brightness(0) invert(1); }
        footer .meta{ font-family:var(--mono); font-size:11px; color:#8A8F98; }

        @media(max-width:900px){ nav{ padding:14px 20px; } nav .links{ display:none; } .page-hero, .section{ padding-left:24px; padding-right:24px; } .biblio-item{ grid-template-columns:50px 1fr; } .biblio-item .tag{ grid-column:2; } }
    </style>
</head>
<body>
<nav>
    <a class="logo" href="${pageContext.request.contextPath}/public"><img src="${pageContext.request.contextPath}/assets/img/lias-logo.jpg" alt="LIAS"></a>
    <div class="links">
        <a href="${pageContext.request.contextPath}/public?page=equipes">Équipes</a>
        <a class="active" href="${pageContext.request.contextPath}/public?page=publications">Publications</a>
        <a href="${pageContext.request.contextPath}/public?page=evenements">Événements</a>
        <a href="${pageContext.request.contextPath}/adhesion?action=new">Rejoindre</a>
    </div>
    <a class="cta" href="${pageContext.request.contextPath}/login">Espace membres →</a>
</nav>

<div class="page-hero">
    <div>
        <div class="eyebrow">Production scientifique</div>
        <h1>Publications</h1>
        <p>L'ensemble des articles, conférences et rapports produits par le laboratoire.</p>
    </div>
    <div class="total-badge"><b>${totalPublications}</b> publications au total</div>
</div>

<div class="section">
    <div class="biblio">
        <c:forEach var="p" items="${publications}">
            <div class="biblio-item">
                <div class="num">${p.annee}</div>
                <div class="ref">${p.titre}
                    <span class="meta">
                        ${p.auteurPrincipalNom}
                        <c:if test="${not empty p.revue}"> — ${p.revue}</c:if>
                        <c:if test="${not empty p.doi}"> — DOI: ${p.doi}</c:if>
                        <c:if test="${not empty p.resume}"><br>${p.resume}</c:if>
                    </span>
                </div>
                <span class="tag">${p.typeLabel}</span>
            </div>
        </c:forEach>
        <c:if test="${empty publications}">
            <p class="empty">Aucune publication enregistrée.</p>
        </c:if>
    </div>
</div>

<footer>
    <a class="logo" href="${pageContext.request.contextPath}/public"><img src="${pageContext.request.contextPath}/assets/img/lias-logo.jpg" alt="LIAS"></a>
    <div class="meta">FACULTÉ DES SCIENCES BEN M'SIK · CASABLANCA · © 2025–2026</div>
</footer>
</body>
</html>