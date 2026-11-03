<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>LIAS — Rejoindre le laboratoire</title>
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
        nav .links a:hover{ color:var(--black); }
        nav .cta{ background:var(--black); color:var(--white); padding:10px 20px; border-radius:3px; font-size:13px; font-weight:700; }

        .page-hero{ padding:56px 56px 36px; max-width:760px; margin:0 auto; }
        .eyebrow{ font-family:var(--mono); font-size:11.5px; letter-spacing:3px; color:var(--cyan);
            text-transform:uppercase; margin-bottom:14px; display:flex; align-items:center; gap:8px; }
        .eyebrow::before{ content:''; width:22px; height:1px; background:var(--cyan); }
        .page-hero h1{ font-size:34px; font-weight:800; letter-spacing:-1px; margin-bottom:10px; }
        .page-hero p{ color:var(--gray); font-size:14.5px; max-width:560px; }

        .section{ max-width:760px; margin:0 auto; padding:0 56px 90px; }

        .alert{ padding:14px 18px; border-radius:4px; font-size:13.5px; margin-bottom:24px; border:1px solid; }
        .alert-success{ background:#EFFBF6; border-color:#3E9C8955; color:#1C6B58; }
        .alert-error{ background:#FDF1F0; border-color:#E67E2255; color:#9A3B12; }

        .form-card{ border:1px solid var(--gray-line); border-radius:8px; padding:32px; }
        .form-row{ display:grid; grid-template-columns:1fr 1fr; gap:16px; }
        @media(max-width:600px){ .form-row{ grid-template-columns:1fr; } }
        .form-group{ margin-bottom:18px; }
        .form-group label{ display:block; font-size:12px; font-weight:700; color:var(--black); margin-bottom:7px; letter-spacing:0.2px; }
        .form-group input, .form-group select, .form-group textarea{
            width:100%; border:1.5px solid var(--gray-line); border-radius:4px; padding:11px 13px;
            font-size:13.5px; font-family:var(--sans); color:var(--black); background:var(--white); outline:none; transition:.15s;
        }
        .form-group input:focus, .form-group select:focus, .form-group textarea:focus{ border-color:var(--cyan); box-shadow:0 0 0 3px var(--cyan-dim); }
        .form-group textarea{ resize:vertical; font-family:var(--sans); }
        .form-actions{ display:flex; gap:12px; margin-top:8px; }
        .btn-primary{ background:var(--black); color:var(--white); padding:13px 26px; border-radius:4px; font-weight:700; font-size:13.5px; border:none; cursor:pointer; }
        .btn-ghost{ border:1.5px solid var(--gray-line); color:var(--gray); padding:12px 22px; border-radius:4px; font-weight:700; font-size:13.5px; }

        footer{ background:var(--black); color:var(--white); padding:44px 56px; display:flex; justify-content:space-between; align-items:center; flex-wrap:wrap; gap:16px; }
        footer .logo img{ height:28px; filter:brightness(0) invert(1); }
        footer .meta{ font-family:var(--mono); font-size:11px; color:#8A8F98; }

        @media(max-width:900px){ nav{ padding:14px 20px; } nav .links{ display:none; } .page-hero, .section{ padding-left:24px; padding-right:24px; } .form-card{ padding:22px; } }
    </style>
</head>
<body>
<nav>
    <a class="logo" href="${pageContext.request.contextPath}/public"><img src="${pageContext.request.contextPath}/assets/img/lias-logo.jpg" alt="LIAS"></a>
    <div class="links">
        <a href="${pageContext.request.contextPath}/public?page=equipes">Équipes</a>
        <a href="${pageContext.request.contextPath}/public?page=publications">Publications</a>
        <a href="${pageContext.request.contextPath}/public?page=evenements">Événements</a>
    </div>
    <a class="cta" href="${pageContext.request.contextPath}/login">Espace membres →</a>
</nav>

<div class="page-hero">
    <div class="eyebrow">Candidature</div>
    <h1>Rejoindre le laboratoire</h1>
    <p>Soumettez votre candidature pour intégrer le laboratoire LIAS. Le directeur en mandat étudiera votre demande.</p>
</div>

<div class="section">
    <c:if test="${param.success == 'submitted'}">
        <div class="alert alert-success">✔ Votre demande a été soumise avec succès. Le directeur vous contactera par email.</div>
    </c:if>
    <c:if test="${not empty erreur}">
        <div class="alert alert-error">⚠ ${erreur}</div>
    </c:if>

    <div class="form-card">
        <form method="post" action="${pageContext.request.contextPath}/adhesion">

            <div class="form-row">
                <div class="form-group">
                    <label>Nom *</label>
                    <input type="text" name="nom" value="${demande.nom}" required placeholder="Votre nom">
                </div>
                <div class="form-group">
                    <label>Prénom *</label>
                    <input type="text" name="prenom" value="${demande.prenom}" required placeholder="Votre prénom">
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label>Email *</label>
                    <input type="email" name="email" value="${demande.email}" required placeholder="votre@email.com">
                </div>
                <div class="form-group">
                    <label>Téléphone</label>
                    <input type="tel" name="telephone" value="${demande.telephone}" placeholder="+212 6XX XXX XXX">
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label>Établissement</label>
                    <input type="text" name="etablissement" value="${demande.etablissement}" placeholder="Université, école...">
                </div>
                <div class="form-group">
                    <label>Type de membership souhaité</label>
                    <select name="statutDemande">
                        <option value="DOCTORANT">Doctorant</option>
                        <option value="ASSOCIE">Associé</option>
                        <option value="PERMANENT">Permanent</option>
                    </select>
                </div>
            </div>

            <div class="form-group">
                <label>Lettre de motivation *</label>
                <textarea name="motivation" rows="6" required
                    placeholder="Décrivez vos motivations, vos thématiques de recherche, vos travaux antérieurs...">${demande.motivation}</textarea>
            </div>

            <div class="form-group">
                <label>URL de votre CV (optionnel)</label>
                <input type="url" name="cvUrl" value="${demande.cvUrl}" placeholder="https://...">
            </div>

            <div class="form-actions">
                <button type="submit" class="btn-primary">📤 Soumettre ma candidature</button>
                <a href="${pageContext.request.contextPath}/public" class="btn-ghost">Annuler</a>
            </div>
        </form>
    </div>
</div>

<footer>
    <a class="logo" href="${pageContext.request.contextPath}/public"><img src="${pageContext.request.contextPath}/assets/img/lias-logo.jpg" alt="LIAS"></a>
    <div class="meta">FACULTÉ DES SCIENCES BEN M'SIK · CASABLANCA · © 2025–2026</div>
</footer>
</body>
</html>