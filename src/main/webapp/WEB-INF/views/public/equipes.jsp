<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>LIAS — Équipes de recherche</title>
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
        .equipe-card{ border:1px solid var(--gray-line); border-radius:6px; padding:28px; margin-bottom:22px; }
        .equipe-card h3{ font-size:20px; font-weight:800; margin-bottom:6px; }
        .equipe-card .desc{ color:var(--gray); font-size:13.5px; margin-bottom:20px; max-width:640px; }
        .membres-grid{ display:grid; grid-template-columns:repeat(auto-fill,minmax(210px,1fr)); gap:14px; }
        .membre-card{ background:#FAFAFA; border:1px solid var(--gray-line); border-radius:4px; padding:16px; text-align:center; }
        .membre-avatar{ width:46px; height:46px; border-radius:50%; background:var(--black); color:var(--white);
            font-size:14px; font-weight:700; display:flex; align-items:center; justify-content:center; margin:0 auto 10px; font-family:var(--mono); }
        .membre-card h4{ font-size:13px; font-weight:700; }
        .statut{ display:inline-block; padding:3px 10px; border-radius:20px; font-size:10px; font-weight:700; margin:6px 0;
            font-family:var(--mono); letter-spacing:0.5px; border:1px solid; }
        .PERMANENT{ color:#0F9D58; border-color:#0F9D5850; }
        .DOCTORANT{ color:var(--cyan); border-color:var(--cyan-dim); }
        .ASSOCIE{ color:#E67E22; border-color:#E67E2250; }
        .membre-card .etabl{ font-size:11px; color:var(--gray); }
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
        <a class="active" href="${pageContext.request.contextPath}/public?page=equipes">Équipes</a>
        <a href="${pageContext.request.contextPath}/public?page=publications">Publications</a>
        <a href="${pageContext.request.contextPath}/public?page=evenements">Événements</a>
        <a href="${pageContext.request.contextPath}/adhesion?action=new">Rejoindre</a>
    </div>
    <a class="cta" href="${pageContext.request.contextPath}/login">Espace membres →</a>
</nav>

<div class="page-hero">
    <div class="eyebrow">Organisation scientifique</div>
    <h1>Équipes de recherche</h1>
    <p>Les équipes et chercheurs du laboratoire LIAS, structurés par axe de spécialité.</p>
</div>

<div class="section">
    <c:forEach var="equipe" items="${equipes}">
    <div class="equipe-card">
        <h3>${equipe.nom}</h3>
        <div class="desc">${equipe.description}</div>
        <div class="membres-grid">
            <c:forEach var="m" items="${equipe.membres}">
            <div class="membre-card">
                <div class="membre-avatar">${m.prenom.substring(0,1)}${m.nom.substring(0,1)}</div>
                <h4>${m.nomComplet}</h4>
                <span class="statut ${m.statut}">${m.statut}</span>
                <div class="etabl">${m.etablissement}</div>
            </div>
            </c:forEach>
            <c:if test="${empty equipe.membres}">
                <p class="empty" style="grid-column:1/-1;">Aucun membre affecté pour le moment.</p>
            </c:if>
        </div>
    </div>
    </c:forEach>
    <c:if test="${empty equipes}">
        <p class="empty">Aucune équipe enregistrée.</p>
    </c:if>
</div>

<footer>
    <a class="logo" href="${pageContext.request.contextPath}/public"><img src="${pageContext.request.contextPath}/assets/img/lias-logo.jpg" alt="LIAS"></a>
    <div class="meta">FACULTÉ DES SCIENCES BEN M'SIK · CASABLANCA · © 2025–2026</div>
</footer>
</body>
</html>