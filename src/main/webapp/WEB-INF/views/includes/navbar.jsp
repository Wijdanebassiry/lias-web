<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ page import="ma.fsbm.lias.dao.NotificationDAO" %>
<%@ page import="ma.fsbm.lias.dao.MessageDAO" %>
<%@ page import="ma.fsbm.lias.model.Membre" %>
<%@ page import="java.util.List" %>
<%
    Membre membreConnecte = (Membre) session.getAttribute("membreConnecte");
    List<?> topNotifications = java.util.Collections.emptyList();
    List<?> topMessages      = java.util.Collections.emptyList();
    int nbNotifNonLues = 0;
    if (membreConnecte != null) {
        NotificationDAO notifDAO = new NotificationDAO();
        MessageDAO msgDAO = new MessageDAO();
        List<?> allNotifs = notifDAO.findByMembre(membreConnecte.getId());
        topNotifications  = allNotifs.size() > 5 ? allNotifs.subList(0,5) : allNotifs;
        nbNotifNonLues    = notifDAO.countNonLues(membreConnecte.getId());
        List<?> allMsgs   = msgDAO.findGlobal();
        topMessages       = allMsgs.size() > 5 ? allMsgs.subList(0,5) : allMsgs;
    }
    request.setAttribute("topNotifications", topNotifications);
    request.setAttribute("topMessages",      topMessages);
    request.setAttribute("nbNotifNonLues",   nbNotifNonLues);
    String initiales = "?";
    if (membreConnecte != null) {
        String p = membreConnecte.getPrenom(), n = membreConnecte.getNom();
        StringBuilder sb = new StringBuilder();
        if (p!=null&&!p.isEmpty()) sb.append(Character.toUpperCase(p.charAt(0)));
        if (n!=null&&!n.isEmpty()) sb.append(Character.toUpperCase(n.charAt(0)));
        if (sb.length()>0) initiales = sb.toString();
    }
    request.setAttribute("initiales", initiales);
    String currentPath = request.getRequestURI();
    String ctx = request.getContextPath();
    request.setAttribute("isLoggedIn", membreConnecte != null);
    request.setAttribute("ctx", ctx);
    String roleLabel = "";
    if (membreConnecte != null) {
        String role   = membreConnecte.getRoleActuel() != null ? membreConnecte.getRoleActuel().toString() : "";
        String statut = membreConnecte.getStatut()     != null ? membreConnecte.getStatut().toString()     : "";
        roleLabel = !role.isEmpty() ? role : statut;
    }
    request.setAttribute("roleLabel", roleLabel);
%>
<c:if test="${not isLoggedIn}">
<style> body { padding-left:0!important; } #sidebarToggle { display:none; } </style>
</c:if>

