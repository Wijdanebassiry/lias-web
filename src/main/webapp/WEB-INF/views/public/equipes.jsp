<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>LIAS — Équipes de recherche</title>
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
        .section { max-width:1100px; margin:40px auto; padding:0 40px; }
        .membres-grid { display:grid; grid-template-columns:repeat(auto-fill,minmax(260px,1fr)); gap:20px; }
        .membre-card { background:white; border-radius:12px; padding:24px; box-shadow:0 2px 12px rgba(0,0,0,0.06); text-align:center; }
        .membre-avatar { width:64px; height:64px; border-radius:50%; background:#1a3a5c; color:white; font-size:22px; font-weight:700; display:flex; align-items:center; justify-content:center; margin:0 auto 14px; }
        .membre-card h4 { font-size:15px; color:#1a3a5c; font-weight:700; }
        .membre-card .statut { display:inline-block; padding:3px 10px; border-radius:20px; font-size:11px; font-weight:600; margin:6px 0; }
        .PERMANENT  { background:#e8f5e9; color:#27ae60; }
        .DOCTORANT  { background:#e3f2fd; color:#1565c0; }
        .ASSOCIE    { background:#fff3e0; color:#e65100; }
        .membre-card .etabl { font-size:12px; color:#999; }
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
    <h1>👥 Équipes & Membres</h1>
    <p>Les chercheurs et doctorants du laboratoire LIAS</p>
</div>

<div class="section">
    <div class="membres-grid">
        <c:forEach var="m" items="${membres}">
        <div class="membre-card">
            <div class="membre-avatar">${m.prenom.substring(0,1)}${m.nom.substring(0,1)}</div>
            <h4>${m.nomComplet}</h4>
            <span class="statut ${m.statut}">${m.statut}</span>
            <div class="etabl">${m.etablissement}</div>
        </div>
        </c:forEach>
        <c:if test="${empty membres}">
            <p style="color:#bbb;">Aucun membre enregistré.</p>
        </c:if>
    </div>
</div>

<div class="footer">
    <strong>Laboratoire LIAS</strong> — Faculté des Sciences Ben M'Sik — © 2025-2026
</div>
</body>
</html>