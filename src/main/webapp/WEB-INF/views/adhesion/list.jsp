<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>LIAS — Demandes d'adhésion</title>
    <%@ include file="/WEB-INF/views/includes/head_common.jsp" %>
    <style>
        .statut-EN_ATTENTE { background:#fff3e0;color:#e65100;padding:3px 10px;border-radius:20px;font-size:11px;font-weight:600; }
        .statut-ACCEPTE    { background:#e8f5e9;color:#27ae60;padding:3px 10px;border-radius:20px;font-size:11px;font-weight:600; }
        .statut-REFUSE     { background:#fde8e8;color:#c0392b;padding:3px 10px;border-radius:20px;font-size:11px;font-weight:600; }
        .action-form { display:inline; }
    </style>
</head>
<body>
<%@ include file="/WEB-INF/views/includes/navbar.jsp" %>
<div class="main-content">
    <div class="page-header">
        <h2>📋 Demandes d'adhésion</h2>
        <p><strong>${enAttente}</strong> demande(s) en attente de traitement</p>
    </div>

    <c:if test="${param.success == 'accepte'}">
        <div class="alert alert-success">✔ Demande acceptée — compte membre créé automatiquement.</div>
    </c:if>
    <c:if test="${param.success == 'refuse'}">
        <div class="alert alert-success">✔ Demande refusée.</div>
    </c:if>

    <div style="display:flex;justify-content:flex-end;margin-bottom:16px;">
        <a href="${pageContext.request.contextPath}/adhesion?action=new" class="btn btn-success">+ Nouvelle demande</a>
    </div>

    <div class="card">
        <div class="card-header"><h3>📋 Toutes les demandes (${demandes.size()})</h3></div>
        <table>
            <thead>
                <tr>
                    <th>Candidat</th>
                    <th>Email</th>
                    <th>Établissement</th>
                    <th>Type souhaité</th>
                    <th>Date demande</th>
                    <th>Statut</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="d" items="${demandes}">
                <tr>
                    <td><strong>${d.nomComplet}</strong></td>
                    <td>${d.email}</td>
                    <td>${d.etablissement}</td>
                    <td>${d.statutDemande}</td>
                    <td><fmt:formatDate value="${d.dateDemande}" pattern="dd/MM/yyyy"/></td>
                    <td><span class="statut-${d.statut}">${d.statut}</span></td>
                    <td>
                        <c:if test="${d.statut == 'EN_ATTENTE'}">
                            <a href="${pageContext.request.contextPath}/adhesion?action=valider&id=${d.id}&commentaire=Bienvenue"
                               class="btn btn-success btn-sm"
                               onclick="return confirm('Accepter et créer le compte ?')">✔ Accepter</a>
                            <a href="${pageContext.request.contextPath}/adhesion?action=refuser&id=${d.id}&commentaire=Refusé"
                               class="btn btn-danger btn-sm"
                               onclick="return confirm('Refuser cette demande ?')">✘ Refuser</a>
                        </c:if>
                        <c:if test="${d.statut != 'EN_ATTENTE'}">
                            <span style="color:#999;font-size:12px;">Traité</span>
                        </c:if>
                    </td>
                </tr>
                </c:forEach>
                <c:if test="${empty demandes}">
                <tr><td colspan="7" style="text-align:center;color:#bbb;padding:40px;">Aucune demande.</td></tr>
                </c:if>
            </tbody>
        </table>
    </div>
</div>
</body>
</html>