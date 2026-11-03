<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>LIAS — Matériel</title>
    <%@ include file="/WEB-INF/views/includes/head_common.jsp" %>
    <style>
        .st-DISPONIBLE    { background:#e8f5e9;color:#27ae60;padding:3px 10px;border-radius:20px;font-size:11px;font-weight:600; }
        .st-AFFECTE       { background:#e3f2fd;color:#1565c0;padding:3px 10px;border-radius:20px;font-size:11px;font-weight:600; }
        .st-EN_REPARATION { background:#fff3e0;color:#e65100;padding:3px 10px;border-radius:20px;font-size:11px;font-weight:600; }
        .st-HORS_SERVICE  { background:#fde8e8;color:#c0392b;padding:3px 10px;border-radius:20px;font-size:11px;font-weight:600; }
        .stats-row { display:flex;gap:16px;margin-bottom:24px;flex-wrap:wrap; }
        .stat-pill { background:white;border-radius:10px;padding:14px 20px;box-shadow:0 2px 10px rgba(0,0,0,0.06);display:flex;align-items:center;gap:10px; }
        .stat-pill .num { font-size:24px;font-weight:800;color:#1a3a5c; }
        .stat-pill .lbl { font-size:12px;color:#888; }
    </style>
</head>
<body>
<%@ include file="/WEB-INF/views/includes/navbar.jsp" %>
<div class="main-content">
    <div class="page-header">
        <h2>🔧 Gestion du matériel</h2>
        <p>Inventaire et affectation du matériel du laboratoire LIAS</p>
        <p style="margin-top:8px;">
            <a href="${pageContext.request.contextPath}/materiel?action=distributions" class="btn btn-sm">📜 Historique des distributions</a>
            <a href="${pageContext.request.contextPath}/materiel?action=qui-na-pas-recu" class="btn btn-sm">⚠️ Qui n'a pas reçu</a>
        </p>
    </div>

    <c:if test="${param.success == 'ok'}">
        <div class="alert alert-success">✔ Matériel enregistré avec succès.</div>
    </c:if>

    <div class="stats-row">
        <div class="stat-pill">
            <div class="num">${totalMateriel}</div>
            <div class="lbl">Total<br>équipements</div>
        </div>
        <div class="stat-pill">
            <div class="num">${disponible}</div>
            <div class="lbl">Disponible</div>
        </div>
        <div class="stat-pill">
            <div class="num">${affecte}</div>
            <div class="lbl">Affecté</div>
        </div>
    </div>

    <div style="display:flex;justify-content:flex-end;margin-bottom:16px;">
        <a href="${pageContext.request.contextPath}/materiel?action=new" class="btn btn-success">+ Ajouter matériel</a>
    </div>

    <div class="card">
        <div class="card-header"><h3>📦 Inventaire (${materiels.size()})</h3></div>
        <table>
            <thead>
                <tr>
                    <th>Nom</th>
                    <th>Référence</th>
                    <th>Catégorie</th>
                    <th>Statut</th>
                    <th>Affecté à</th>
                    <th>Acquisition</th>
                    <th>Valeur</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="m" items="${materiels}">
                <tr>
                    <td><strong>${m.nom}</strong></td>
                    <td style="color:#999">${m.reference}</td>
                    <td>${m.categorie}</td>
                    <td><span class="st-${m.statut}">${m.statut}</span></td>
                    <td>${not empty m.affecteANom ? m.affecteANom : '—'}</td>
                    <td><fmt:formatDate value="${m.dateAcquisition}" pattern="dd/MM/yyyy"/></td>
                    <td>${m.valeur > 0 ? m.valeur : '—'} ${m.valeur > 0 ? 'DH' : ''}</td>
                    <td>
                        <a href="${pageContext.request.contextPath}/materiel?action=edit&id=${m.id}" class="btn btn-warning btn-sm">Modifier</a>
                        <a href="${pageContext.request.contextPath}/materiel?action=delete&id=${m.id}" class="btn btn-danger btn-sm"
                           onclick="return confirm('Archiver ce matériel ?')">Archiver</a>
                    </td>
                </tr>
                </c:forEach>
                <c:if test="${empty materiels}">
                <tr><td colspan="8" style="text-align:center;color:#bbb;padding:40px;">Aucun matériel enregistré.</td></tr>
                </c:if>
            </tbody>
        </table>
    </div>
</div>
</body>
</html>