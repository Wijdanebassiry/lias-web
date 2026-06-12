<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>LIAS — Événements</title>
    <%@ include file="/WEB-INF/views/includes/head_common.jsp" %>
    <style>
        .ev-statut { display:inline-block; padding:3px 10px; border-radius:20px; font-size:11px; font-weight:600; }
        .ev-PLANIFIE  { background:#fff3e0; color:#e65100; }
        .ev-EN_COURS  { background:#e8f5e9; color:#27ae60; }
        .ev-TERMINE   { background:#f5f5f5; color:#888; }
        .ev-ANNULE    { background:#fde8e8; color:#c0392b; }
        .ev-type-badge { display:inline-block; padding:3px 10px; border-radius:20px; font-size:11px; font-weight:600; background:#e3f2fd; color:#1565c0; }
        .date-range { font-size:12px; color:#666; }
        .stats-row { display:flex; gap:16px; margin-bottom:24px; flex-wrap:wrap; }
        .stat-pill { background:white; border-radius:10px; padding:14px 20px; box-shadow:0 2px 10px rgba(0,0,0,0.06); display:flex; align-items:center; gap:10px; }
        .stat-pill .num { font-size:24px; font-weight:800; color:#1a3a5c; }
        .stat-pill .lbl { font-size:12px; color:#888; }
    </style>
</head>
<body>
<%@ include file="/WEB-INF/views/includes/navbar.jsp" %>
<div class="main-content">
    <div class="page-header">
        <h2>📅 Événements scientifiques</h2>
        <p>Conférences, séminaires, workshops et journées d'étude du laboratoire LIAS</p>
    </div>

    <c:if test="${param.success == 'ok'}">
        <div class="alert alert-success">✔ Événement enregistré avec succès.</div>
    </c:if>
    <c:if test="${param.success == 'deleted'}">
        <div class="alert alert-success">✔ Événement archivé (historique conservé).</div>
    </c:if>

    <div class="stats-row">
        <div class="stat-pill">
            <div class="num">${totalEvenements}</div>
            <div class="lbl">Total<br>événements</div>
        </div>
        <div class="stat-pill">
            <div class="num">${planifies}</div>
            <div class="lbl">Planifiés<br>à venir</div>
        </div>
        <div class="stat-pill">
            <div class="num">${termines}</div>
            <div class="lbl">Terminés<br>archivés</div>
        </div>
    </div>

    <div style="display:flex;justify-content:flex-end;margin-bottom:16px;">
        <a href="${pageContext.request.contextPath}/evenements?action=new" class="btn btn-success">+ Nouvel événement</a>
    </div>

    <div class="card">
        <div class="card-header">
            <h3>🗓 Liste des événements (${evenements.size()})</h3>
        </div>
        <table>
            <thead>
                <tr>
                    <th>#</th>
                    <th>Titre</th>
                    <th>Type</th>
                    <th>Statut</th>
                    <th>Dates</th>
                    <th>Lieu</th>
                    <th>Organisateur</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="ev" items="${evenements}" varStatus="st">
                <tr>
                    <td style="color:#999">${st.count}</td>
                    <td>
                        <strong>${ev.titre}</strong>
                        <c:if test="${not empty ev.description}">
                            <br><span style="color:#999;font-size:11px;">${ev.description.length() > 70 ? ev.description.substring(0,70).concat('…') : ev.description}</span>
                        </c:if>
                    </td>
                    <td><span class="ev-type-badge">${ev.typeLabel}</span></td>
                    <td><span class="ev-statut ev-${ev.statut}">${ev.statut}</span></td>
                    <td class="date-range">
                        <c:if test="${not empty ev.dateDebut}">
                            <fmt:formatDate value="${ev.dateDebut}" pattern="dd/MM/yyyy"/>
                        </c:if>
                        <c:if test="${not empty ev.dateFin}">
                            → <fmt:formatDate value="${ev.dateFin}" pattern="dd/MM/yyyy"/>
                        </c:if>
                    </td>
                    <td style="color:#666">${ev.lieu}</td>
                    <td>${ev.organisateurNom}</td>
                    <td>
                        <a href="${pageContext.request.contextPath}/evenements?action=edit&id=${ev.id}" class="btn btn-warning btn-sm">Modifier</a>
                        <a href="${pageContext.request.contextPath}/evenements?action=delete&id=${ev.id}" class="btn btn-danger btn-sm"
                           onclick="return confirm('Archiver cet événement ?')">Archiver</a>
                    </td>
                </tr>
                </c:forEach>
                <c:if test="${empty evenements}">
                <tr>
                    <td colspan="8" style="text-align:center;color:#bbb;padding:40px;">
                        Aucun événement trouvé.
                    </td>
                </tr>
                </c:if>
            </tbody>
        </table>
    </div>
</div>
</body>
</html>
