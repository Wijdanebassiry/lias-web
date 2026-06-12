<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>LIAS — Publications</title>
    <style>
        * { margin:0; padding:0; box-sizing:border-box; }
        body { font-family:'Segoe UI',sans-serif; background:#f8f9fa; color:#333; }
        .pub-nav { background:#1a3a5c; padding:0 40px; display:flex; align-items:center; justify-content:space-between; height:60px; position:sticky; top:0; z-index:100; }
        .pub-nav .brand { color:white; font-size:18px; font-weight:700; text-decoration:none; }
        .pub-nav .nav-links { display:flex; gap:24px; }
        .pub-nav .nav-links a { color:rgba(255,255,255,0.85); text-decoration:none; font-size:14px; }
        .pub-nav .btn-login { background:#e67e22; color:white; padding:8px 18px; border-radius:6px; text-decoration:none; font-size:13px; font-weight:600; }
        .page-hero { background:linear-gradient(135deg,#1a3a5c,#2c5364); color:white; padding:48px 40px; }
        .page-hero h1 { font-size:32px; font-weight:800; }
        .page-hero p { opacity:0.8; margin-top:8px; }
        .section { max-width:1000px; margin:40px auto; padding:0 40px; }
        .pub-card { background:white; border-radius:10px; padding:20px 24px; box-shadow:0 2px 8px rgba(0,0,0,0.05); margin-bottom:14px; display:flex; gap:20px; align-items:flex-start; }
        .pub-year { background:#1a3a5c; color:white; border-radius:8px; padding:8px 14px; font-size:14px; font-weight:700; min-width:56px; text-align:center; flex-shrink:0; }
        .pub-body { flex:1; }
        .pub-body h4 { font-size:15px; color:#1a3a5c; margin-bottom:6px; line-height:1.4; }
        .pub-body .meta { font-size:12px; color:#999; display:flex; gap:16px; flex-wrap:wrap; }
        .pub-badge { display:inline-block; padding:2px 8px; border-radius:12px; font-size:11px; font-weight:600; background:#e3f2fd; color:#1565c0; margin-right:8px; }
        .pub-doi { font-size:12px; color:#1a3a5c; text-decoration:none; }
        .footer { background:#1a3a5c; color:rgba(255,255,255,0.7); padding:32px 40px; text-align:center; font-size:13px; margin-top:40px; }
    </style>
</head>
<body>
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

<div class="page-hero">
    <h1>📄 Publications scientifiques</h1>
    <p>${totalPublications} publication(s) — Production scientifique du laboratoire LIAS</p>
</div>

<div class="section">
    <c:forEach var="p" items="${publications}">
    <div class="pub-card">
        <div class="pub-year">${p.annee}</div>
        <div class="pub-body">
            <h4>${p.titre}</h4>
            <div class="meta">
                <span><span class="pub-badge">${p.typeLabel}</span></span>
                <c:if test="${not empty p.revue}"><span>📰 ${p.revue}</span></c:if>
                <c:if test="${not empty p.auteurPrincipalNom}"><span>👤 ${p.auteurPrincipalNom}</span></c:if>
                <c:if test="${not empty p.doi}">
                    <a href="https://doi.org/${p.doi}" target="_blank" class="pub-doi">🔗 DOI</a>
                </c:if>
            </div>
            <c:if test="${not empty p.resume}">
                <p style="font-size:13px;color:#666;margin-top:8px;line-height:1.6;">${p.resume}</p>
            </c:if>
        </div>
    </div>
    </c:forEach>
    <c:if test="${empty publications}">
        <p style="text-align:center;color:#bbb;padding:40px;">Aucune publication.</p>
    </c:if>
</div>

<div class="footer">
    <strong>Laboratoire LIAS</strong> — Faculté des Sciences Ben M'Sik — © 2025-2026
</div>
</body>
</html>