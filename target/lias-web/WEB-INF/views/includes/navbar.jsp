<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<nav class="navbar">
    <a href="${pageContext.request.contextPath}/dashboard" class="navbar-brand">🔬 LIAS</a>
    <div class="navbar-nav">
        <a href="${pageContext.request.contextPath}/dashboard"
           class="${pageContext.request.servletPath.contains('dashboard') ? 'active' : ''}">Accueil</a>
        <a href="${pageContext.request.contextPath}/membres"
           class="${pageContext.request.servletPath.contains('membre') ? 'active' : ''}">Membres</a>
        <a href="${pageContext.request.contextPath}/publications"
           class="${pageContext.request.servletPath.contains('publication') ? 'active' : ''}">Publications</a>
        <a href="${pageContext.request.contextPath}/evenements"
           class="${pageContext.request.servletPath.contains('evenement') ? 'active' : ''}">Événements</a>
    </div>
    <div class="navbar-user">
        <span style="font-size:12px;">👤 ${sessionScope.membreConnecte.nomComplet}</span>
        <a href="${pageContext.request.contextPath}/logout" class="btn-logout">Déconnexion</a>
    </div>
</nav>
