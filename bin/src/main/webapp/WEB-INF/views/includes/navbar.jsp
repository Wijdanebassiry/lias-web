<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<nav class="navbar">
    <a href="${pageContext.request.contextPath}/dashboard" class="navbar-brand">LIAS</a>
    <div class="navbar-nav">
        <a href="${pageContext.request.contextPath}/dashboard">Accueil</a>
        <a href="${pageContext.request.contextPath}/membres">Membres</a>
        <a href="${pageContext.request.contextPath}/publications">Publications</a>
        <a href="${pageContext.request.contextPath}/evenements">Événements</a>
    </div>
    <div class="navbar-user">
        <span>${sessionScope.membreConnecte.nomComplet}</span>
        <a href="${pageContext.request.contextPath}/logout" class="btn-logout">Déconnexion</a>
    </div>
</nav>