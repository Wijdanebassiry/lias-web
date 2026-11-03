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
        .rapport-header {
            background:linear-gradient(135deg, var(--blue) 0%, var(--blue2) 100%);
            border:1px solid rgba(255,255,255,0.25);
            box-shadow:0 10px 30px rgba(0,144,220,0.35), inset 0 1px 0 rgba(255,255,255,0.25);
            color:white; border-radius:16px; padding:32px 36px; margin-bottom:24px;
            display:flex; justify-content:space-between; align-items:center; flex-wrap:wrap; gap:16px;
            position:relative; overflow:hidden;
        }
        .rapport-header::before{ content:''; position:absolute; top:-40px; right:-40px; width:220px; height:220px;
            background:radial-gradient(circle, rgba(255,255,255,0.18) 0%, transparent 70%); }
        .rapport-header h2 { font-size:23px; font-weight:800; }
        .rapport-header p { opacity:0.85; font-size:13px; margin-top:4px; }
        .rapport-header .annee-badge { background:rgba(255,255,255,0.18); border:1px solid rgba(255,255,255,0.3); padding:12px 22px; border-radius:12px; font-family:var(--mono); font-size:30px; font-weight:800; }

        .rapport-section { background:var(--surface); border:1px solid var(--border); backdrop-filter:var(--blur); -webkit-backdrop-filter:var(--blur);
            border-radius:16px; padding:26px; margin-bottom:20px; box-shadow:var(--shadow-sm); }
        .rapport-section h3 { font-size:15px; color:var(--text-primary); font-weight:700; border-bottom:1px solid var(--border); padding-bottom:12px; margin-bottom:18px;
            display:flex; align-items:center; gap:10px; text-transform:uppercase; letter-spacing:.5px; }
        .rapport-section h3 svg{ color:var(--blue); flex-shrink:0; }

        .kpi-row { display:grid; grid-template-columns:repeat(auto-fit,minmax(140px,1fr)); gap:14px; margin-bottom:22px; }
        .kpi { background:var(--surface-2); border:1px solid var(--border); border-radius:12px; padding:18px; text-align:center; border-top:2px solid var(--blue); }
        .kpi .val { font-family:var(--mono); font-size:26px; font-weight:800; color:var(--text-primary); }
        .kpi .lbl { font-size:11.5px; color:var(--text-muted); margin-top:4px; }

        .rapport-table { width:100%; border-collapse:collapse; font-size:13px; }
        .rapport-table th { background:var(--surface-2); color:var(--text-secondary); padding:10px 14px; text-align:left; font-weight:700; font-size:11px; text-transform:uppercase; letter-spacing:.5px; }
        .rapport-table td { padding:11px 14px; border-top:1px solid var(--border); color:var(--text-secondary); }
        .rapport-table tr td:first-child{ color:var(--text-primary); font-weight:600; }
        .rapport-table tr:hover td { background:var(--surface-2); }
        .pub-badge { display:inline-block; padding:3px 10px; border-radius:20px; font-size:10.5px; font-weight:700; background:var(--blue-light); color:var(--blue); font-family:var(--mono); }

        .bar-chart { display:flex; align-items:flex-end; gap:10px; height:130px; margin-top:14px; padding:0 4px; }
        .bar-wrap { display:flex; flex-direction:column; align-items:center; flex:1; }
        .bar { background:linear-gradient(180deg, var(--blue), var(--blue2)); border-radius:5px 5px 0 0; min-height:4px; width:100%; transition:height 0.3s; }
        .bar-year { font-size:10.5px; color:var(--text-muted); margin-top:6px; font-family:var(--mono); }
        .bar-num { font-size:11px; color:var(--text-primary); font-weight:700; margin-bottom:5px; font-family:var(--mono); }

        .rapport-controls{ display:flex; justify-content:space-between; align-items:center; margin-bottom:18px; gap:12px; flex-wrap:wrap; }
        .year-select { padding:9px 14px; border:1px solid var(--border); background:var(--surface); color:var(--text-primary); border-radius:10px; font-size:13px; }
        .print-btn {
            display:inline-flex; align-items:center; gap:8px;
            background:linear-gradient(135deg, var(--blue), var(--blue2)); color:white; border:none;
            padding:11px 20px; border-radius:10px; cursor:pointer; font-size:13px; font-weight:700;
            box-shadow:0 4px 14px rgba(0,174,239,0.35);
        }

        /* ===================================================== */
        /* IMPRESSION : uniquement le rapport, fond blanc, texte noir */
        /* ===================================================== */
        @media print {
            .topbar, .sidebar, .no-print { display:none !important; }
            html, body { background:#fff !important; padding:0 !important; margin:0 !important; }
            .main-content { margin:0 !important; padding:0 !important; max-width:100% !important; }
            .rapport-header { background:#1a3a5c !important; -webkit-print-color-adjust:exact; print-color-adjust:exact; box-shadow:none; border:none; }
            .rapport-section {
                background:#fff !important; backdrop-filter:none !important; -webkit-backdrop-filter:none !important;
                border:1px solid #ddd !important; box-shadow:none !important; break-inside:avoid;
            }
            .rapport-section h3, .kpi .val, .rapport-table td:first-child { color:#111 !important; }
            .rapport-table td, .rapport-table th, .kpi .lbl { color:#333 !important; }
            .kpi { background:#f7f7f7 !important; border:1px solid #ddd !important; }
            .rapport-table th { background:#f0f0f0 !important; }
            .pub-badge { background:#e3f2fd !important; color:#1565c0 !important; }
            .bar { background:#1a3a5c !important; }
            a[href]:after { content:""; }
        }
    </style>
</head>
<body>
<%@ include file="/WEB-INF/views/includes/navbar.jsp" %>
<div class="main-content">

    <%-- Contrôles --%>
    <div class="no-print rapport-controls">
        <form method="get" action="${pageContext.request.contextPath}/rapport" style="display:flex;gap:10px;align-items:center;">
            <label style="font-size:13px;font-weight:600;color:var(--text-secondary);">Année du rapport :</label>
            <select name="annee" class="year-select">
                <c:forEach begin="2020" end="2026" var="y">
                    <option value="${y}" ${annee == y ? 'selected':''}>${y}</option>
                </c:forEach>
            </select>
            <button type="submit" class="btn btn-primary">Générer</button>
        </form>
        <button class="print-btn" onclick="window.print()">
            <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="6 9 6 2 18 2 18 9"/><path d="M6 18H4a2 2 0 0 1-2-2v-5a2 2 0 0 1 2-2h16a2 2 0 0 1 2 2v5a2 2 0 0 1-2 2h-2"/><rect x="6" y="14" width="12" height="8"/></svg>
            Imprimer / PDF
        </button>
    </div>

    <%-- En-tête du rapport --%>
    <div class="rapport-header">
        <div>
            <h2>Rapport Annuel d'Activité</h2>
            <p>Laboratoire LIAS — Faculté des Sciences Ben M'Sik, Université Hassan II de Casablanca</p>
            <p style="margin-top:6px;font-size:12px;">Généré le : <fmt:formatDate value="<%= new java.util.Date() %>" pattern="dd/MM/yyyy à HH:mm"/></p>
        </div>
        <div class="annee-badge">${annee}</div>
    </div>

    <%-- Section 1 : Membres --%>
    <div class="rapport-section">
        <h3>
            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/></svg>
            1. Ressources humaines
        </h3>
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
                    <td>${m.nomComplet}</td>
                    <td>${m.statut}</td>
                    <td>${m.etablissement}</td>
                </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>

    <%-- Section 2 : Publications --%>
    <div class="rapport-section">
        <h3>
            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/></svg>
            2. Production scientifique
        </h3>
        <div class="kpi-row">
            <div class="kpi"><div class="val">${totalPublications}</div><div class="lbl">Total publications</div></div>
            <div class="kpi"><div class="val">${pubsAnneeCount}</div><div class="lbl">Publications ${annee}</div></div>
        </div>

        <c:if test="${not empty statsParAnnee}">
        <p style="font-size:12.5px;font-weight:600;color:var(--text-secondary);margin-bottom:6px;">Évolution sur 5 ans</p>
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
        <p style="font-size:12.5px;font-weight:600;color:var(--text-secondary);margin:22px 0 8px;">Publications de l'année ${annee}</p>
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
            <p style="color:var(--text-muted);font-size:13px;margin-top:12px;">Aucune publication enregistrée pour ${annee}.</p>
        </c:if>
    </div>

    <%-- Section 3 : Événements --%>
    <div class="rapport-section">
        <h3>
            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="4" width="18" height="18" rx="2"/><line x1="3" y1="10" x2="21" y2="10"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="16" y1="2" x2="16" y2="6"/></svg>
            3. Activités événementielles
        </h3>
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
                <tr><td colspan="5" style="color:var(--text-muted);text-align:center;">Aucun événement.</td></tr>
                </c:if>
            </tbody>
        </table>
    </div>

    <%-- Pied de rapport --%>
    <div style="text-align:center;color:var(--text-muted);font-size:12px;padding:20px;">
        Rapport généré automatiquement par le Système d'Information du Laboratoire LIAS — ${annee}
    </div>

</div>
</body>
</html>