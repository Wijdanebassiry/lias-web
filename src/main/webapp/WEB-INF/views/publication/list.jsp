<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>LIAS — Publications</title>
    <%@ include file="/WEB-INF/views/includes/head_common.jsp" %>
    <style>
        .filter-bar { display:flex; gap:12px; align-items:center; margin-bottom:20px; flex-wrap:wrap; }
        .filter-bar select, .filter-bar input { padding:8px 12px; border:2px solid #e0e0e0; border-radius:8px; font-size:13px; outline:none; }
        .filter-bar select:focus, .filter-bar input:focus { border-color:#1a3a5c; }
        .pub-type-badge { display:inline-block; padding:3px 10px; border-radius:20px; font-size:11px; font-weight:600; }
        .pub-ARTICLE_JOURNAL  { background:#e3f2fd; color:#1565c0; }
        .pub-CONFERENCE       { background:#e8f5e9; color:#2e7d32; }
        .pub-CHAPITRE_LIVRE   { background:#fff3e0; color:#e65100; }
        .pub-THESE            { background:#f3e5f5; color:#6a1b9a; }
        .pub-RAPPORT_TECHNIQUE{ background:#fce4ec; color:#880e4f; }
        .pub-BREVET           { background:#e0f7fa; color:#006064; }
        .doi-link { color:#1a3a5c; font-size:12px; }
        .stats-mini { display:flex; gap:12px; margin-bottom:20px; flex-wrap:wrap; }
        .stats-mini .chip { background:white; border-radius:8px; padding:10px 16px; font-size:13px; box-shadow:0 2px 8px rgba(0,0,0,0.06); }
        .stats-mini .chip strong { color:#1a3a5c; font-size:18px; display:block; }
    </style>
</head>
<body>
<%@ include file="/WEB-INF/views/includes/navbar.jsp" %>
<div class="main-content">
    <div class="page-header">
        <h2>📄 Publications scientifiques</h2>
        <p>Patrimoine scientifique du laboratoire LIAS — <strong>${totalPublications}</strong> publication(s)</p>
    </div>

    <c:if test="${param.success == 'ok'}">
        <div class="alert alert-success">✔ Publication enregistrée avec succès.</div>
    </c:if>
    <c:if test="${param.success == 'deleted'}">
        <div class="alert alert-success">✔ Publication archivée (historique conservé).</div>
    </c:if>

    <%-- Mini stats par année --%>
    <c:if test="${not empty statsParAnnee}">
    <div class="stats-mini">
        <c:forEach var="stat" items="${statsParAnnee}">
        <div class="chip">
            <strong>${stat[0]}</strong>
            ${stat[1]} pub.
        </div>
        </c:forEach>
    </div>
    </c:if>

    <%-- Barre de filtres --%>
    <div class="filter-bar">
        <form method="get" action="${pageContext.request.contextPath}/publications" style="display:flex;gap:10px;align-items:center;flex-wrap:wrap;">
            <select name="annee">
                <option value="">Toutes les années</option>
                <c:forEach begin="2018" end="2026" var="y">
                    <option value="${y}" ${filtreAnnee == y ? 'selected' : ''}>${y}</option>
                </c:forEach>
            </select>
            <select name="type">
                <option value="">Tous les types</option>
                <option value="ARTICLE_JOURNAL"     ${filtreType == 'ARTICLE_JOURNAL'     ? 'selected' : ''}>Article de journal</option>
                <option value="CONFERENCE"          ${filtreType == 'CONFERENCE'          ? 'selected' : ''}>Conférence</option>
                <option value="CHAPITRE_LIVRE"      ${filtreType == 'CHAPITRE_LIVRE'      ? 'selected' : ''}>Chapitre de livre</option>
                <option value="THESE"               ${filtreType == 'THESE'               ? 'selected' : ''}>Thèse</option>
                <option value="RAPPORT_TECHNIQUE"   ${filtreType == 'RAPPORT_TECHNIQUE'   ? 'selected' : ''}>Rapport technique</option>
                <option value="BREVET"              ${filtreType == 'BREVET'              ? 'selected' : ''}>Brevet</option>
            </select>
            <button type="submit" class="btn btn-primary">Filtrer</button>
            <a href="${pageContext.request.contextPath}/publications" class="btn" style="background:#eee;color:#555;">Réinitialiser</a>
        </form>
        <a href="${pageContext.request.contextPath}/publications?action=new" class="btn btn-success" style="margin-left:auto;">+ Nouvelle publication</a>
    </div>

    <div class="card">
        <div class="card-header">
            <h3>📚 Liste des publications (${publications.size()})</h3>
        </div>
        <table>
            <thead>
                <tr>
                    <th>#</th>
                    <th>Titre</th>
                    <th>Type</th>
                    <th>Année</th>
                    <th>Auteur principal</th>
                    <th>Revue / Conférence</th>
                    <th>DOI</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="p" items="${publications}" varStatus="st">
                <tr>
                    <td style="color:#999">${st.count}</td>
                    <td>
                        <strong>${p.titre}</strong>
                        <c:if test="${not empty p.resume}">
                            <br><span style="color:#999;font-size:11px;">${p.resume}</span>
                        </c:if>
                    </td>
                    <td><span class="pub-type-badge pub-${p.type}">${p.typeLabel}</span></td>
                    <td><strong>${p.annee}</strong></td>
                    <td>${p.auteurPrincipalNom}</td>
                    <td style="color:#666">${p.revue}</td>
                    <td>
                        <c:if test="${not empty p.doi}">
                            <a href="https://doi.org/${p.doi}" target="_blank" class="doi-link">🔗 ${p.doi}</a>
                        </c:if>
                    </td>
                    <td>
                            <c:if test="${sessionScope.membreConnecte.id == p.auteurPrincipalId or
                                  sessionScope.membreConnecte.roleActuel == 'DIRECTEUR' or
                                  sessionScope.membreConnecte.roleActuel == 'VICE_DIRECTEUR' or
                                  sessionScope.membreConnecte.roleActuel == 'CHEF_EQUIPE'}">
                             <a href="${pageContext.request.contextPath}/publications?action=edit&id=${p.id}" class="btn btn-warning btn-sm">Modifier</a>
                             <a href="${pageContext.request.contextPath}/publications?action=delete&id=${p.id}" class="btn btn-danger btn-sm"
                              onclick="return confirm('Archiver cette publication ?')">Archiver</a>
                          </c:if>
                   </td>
                </tr>
                </c:forEach>
                <c:if test="${empty publications}">
                <tr>
                    <td colspan="8" style="text-align:center;color:#bbb;padding:40px;">
                        Aucune publication trouvée.
                    </td>
                </tr>
                </c:if>
            </tbody>
        </table>
    </div>
</div>
</body>
</html>