<header class="topbar">
    <button class="topbar-toggle" id="sidebarToggle" aria-label="Menu">
        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><line x1="3" y1="6" x2="21" y2="6"/><line x1="3" y1="12" x2="21" y2="12"/><line x1="3" y1="18" x2="21" y2="18"/></svg>
    </button>
    <a href="${ctx}/dashboard" class="topbar-brand">
        <span class="topbar-brand-chip"><img src="${ctx}/assets/img/lias-logo.jpg" alt="LIAS" class="topbar-brand-img"></span>
    </a>
    <div class="topbar-divider"></div>
    <form action="${ctx}/recherche" method="get" class="topbar-search">
        <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="11" cy="11" r="8"/><path d="m21 21-4.35-4.35"/></svg>
        <input type="text" name="q" placeholder="Rechercher membres, publications, evenements..." autocomplete="off">
    </form>
    <div class="topbar-spacer"></div>
    <div class="topbar-actions">
        <c:if test="${isLoggedIn}">
        <!-- Messages -->
        <div style="position:relative;">
            <button class="topbar-icon-btn" id="messagesBtn" aria-label="Messages">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"/></svg>
                <c:if test="${not empty topMessages}"><span class="topbar-badge">${topMessages.size()}</span></c:if>
            </button>
            <div class="topbar-dropdown" id="messagesDropdown">
                <div class="topbar-dd-header"><span>Messages</span><a href="${ctx}/messages">Voir tout</a></div>
                <c:forEach var="msg" items="${topMessages}">
                <a href="${ctx}/messages" class="dd-item">
                    <div class="dd-item-icon"><svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg></div>
                    <div class="dd-item-body">
                        <div class="dd-item-title">${msg.auteurNom}</div>
                        <div class="dd-item-text">${msg.contenu}</div>
                        <div class="dd-item-time"><fmt:formatDate value="${msg.createdAt}" pattern="dd/MM HH:mm"/></div>
                    </div>
                </a>
                </c:forEach>
                <c:if test="${empty topMessages}"><div class="dd-empty">Aucun message.</div></c:if>
                <div class="dd-footer"><a href="${ctx}/messages">Ouvrir la messagerie &rarr;</a></div>
            </div>
        </div>
        <!-- Notifications -->
        <div style="position:relative;">
            <button class="topbar-icon-btn" id="notifsBtn" aria-label="Notifications">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M18 8A6 6 0 0 0 6 8c0 7-3 9-3 9h18s-3-2-3-9"/><path d="M13.73 21a2 2 0 0 1-3.46 0"/></svg>
                <c:if test="${nbNotifNonLues > 0}"><span class="topbar-badge">${nbNotifNonLues}</span></c:if>
            </button>
            <div class="topbar-dropdown" id="notifsDropdown">
                <div class="topbar-dd-header"><span>Notifications</span><a href="${ctx}/notifications">Voir tout</a></div>
                <c:forEach var="n" items="${topNotifications}">
                <a href="${ctx}/notifications?action=lireEtRediriger&id=${n.id}&dest=${ctx}/${n.type eq 'ADHESION' ? 'adhesion' : n.type eq 'EVENEMENT' ? 'evenements' : 'documents'}"
                   class="dd-item ${not n.lue ? 'unread' : ''}">
                    <div class="dd-item-icon">
                        <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M18 8A6 6 0 0 0 6 8c0 7-3 9-3 9h18s-3-2-3-9"/></svg>
                    </div>
                    <div class="dd-item-body">
                        <div class="dd-item-title">${n.titre}</div>
                        <div class="dd-item-text">${n.message}</div>
                        <div class="dd-item-time"><fmt:formatDate value="${n.createdAt}" pattern="dd/MM HH:mm"/></div>
                    </div>
                </a>
                </c:forEach>
                <c:if test="${empty topNotifications}"><div class="dd-empty">Aucune notification.</div></c:if>
                <div class="dd-footer"><a href="${ctx}/notifications">Voir toutes &rarr;</a></div>
            </div>
        </div>
        <!-- Profile -->
        <div style="position:relative;">
            <div class="topbar-profile" id="profileBtn">
                <div class="topbar-avatar">
                    <c:choose>
                        <c:when test="${not empty sessionScope.membreConnecte.photoUrl}"><img src="${sessionScope.membreConnecte.photoUrl}" alt=""/></c:when>
                        <c:otherwise>${initiales}</c:otherwise>
                    </c:choose>
                </div>
                <div class="topbar-profile-info">
                    <span class="topbar-profile-name">${sessionScope.membreConnecte.nomComplet}</span>
                    <span class="topbar-profile-role">${roleLabel}</span>
                </div>
                <svg class="topbar-profile-caret" width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="6 9 12 15 18 9"/></svg>
                <div class="topbar-profile-dropdown" id="profileDropdown">
                    <div class="pd-header">
                        <div class="pd-name">${sessionScope.membreConnecte.nomComplet}</div>
                        <div class="pd-email">${sessionScope.membreConnecte.email}</div>
                    </div>
                    <a href="${ctx}/profil" class="pd-link">
                        <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
                        Mon profil
                    </a>
                    <a href="${ctx}/notifications" class="pd-link">
                        <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M18 8A6 6 0 0 0 6 8c0 7-3 9-3 9h18s-3-2-3-9"/><path d="M13.73 21a2 2 0 0 1-3.46 0"/></svg>
                        Notifications
                    </a>
                    <a href="${ctx}/public" target="_blank" class="pd-link">
                        <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><line x1="2" y1="12" x2="22" y2="12"/><path d="M12 2a15.3 15.3 0 0 1 4 10 15.3 15.3 0 0 1-4 10 15.3 15.3 0 0 1-4-10 15.3 15.3 0 0 1 4-10z"/></svg>
                        Site public
                    </a>
                    <div class="pd-sep"></div>
                    <a href="${ctx}/logout" class="pd-link danger">
                        <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/><polyline points="16 17 21 12 16 7"/><line x1="21" y1="12" x2="9" y2="12"/></svg>
                        Deconnexion
                    </a>
                </div>
            </div>
        </div>
        </c:if>
        <c:if test="${not isLoggedIn}">
            <a href="${ctx}/login" class="btn btn-primary btn-sm">
                <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M15 3h4a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2h-4"/><polyline points="10 17 15 12 10 7"/><line x1="15" y1="12" x2="3" y2="12"/></svg>
                Se connecter
            </a>
        </c:if>
    </div>
