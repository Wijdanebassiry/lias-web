<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>LIAS — Membres</title>
    <%@ include file="/WEB-INF/views/includes/head_common.jsp" %>
    <style>
        .statut-badge {
            display:inline-block; padding:3px 10px;
            border-radius:20px; font-size:11px; font-weight:600;
        }
        .PERMANENT { background:rgba(46,204,113,0.15);  color:#2ecc71; border:1px solid rgba(46,204,113,0.3); }
        .DOCTORANT { background:rgba(52,152,219,0.15);  color:#3498db; border:1px solid rgba(52,152,219,0.3); }
        .ASSOCIE   { background:rgba(243,156,18,0.15);  color:#f39c12; border:1px solid rgba(243,156,18,0.3); }
        .RETRAITE  { background:rgba(255,255,255,0.05); color:rgba(255,255,255,0.3); border:1px solid rgba(255,255,255,0.1); }
        .ANCIEN    { background:rgba(231,76,60,0.1);    color:#e74c3c; border:1px solid rgba(231,76,60,0.2); }
        .avatar {
            width:34px; height:34px; border-radius:50%;
            background:linear-gradient(135deg,#3498db,#1abc9c);
            color:white; font-size:13px; font-weight:700;
            display:inline-flex; align-items:center; justify-content:center;
        }
        .stats-row { display:flex; gap:14px; margin-bottom:24px; flex-wrap:wrap; }
        .stat-pill {
            background:rgba(255,255,255,0.04);
            border:1px solid rgba(255,255,255,0.07);
            border-radius:10px; padding:12px 18px;
            display:flex; align-items:center; gap:10px;
        }
        .stat-pill .num { font-size:22px; font-weight:800; color:white; }
        .stat-pill .lbl { font-size:11px; color:rgba(255,255,255,0.4); }
    </style>
</head>
<body>
<%@ include file="/WEB-INF/views/includes/navbar.jsp" %>
<div class="main-content">
    <div class="page-header">
        <h2>👥 Gestion des membres</h2>
        <p>Annuaire complet du laboratoire LIAS — <strong>${totalMembres}</strong> membre(s) actif(s)</p>
    </div>

    <c:if test="${param.success == 'ok'}">
        <div class="alert alert-success">✔ Membre enregistré avec succès.</div>
    </c:if>
    <c:if test="${param.success == 'deleted'}">
        <div class="alert alert-success">✔ Membre archivé — historique conservé.</div>
    </c:if>

    <div class="stats-row">
        <div class="stat-pill">
            <div class="num">${totalMembres}</div>
            <div class="lbl">Total</div>
        </div>
        <div class="stat-pill">
            <div class="num">${permanents}</div>
            <div class="lbl">Permanents</div>
        </div>
        <div class="stat-pill">
            <div class="num">${doctorants}</div>
            <div class="lbl">Doctorants</div>
        </div>
        <div class="stat-pill">
            <div class="num">${associes}</div>
            <div class="lbl">Associés</div>
        </div>
    </div>

    <div style="display:flex;justify-content:flex-end;margin-bottom:16px;">
        <a href="${pageContext.request.contextPath}/membres?action=new" class="btn btn-success">+ Nouveau membre</a>
    </div>

    <div class="card">
        <div class="card-header">
            <h3>👥 Liste des membres (${membres.size()})</h3>
        </div>
        <table>
            <thead>
                <tr>
                    <th></th>
                    <th>Nom complet</th>
                    <th>Email</th>
                    <th>Statut</th>
                    <th>Équipe</th>
                    <th>Établissement</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="m" items="${membres}">
                <tr>
                    <td>
                        <div class="avatar">
                            ${m.prenom.substring(0,1)}${m.nom.substring(0,1)}
                        </div>
                    </td>
                    <td>
                         <a href="${pageContext.request.contextPath}/profil?id=${m.id}" style="color:var(--text-primary);font-weight:700;text-decoration:none;"
                           onmouseover="this.style.textDecoration='underline'" onmouseout="this.style.textDecoration='none'">
                            ${m.nomComplet}
                        </a>
                   </td>
                    <td style="color:rgba(255,255,255,0.5)">${m.email}</td>
                    <td><span class="statut-badge ${m.statut}">${m.statut}</span></td>
                    <td style="color:rgba(255,255,255,0.5)">${m.equipeNom}</td>
                    <td style="color:rgba(255,255,255,0.5)">${m.etablissement}</td>
                    <td>
                        <a href="${pageContext.request.contextPath}/membres?action=edit&id=${m.id}" class="btn btn-warning btn-sm">Modifier</a>
                        <a href="${pageContext.request.contextPath}/membres?action=delete&id=${m.id}" class="btn btn-danger btn-sm"
                           onclick="return confirm('Archiver ce membre ?')">Archiver</a>
                    </td>
                </tr>
                </c:forEach>
                <c:if test="${empty membres}">
                <tr><td colspan="7" style="text-align:center;color:rgba(255,255,255,0.2);padding:40px;">Aucun membre.</td></tr>
                </c:if>
            </tbody>
        </table>
    </div>
</div>
</body>
</html>