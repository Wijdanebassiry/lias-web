<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>LIAS — Événements</title>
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
        .section-title { font-size:20px; font-weight:700; color:#1a3a5c; margin-bottom:20px; padding-bottom:10px; border-bottom:2px solid #e0e0e0; }
        .ev-grid { display:grid; grid-template-columns:repeat(auto-fill,minmax(300px,1fr)); gap:20px; margin-bottom:40px; }
        .ev-card { background:white; border-radius:12px; padding:22px; box-shadow:0 2px 12px rgba(0,0,0,0.06); }
        .ev-card.avenir { border-left:4px solid #27ae60; }
        .ev-card.passe  { border-left:4px solid #bbb; opacity:0.85; }
        .ev-type { font-size:11px; font-weight:700; text-transform:uppercase; letter-spacing:1px; color:#e67e22; margin-bottom:8px; }
        .ev-card h4 { font-size:15px; color:#1a3a5c; margin-bottom:10px; line-height:1.4; }
        .ev-meta { font-size:12px; color:#999; display:flex; flex-direction:column; gap:4px; }
        .ev-statut { display:inline-block; padding:3px 10px; border-radius:20px; font-size:11px; font-weight:600; margin-top:10px; }
        .ev-statut.PLANIFIE { background:#e8f5e9; color:#27ae60; }
        .ev-statut.TERMINE  { background:#f5f5f5; color:#888; }
        .ev-statut.EN_COURS { background:#e3f2fd; color:#1565c0; }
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
    <h1>📅 Événements scientifiques</h1>
    <p>Conférences, séminaires et workshops du laboratoire LIAS</p>
</div>

<div class="section">
    <c:if test="${not empty aVenir}">
    <div class="section-title">🟢 Événements à venir</div>
    <div class="ev-grid">
        <c:forEach var="ev" items="${aVenir}">
        <div class="ev-card avenir">
            <div class="ev-type">${ev.typeLabel}</div>
            <h4>${ev.titre}</h4>
            <div class="ev-meta">
                <span>📍 ${ev.lieu}</span>
                <span>📅 <fmt:formatDate value="${ev.dateDebut}" pattern="dd/MM/yyyy"/>
                    <c:if test="${not empty ev.dateFin}"> → <fmt:formatDate value="${ev.dateFin}" pattern="dd/MM/yyyy"/></c:if>
                </span>
                <c:if test="${not empty ev.description}"><span>${ev.description}</span></c:if>
            </div>
            <span class="ev-statut PLANIFIE">Planifié</span>
        </div>
        </c:forEach>
    </div>
    </c:if>

    <div class="section-title">📚 Tous les événements</div>
    <div class="ev-grid">
        <c:forEach var="ev" items="${evenements}">
        <div class="ev-card ${ev.statut == 'TERMINE' ? 'passe' : 'avenir'}">
            <div class="ev-type">${ev.typeLabel}</div>
            <h4>${ev.titre}</h4>
            <div class="ev-meta">
                <span>📍 ${ev.lieu}</span>
                <span>📅 <fmt:formatDate value="${ev.dateDebut}" pattern="dd/MM/yyyy"/></span>
                <c:if test="${not empty ev.organisateurNom}"><span>👤 ${ev.organisateurNom}</span></c:if>
            </div>
            <span class="ev-statut ${ev.statut}">${ev.statut}</span>
        </div>
        </c:forEach>
    </div>
</div>

<div class="footer">
    <strong>Laboratoire LIAS</strong> — Faculté des Sciences Ben M'Sik — © 2025-2026
</div>
</body>
</html>