</header>

<c:if test="${isLoggedIn}">
<aside class="sidebar" id="sidebar">
    <div class="sidebar-header"><div class="lab-name">Laboratoire LIAS</div></div>
    <nav>
        <div class="sb-section">Navigation</div>
        <a href="${ctx}/dashboard" class="sb-link ${currentPath.endsWith('/dashboard') ? 'active':''}">
            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="3" width="7" height="7"/><rect x="14" y="3" width="7" height="7"/><rect x="14" y="14" width="7" height="7"/><rect x="3" y="14" width="7" height="7"/></svg>
            <span class="sb-label">Tableau de bord</span><span class="sb-tooltip">Dashboard</span>
        </a>
        <a href="${ctx}/calendrier" class="sb-link ${currentPath.endsWith('/calendrier') ? 'active':''}">
            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="4" width="18" height="18" rx="2" ry="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/></svg>
            <span class="sb-label">Calendrier</span><span class="sb-tooltip">Calendrier</span>
        </a>
        <c:if test="${sessionScope.membreConnecte.statut ne 'DOCTORANT' and sessionScope.membreConnecte.statut ne 'ASSOCIE'}">
        <div class="sb-section">Laboratoire</div>
        <a href="${ctx}/membres" class="sb-link ${currentPath.endsWith('/membres') ? 'active':''}">
            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/></svg>
            <span class="sb-label">Membres</span><span class="sb-tooltip">Membres</span>
        </a>
        <a href="${ctx}/equipes" class="sb-link ${currentPath.endsWith('/equipes') ? 'active':''}">
            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 20h9"/><path d="M16.5 3.5a2.121 2.121 0 0 1 3 3L7 19l-4 1 1-4L16.5 3.5z"/></svg>
            <span class="sb-label">Equipes</span><span class="sb-tooltip">Equipes</span>
        </a>
        <a href="${ctx}/roles" class="sb-link ${currentPath.endsWith('/roles') ? 'active':''}">
            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/></svg>
            <span class="sb-label">Roles &amp; Mandats</span><span class="sb-tooltip">Roles</span>
        </a>
        <a href="${ctx}/adhesion" class="sb-link ${currentPath.endsWith('/adhesion') ? 'active':''}">
            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><line x1="19" y1="8" x2="19" y2="14"/><line x1="22" y1="11" x2="16" y2="11"/></svg>
            <span class="sb-label">Adhesions</span><span class="sb-tooltip">Adhesions</span>
        </a>
        </c:if>
        <div class="sb-section">Activites</div>
        <a href="${ctx}/publications" class="sb-link ${currentPath.endsWith('/publications') ? 'active':''}">
            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/></svg>
            <span class="sb-label">Publications</span><span class="sb-tooltip">Publications</span>
        </a>
        <a href="${ctx}/evenements" class="sb-link ${currentPath.endsWith('/evenements') ? 'active':''}">
            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polygon points="23 7 16 12 23 17 23 7"/><rect x="1" y="5" width="15" height="14" rx="2" ry="2"/></svg>
            <span class="sb-label">Evenements</span><span class="sb-tooltip">Evenements</span>
        </a>
        <c:if test="${sessionScope.membreConnecte.statut ne 'DOCTORANT' and sessionScope.membreConnecte.statut ne 'ASSOCIE'}">
        <a href="${ctx}/conventions" class="sb-link ${currentPath.endsWith('/conventions') ? 'active':''}">
            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/></svg>
            <span class="sb-label">Conventions</span><span class="sb-tooltip">Conventions</span>
        </a>
        <a href="${ctx}/pv" class="sb-link ${currentPath.endsWith('/pv') ? 'active':''}">
            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/><polyline points="14 2 14 8 20 8"/><line x1="16" y1="13" x2="8" y2="13"/><line x1="16" y1="17" x2="8" y2="17"/></svg>
            <span class="sb-label">Proces-verbaux</span><span class="sb-tooltip">PV</span>
        </a>
        <div class="sb-section">Ressources</div>
        <a href="${ctx}/materiel" class="sb-link ${currentPath.endsWith('/materiel') ? 'active':''}">
            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="2" y="3" width="20" height="14" rx="2" ry="2"/><line x1="8" y1="21" x2="16" y2="21"/><line x1="12" y1="17" x2="12" y2="21"/></svg>
            <span class="sb-label">Materiel</span><span class="sb-tooltip">Materiel</span>
        </a>
        <a href="${ctx}/besoins" class="sb-link ${currentPath.endsWith('/besoins') ? 'active':''}">
            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><line x1="8" y1="6" x2="21" y2="6"/><line x1="8" y1="12" x2="21" y2="12"/><line x1="8" y1="18" x2="21" y2="18"/><line x1="3" y1="6" x2="3.01" y2="6"/><line x1="3" y1="12" x2="3.01" y2="12"/><line x1="3" y1="18" x2="3.01" y2="18"/></svg>
            <span class="sb-label">Besoins</span><span class="sb-tooltip">Besoins</span>
        </a>
        <a href="${ctx}/documents" class="sb-link ${currentPath.endsWith('/documents') ? 'active':''}">
            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M22 19a2 2 0 0 1-2 2H4a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h5l2 3h9a2 2 0 0 1 2 2z"/></svg>
            <span class="sb-label">Documents</span><span class="sb-tooltip">Documents</span>
        </a>
        </c:if>
        <c:if test="${sessionScope.membreConnecte.statut ne 'DOCTORANT'}">
        <div class="sb-section">Communication</div>
        <a href="${ctx}/messages" class="sb-link ${currentPath.endsWith('/messages') ? 'active':''}">
            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"/></svg>
            <span class="sb-label">Messages</span><span class="sb-tooltip">Messages</span>
        </a>
        </c:if>
        <c:if test="${sessionScope.membreConnecte.statut ne 'DOCTORANT' and sessionScope.membreConnecte.statut ne 'ASSOCIE'}">
        <a href="${ctx}/rapport" class="sb-link ${currentPath.endsWith('/rapport') ? 'active':''}">
            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><line x1="18" y1="20" x2="18" y2="10"/><line x1="12" y1="20" x2="12" y2="4"/><line x1="6" y1="20" x2="6" y2="14"/></svg>
            <span class="sb-label">Rapport annuel</span><span class="sb-tooltip">Rapport</span>
        </a>
        </c:if>
    </nav>
    <div class="sidebar-footer">
        <a href="${ctx}/public" target="_blank" class="sb-link">
            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><line x1="2" y1="12" x2="22" y2="12"/><path d="M12 2a15.3 15.3 0 0 1 4 10 15.3 15.3 0 0 1-4 10 15.3 15.3 0 0 1-4-10 15.3 15.3 0 0 1 4-10z"/></svg>
            <span class="sb-label">Site public</span><span class="sb-tooltip">Site public</span>
        </a>
    </div>
