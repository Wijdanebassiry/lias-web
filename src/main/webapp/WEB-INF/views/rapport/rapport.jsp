<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>LIAS — Rapport Annuel ${annee}</title>
    <%@ include file="/WEB-INF/views/includes/head_common.jsp" %>
    <style>
        @media print {
            .no-print { display:none !important; }
            .main-content { padding:0 !important; }
            .navbar { display:none !important; }
            body { background:white !important; }
        }
        .rapport-header { background:linear-gradient(135deg,#1a3a5c,#2c5364); color:white; border-radius:12px; padding:32px; margin-bottom:28px; display:flex; justify-content:space-between; align-items:center; }
        .rapport-header h2 { font-size:24px; font-weight:800; }
        .rapport-header p { opacity:0.8; font-size:13px; margin-top:4px; }
        .rapport-header .annee-badge { background:rgba(255,255,255,0.2); padding:12px 20px; border-radius:10px; font-size:32px; font-weight:800; }
        .rapport-section { background:white; border-radius:12px; padding:24px; margin-bottom:20px; box-shadow:0 2px 10px rgba(0,0,0,0.06); }
        .rapport-section h3 { font-size:17px; color:#1a3a5c; font-weight:700; border-bottom:2px solid #e0e0e0; padding-bottom:10px; margin-bottom:18px; }
        .kpi-row { display:flex; gap:16px; flex-wrap:wrap; margin-bottom:20px; }
        .kpi { background:#f8f9fa; border-radius:10px; padding:16px 20px; flex:1; min-width:120px; text-align:center; border-top:3px solid #1a3a5c; }
        .kpi .val { font-size:28px; font-weight:800; color:#1a3a5c; }
        .kpi .lbl { font-size:12px; color:#888; margin-top:4px; }
        .rapport-table { width:100%; border-collapse:collapse; font-size:13px; }
        .rapport-table th { background:#f0f4f8; color:#1a3a5c; padding:10px 14px; text-align:left; font-weight:600; }
        .rapport-table td { padding:10px 14px; border-bottom:1px solid #f5f5f5; }
        .rapport-table tr:hover td { background:#fafafa; }
        .pub-badge { display:inline-block; padding:2px 8px; border-radius:12px; font-size:11px; font-weight:600; background:#e3f2fd; color:#1565c0; }
        .bar-chart { display:flex; align-items:flex-end; gap:8px; height:120px; margin-top:12px; }
        .bar-wrap { display:flex; flex-direction:column; align-items:center; flex:1; }
        .bar { background:#1a3a5c; border-radius:4px 4px 0 0; min-height:4px; width:100%; transition:height 0.3s; }
        .bar-year { font-size:11px; color:#888; margin-top:4px; }
        .bar-num { font-size:11px; color:#1a3a5c; font-weight:700; margin-bottom:4px; }
        .print-btn { background:#1a3a5c; color:white; border:none; padding:10px 20px; border-radius:8px; cursor:pointer; font-size:13px; font-weight:600; }
        .year-select { padding:8px 12px; border:2px solid #e0e0e0; border-radius:8px; font-size:13px; }
    </style>
</head>
<body>
<%@ include file="/WEB-INF/views/includes/navbar.jsp" %>
<div class="main-content">

    <%-- Contrôles --%>
    <div class="no-print" style="display:flex;justify-content:space-between;align-items:center;margin-bottom:16px;">
        <form method="get" action="${pageContext.request.contextPath}/rapport" style="display:flex;gap:10px;align-items:center;">
            <label style="font-size:13px;font-weight:600;color:#555;">Année du rapport :</label>
            <select name="annee" class="year-select">
                <c:forEach begin="2020" end="2026" var="y">
                    <option value="${y}" ${annee == y ? 'selected':''}>${y}</option>
                </c:forEach>
            </select>
            <button type="submit" class="btn btn-primary">Générer</button>
        </form>
        <button class="print-btn no-print" onclick="window.print()">🖨️ Imprimer / PDF</button>
    </div>

    <%-- En-tête du rapport --%>
    <div class="rapport-header">
        <div>
            <h2>📊 Rapport Annuel d'Activité</h2>
            <p>Laboratoire LIAS — Faculté des Sciences Ben M'Sik, Université Hassan II de Casablanca</p>
            <p style="margin-top:6px;font-size:12px;">Généré le : <fmt:formatDate value="<%= new java.util.Date() %>" pattern="dd/MM/yyyy à HH:mm"/></p>
        </div>
        <div class="annee-badge">${annee}</div>
    </div>

    <%-- Section 1 : Membres --%>
    <div class="rapport-section">
        <h3>👥 1. Ressources Humaines</h3>
        <div class="kpi-row">
            <div class="kpi"><div class="val">${totalMembres}</div><div class="lbl">Total membres</div></div>
            <div class="kpi"><div class="val">${permanents}</div><div class="lbl">Permanents</div></div>
            <div class="kpi"><div class="val">${doctorants}</div><div class="lbl">Doctorants</div></div>
            <div class="kpi"><div class="val">${associes}</div><div class="lbl">Associés</div></div>
        </div>
        <table class="rapport-table">
            <thead><tr><th>Nom complet</th><th>Statut</th><th>Établissement</th></tr></thead>
            <tbody>
                <c:forEach var="m" items="${membres}">
                <tr>
                    <td><strong>${m.nomComplet}</strong></td>
                    <td>${m.statut}</td>
                    <td>${m.etablissement}</td>
                </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>

    <%-- Section 2 : Publications --%>
    <div class="rapport-section">
        <h3>📄 2. Production Scientifique</h3>
        <div class="kpi-row">
            <div class="kpi"><div class="val">${totalPublications}</div><div class="lbl">Total publications</div></div>
            <div class="kpi"><div class="val">${pubsAnneeCount}</div><div class="lbl">Publications ${annee}</div></div>
        </div>

        <%-- Graphe en barres par année --%>
        <c:if test="${not empty statsParAnnee}">
        <p style="font-size:13px;font-weight:600;color:#555;margin-bottom:8px;">Évolution sur 5 ans :</p>
        <c:set var="maxVal" value="1"/>
        <c:forEach var="s" items="${statsParAnnee}">
            <c:if test="${s[1] > maxVal}"><c:set var="maxVal" value="${s[1]}"/></c:if>
        </c:forEach>
        <div class="bar-chart">
            <c:forEach var="s" items="${statsParAnnee}">
            <div class="bar-wrap">
                <div class="bar-num">${s[1]}</div>
                <div class="bar" style="height:${s[1]*100/maxVal}px;"></div>
                <div class="bar-year">${s[0]}</div>
            </div>
            </c:forEach>
        </div>
        </c:if>

        <c:if test="${not empty pubsAnnee}">
        <p style="font-size:13px;font-weight:600;color:#555;margin:20px 0 8px;">Publications de l'année ${annee} :</p>
        <table class="rapport-table">
            <thead><tr><th>Titre</th><th>Type</th><th>Revue / Conférence</th><th>Auteur principal</th></tr></thead>
            <tbody>
                <c:forEach var="p" items="${pubsAnnee}">
                <tr>
                    <td>${p.titre}</td>
                    <td><span class="pub-badge">${p.typeLabel}</span></td>
                    <td>${p.revue}</td>
                    <td>${p.auteurPrincipalNom}</td>
                </tr>
                </c:forEach>
            </tbody>
        </table>
        </c:if>
        <c:if test="${empty pubsAnnee}">
            <p style="color:#bbb;font-size:13px;margin-top:12px;">Aucune publication enregistrée pour ${annee}.</p>
        </c:if>
    </div>

    <%-- Section 3 : Événements --%>
    <div class="rapport-section">
        <h3>📅 3. Activités Événementielles</h3>
        <div class="kpi-row">
            <div class="kpi"><div class="val">${totalEvenements}</div><div class="lbl">Total événements</div></div>
        </div>
        <table class="rapport-table">
            <thead><tr><th>Titre</th><th>Type</th><th>Statut</th><th>Date début</th><th>Lieu</th></tr></thead>
            <tbody>
                <c:forEach var="ev" items="${evenements}">
                <tr>
                    <td>${ev.titre}</td>
                    <td>${ev.typeLabel}</td>
                    <td>${ev.statut}</td>
                    <td><fmt:formatDate value="${ev.dateDebut}" pattern="dd/MM/yyyy"/></td>
                    <td>${ev.lieu}</td>
                </tr>
                </c:forEach>
                <c:if test="${empty evenements}">
                <tr><td colspan="5" style="color:#bbb;text-align:center;">Aucun événement.</td></tr>
                </c:if>
            </tbody>
        </table>
    </div>

    <%-- Pied de rapport --%>
    <div style="text-align:center;color:#999;font-size:12px;padding:20px;">
        Rapport généré automatiquement par le Système d'Information du Laboratoire LIAS — ${annee}
    </div>

</div>
</body>
</html>