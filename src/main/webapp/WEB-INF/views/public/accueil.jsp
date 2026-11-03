<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>LIAS — Laboratoire d'Intelligence Artificielle et Systèmes</title>
    <style>
        :root{
            --black:#0A0A0A;
            --white:#FFFFFF;
            --cyan:#00AEEF;
            --cyan-dim:#00AEEF33;
            --gray:#6B7280;
            --gray-line:#E5E7EB;
            --sans:'Segoe UI', -apple-system, Helvetica, Arial, sans-serif;
            --mono:'SF Mono', 'Consolas', 'IBM Plex Mono', monospace;
        }
        *{ box-sizing:border-box; margin:0; padding:0; }
        body{ font-family:var(--sans); background:var(--white); color:var(--black); }
        a{ color:inherit; text-decoration:none; }

        nav{
            display:flex; align-items:center; justify-content:space-between;
            padding:14px 56px; border-bottom:1px solid var(--gray-line);
            position:sticky; top:0; background:var(--white); z-index:10;
        }
        .logo{ display:flex; align-items:center; gap:12px; }
        .logo img{ height:40px; width:auto; display:block; }
        nav .links{ display:flex; gap:36px; font-size:13.5px; font-weight:600; color:var(--gray); }
        nav .links a:hover{ color:var(--black); }
        nav .cta{
            background:var(--black); color:var(--white); padding:10px 20px; border-radius:3px;
            font-size:13px; font-weight:700;
        }

        .hero{
            padding:90px 56px 80px; max-width:1200px; margin:0 auto;
            display:grid; grid-template-columns:1.1fr 0.9fr; gap:60px; align-items:center;
        }
        .eyebrow{
            font-family:var(--mono); font-size:11.5px; letter-spacing:3px; color:var(--cyan);
            text-transform:uppercase; margin-bottom:18px; display:flex; align-items:center; gap:8px;
        }
        .eyebrow::before{ content:''; width:22px; height:1px; background:var(--cyan); }
        h1{ font-size:48px; font-weight:800; line-height:1.08; letter-spacing:-1.5px; margin-bottom:22px; }
        h1 em{ font-style:normal; color:var(--cyan); }
        .hero p{ font-size:16px; color:var(--gray); line-height:1.7; max-width:480px; margin-bottom:30px; }
        .hero-actions{ display:flex; gap:14px; flex-wrap:wrap; }
        .btn-primary{ background:var(--black); color:var(--white); padding:14px 26px; border-radius:3px; font-weight:700; font-size:14px; }
        .btn-ghost{ border:1.5px solid var(--black); color:var(--black); padding:13px 24px; border-radius:3px; font-weight:700; font-size:14px; }

        .hero-visual{
            position:relative; border:1px solid var(--gray-line); border-radius:6px;
            background:
                linear-gradient(var(--gray-line) 1px, transparent 1px) 0 0/100% 42px,
                linear-gradient(90deg, var(--gray-line) 1px, transparent 1px) 0 0/42px 100%,
                #fff;
            display:flex; align-items:center; justify-content:center; padding:40px; min-height:380px;
        }
        .hero-visual img{ max-width:100%; height:auto; }

        .stats{ border-top:1px solid var(--gray-line); border-bottom:1px solid var(--gray-line); display:grid; grid-template-columns:repeat(4,1fr); }
        .stat{ padding:34px 40px; border-right:1px solid var(--gray-line); }
        .stat:last-child{ border-right:none; }
        .stat .n{ font-family:var(--mono); font-size:34px; font-weight:700; color:var(--black); }
        .stat .l{ font-size:12.5px; color:var(--gray); margin-top:6px; text-transform:uppercase; letter-spacing:0.5px; }

        .section{ max-width:1200px; margin:0 auto; padding:80px 56px; }
        .section-head{ display:flex; justify-content:space-between; align-items:flex-end; margin-bottom:40px; }
        .section-head h2{ font-size:28px; font-weight:800; letter-spacing:-0.8px; }
        .section-head p{ color:var(--gray); font-size:13.5px; }
        .see-all{ font-family:var(--mono); font-size:11px; color:var(--cyan); font-weight:700; letter-spacing:0.5px; }

        .grid-3{ display:grid; grid-template-columns:repeat(4,1fr); gap:1px; background:var(--gray-line); border:1px solid var(--gray-line); }
        .axe{ background:var(--white); padding:28px; }
        .axe .idx{ font-family:var(--mono); font-size:12px; color:var(--cyan); margin-bottom:14px; }
        .axe h3{ font-size:16px; font-weight:800; margin-bottom:10px; }
        .axe p{ font-size:13px; color:var(--gray); line-height:1.6; }

        .events-strip{ background:#FAFAFA; border-top:1px solid var(--gray-line); border-bottom:1px solid var(--gray-line); }
        .events-grid{ display:grid; grid-template-columns:repeat(auto-fill,minmax(280px,1fr)); gap:18px; }
        .event-card{ background:var(--white); border:1px solid var(--gray-line); border-radius:4px; padding:20px; position:relative; }
        .event-card::before{ content:''; position:absolute; top:0; left:0; width:3px; height:100%; background:var(--cyan); }
        .event-type{ font-family:var(--mono); font-size:10px; letter-spacing:1.5px; color:var(--cyan); text-transform:uppercase; margin-bottom:10px; }
        .event-card h4{ font-size:15px; font-weight:700; margin-bottom:10px; line-height:1.4; }
        .event-meta{ font-size:12px; color:var(--gray); display:flex; gap:14px; flex-wrap:wrap; font-family:var(--mono); }

        .biblio{ border:1px solid var(--gray-line); border-radius:4px; }
        .biblio-item{ display:grid; grid-template-columns:60px 1fr; gap:16px; align-items:baseline; padding:18px 22px; border-bottom:1px solid var(--gray-line); }
        .biblio-item:last-child{ border-bottom:none; }
        .biblio-item .num{ font-family:var(--mono); font-size:12px; color:var(--cyan); font-weight:700; }
        .biblio-item .ref{ font-size:14.5px; font-weight:600; }
        .biblio-item .ref .meta{ display:block; font-size:12px; color:var(--gray); font-weight:400; margin-top:4px; }
        .empty{ color:#B5B5B5; font-size:13px; padding:20px 0; }

        footer{ background:var(--black); color:var(--white); padding:44px 56px; display:flex; justify-content:space-between; align-items:center; flex-wrap:wrap; gap:16px; }
        footer .logo img{ height:28px; filter:brightness(0) invert(1); }
        footer .meta{ font-family:var(--mono); font-size:11px; color:#8A8F98; }

        @media(max-width:900px){
            nav{ padding:14px 20px; } .hero{ grid-template-columns:1fr; padding:56px 24px; }
            .stats, .grid-3{ grid-template-columns:repeat(2,1fr); }
            .section{ padding:56px 24px; }
            h1{ font-size:34px; }
            nav .links{ display:none; }
        }
    </style>
</head>
<body>

<nav>
    <a class="logo" href="${pageContext.request.contextPath}/public">
        <img src="${pageContext.request.contextPath}/assets/img/lias-logo.jpg"  alt="LIAS — Laboratoire d'Intelligence Artificielle et Systèmes">
    </a>
    <div class="links">
        <a href="${pageContext.request.contextPath}/public?page=equipes">Équipes</a>
        <a href="${pageContext.request.contextPath}/public?page=publications">Publications</a>
        <a href="${pageContext.request.contextPath}/public?page=evenements">Événements</a>
        <a href="${pageContext.request.contextPath}/adhesion?action=new">Rejoindre</a>
    </div>
    <a class="cta" href="${pageContext.request.contextPath}/login">Espace membres →</a>
</nav>

<section class="hero">
    <div>
        <div class="eyebrow">FSBM — Université Hassan II, Casablanca</div>
        <h1>Intelligence Artificielle<br>&amp; <em>Systèmes.</em></h1>
        <p>Le laboratoire LIAS conçoit et publie des recherches en IA, big data et systèmes distribués — au service de la science ouverte et de la formation doctorale.</p>
        <div class="hero-actions">
            <a class="btn-primary" href="${pageContext.request.contextPath}/public?page=publications">Voir les publications</a>
            <a class="btn-ghost" href="${pageContext.request.contextPath}/adhesion?action=new">Rejoindre le laboratoire</a>
        </div>
    </div>
    <div class="hero-visual">
        <img src="${pageContext.request.contextPath}/assets/img/lias-logo.jpg" alt="Logo LIAS">
    </div>
</section>

<div class="stats">
    <div class="stat"><div class="n">${totalMembres}</div><div class="l">Membres actifs</div></div>
    <div class="stat"><div class="n">${totalPublications}</div><div class="l">Publications</div></div>
    <div class="stat"><div class="n">${totalEvenements}</div><div class="l">Événements organisés</div></div>
    <div class="stat"><div class="n">${totalEquipes}</div><div class="l">Équipes de recherche</div></div>
</div>

<section class="section">
    <div class="section-head">
        <div>
            <h2>Axes de recherche</h2>
            <p>Nos domaines d'expertise scientifique</p>
        </div>
    </div>
    <div class="grid-3">
        <div class="axe">
            <div class="idx">01 / IA</div>
            <h3>Intelligence Artificielle &amp; ML</h3>
            <p>Deep learning, NLP, vision par ordinateur, apprentissage fédéré.</p>
        </div>
        <div class="axe">
            <div class="idx">02 / DATA</div>
            <h3>Big Data &amp; Cloud</h3>
            <p>Traitement massif, architectures distribuées, streaming temps réel.</p>
        </div>
        <div class="axe">
            <div class="idx">03 / SÉCU</div>
            <h3>Sécurité &amp; Réseaux</h3>
            <p>Cybersécurité, détection d'intrusions, protocoles sécurisés.</p>
        </div>
        <div class="axe">
            <div class="idx">04 / WEB</div>
            <h3>Web Sémantique &amp; KG</h3>
            <p>Graphes de connaissances, ontologies, SPARQL, données liées.</p>
        </div>
    </div>
</section>

<div class="events-strip">
    <section class="section">
        <div class="section-head">
            <div>
                <h2>Prochains événements</h2>
                <p>Conférences, séminaires et workshops à venir</p>
            </div>
            <a href="${pageContext.request.contextPath}/public?page=evenements" class="see-all">VOIR TOUS →</a>
        </div>
        <div class="events-grid">
            <c:choose>
                <c:when test="${not empty evenementsAVenir}">
                    <c:forEach var="ev" items="${evenementsAVenir}">
                    <div class="event-card">
                        <div class="event-type">${ev.typeLabel}</div>
                        <h4>${ev.titre}</h4>
                        <div class="event-meta">
                            <span>📍 ${ev.lieu}</span>
                            <span><fmt:formatDate value="${ev.dateDebut}" pattern="dd MMM yyyy"/></span>
                        </div>
                    </div>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <p class="empty">Aucun événement à venir pour le moment.</p>
                </c:otherwise>
            </c:choose>
        </div>
    </section>
</div>

<section class="section">
    <div class="section-head">
        <div>
            <h2>Dernières publications</h2>
            <p>Production scientifique récente du laboratoire</p>
        </div>
        <a href="${pageContext.request.contextPath}/public?page=publications" class="see-all">VOIR TOUTES →</a>
    </div>
    <div class="biblio">
        <c:forEach var="p" items="${dernieresPubs}" varStatus="st">
            <c:if test="${st.index < 5}">
            <div class="biblio-item">
                <div class="num">${p.annee}</div>
                <div class="ref">${p.titre}
                    <span class="meta">${p.typeLabel} — ${p.revue} — ${p.auteurPrincipalNom}</span>
                </div>
            </div>
            </c:if>
        </c:forEach>
        <c:if test="${empty dernieresPubs}">
            <p class="empty" style="padding:20px 22px;">Aucune publication enregistrée.</p>
        </c:if>
    </div>
</section>

<footer>
    <a class="logo" href="${pageContext.request.contextPath}/public">
        <img src="${pageContext.request.contextPath}/assets/img/lias-logo.jpg" alt="LIAS">
    </a>
    <div class="meta">FACULTÉ DES SCIENCES BEN M'SIK · CASABLANCA · © 2025–2026</div>
</footer>

</body>
</html>