</aside>
</c:if>

<script>
(function(){
    var sidebar=document.getElementById('sidebar');
    var toggle=document.getElementById('sidebarToggle');
    var body=document.body;
    var KEY='lias-sb-collapsed';
    if(sidebar&&window.innerWidth>900&&localStorage.getItem(KEY)==='1'){
        sidebar.classList.add('collapsed'); body.classList.add('sidebar-collapsed');
    }
    if(toggle) toggle.addEventListener('click',function(){
        if(!sidebar) return;
        if(window.innerWidth<=900){ sidebar.classList.toggle('mobile-open'); }
        else{
            var c=sidebar.classList.toggle('collapsed');
            body.classList.toggle('sidebar-collapsed',c);
            localStorage.setItem(KEY,c?'1':'0');
        }
    });
    function setupDD(btnId,ddId){
        var btn=document.getElementById(btnId);
        var dd=document.getElementById(ddId);
        if(!btn||!dd) return;
        btn.addEventListener('click',function(e){
            e.stopPropagation();
            var open=dd.classList.contains('show');
            closeAll();
            if(!open){ dd.classList.add('show'); btn.classList.add('active'); }
        });
    }
    function closeAll(){
        document.querySelectorAll('.topbar-dropdown,.topbar-profile-dropdown').forEach(function(d){d.classList.remove('show');});
        document.querySelectorAll('.topbar-icon-btn').forEach(function(b){b.classList.remove('active');});
    }
    setupDD('messagesBtn','messagesDropdown');
    setupDD('notifsBtn','notifsDropdown');
    setupDD('profileBtn','profileDropdown');
    document.addEventListener('click',closeAll);
})();
</script>