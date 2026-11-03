<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c"  uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>LIAS — Tableau de bord</title>
    <%@ include file="/WEB-INF/views/includes/head_common.jsp" %>
    <style>
        /* ── Welcome Banner ── */
        .welcome-banner {
            background: linear-gradient(135deg, var(--blue) 0%, var(--blue2) 100%);
            border-radius: 16px; padding: 32px 36px;
            margin-bottom: 28px; color: white;
            display: flex; justify-content: space-between; align-items: center;
            flex-wrap: wrap; gap: 20px;
            position: relative; overflow: hidden;
            border: 1px solid rgba(255,255,255,0.25);
            box-shadow: 0 10px 30px rgba(0,144,220,0.4), inset 0 1px 0 rgba(255,255,255,0.25);
        }
        .welcome-banner::before {
            content: '';
            position: absolute; top: -40px; right: -40px;
            width: 240px; height: 240px;
            background: radial-gradient(circle, rgba(255,255,255,0.18) 0%, transparent 70%);
        }
        .welcome-banner::after {
            content: '';
            position: absolute; bottom: -60px; left: 30%;
            width: 300px; height: 300px;
            background: radial-gradient(circle, rgba(255,255,255,0.03) 0%, transparent 70%);
        }
        .wb-left { position: relative; z-index: 1; }
        .wb-greeting { font-size: 11px; font-weight: 700; color: rgba(255,255,255,0.45); text-transform: uppercase; letter-spacing: 1.5px; margin-bottom: 6px; }
        .wb-name     { font-size: 28px; font-weight: 900; color: #fff; margin-bottom: 6px; line-height: 1.2; }
        .wb-subtitle { font-size: 13px; color: rgba(255,255,255,0.55); }
        .wb-right    { position: relative; z-index: 1; }
        .wb-badge {
            background: rgba(255,255,255,0.1);
            border: 1px solid rgba(255,255,255,0.15);
            padding: 8px 20px; border-radius: 8px;
            font-size: 12px; font-weight: 800; color: rgba(255,255,255,0.85);
            letter-spacing: 1.5px; text-transform: uppercase;
        }

        /* ── About Section ── */
        .about-section {
            background: var(--surface); border: 1px solid var(--border);
            border-radius: 14px; padding: 24px 28px; margin-bottom: 24px;
            box-shadow: var(--shadow-sm);
        }
        .about-header {
            display: flex; align-items: center; gap: 12px; margin-bottom: 14px;
        }
        .about-header-icon {
            width: 40px; height: 40px; border-radius: 10px;
            background: var(--blue-light); color: var(--blue);
            display: flex; align-items: center; justify-content: center;
            flex-shrink: 0;
        }
        .about-header h2 { font-size: 16px; font-weight: 800; color: var(--text-primary); }
        .about-header p  { font-size: 12px; color: var(--text-muted); margin-top: 1px; }
        .about-body p    { font-size: 13px; color: var(--text-secondary); line-height: 1.8; margin-bottom: 10px; }
        .about-body p:last-of-type { margin-bottom: 0; }
        .about-tags { display: flex; flex-wrap: wrap; gap: 6px; margin-top: 16px; }
        .about-tag {
            background: var(--surface-2); border: 1px solid var(--border);
            color: var(--text-secondary);
            padding: 4px 12px; border-radius: 20px;
            font-size: 11px; font-weight: 600; letter-spacing: 0.3px;
        }

        /* ── Two-column layout ── */
        .dash-grid {
            display: grid; grid-template-columns: 1fr 360px; gap: 20px;
        }
        @media (max-width: 1100px) { .dash-grid { grid-template-columns: 1fr; } }

        /* ── Teams grid ── */
        .teams-grid {
            display: grid; grid-template-columns: repeat(auto-fill, minmax(220px,1fr));
            gap: 14px;
        }
        .team-card {
            background: var(--surface); border: 1px solid var(--border);
            border-radius: 12px; padding: 18px;
            box-shadow: var(--shadow-sm);
            transition: transform 0.15s, box-shadow 0.15s;
        }
        .team-card:hover { transform: translateY(-2px); box-shadow: var(--shadow); }
        .team-card-header {
            display: flex; align-items: center; gap: 10px;
            margin-bottom: 14px; padding-bottom: 12px;
            border-bottom: 1px solid var(--border);
        }
        .team-card-icon {
            width: 36px; height: 36px; border-radius: 8px;
            background: var(--blue-light); color: var(--blue);
            display: flex; align-items: center; justify-content: center;
            flex-shrink: 0;
        }
        .team-card-name { font-size: 13px; font-weight: 700; color: var(--text-primary); line-height: 1.3; }
        .team-card-count { font-size: 11px; color: var(--text-muted); margin-top: 1px; }
        .member-chips { display: flex; flex-wrap: wrap; gap: 5px; }
        .member-chip  {
            display: flex; align-items: center; gap: 6px;
            background: var(--surface-2); border: 1px solid var(--border);
            border-radius: 20px; padding: 3px 10px 3px 4px;
        }
        .member-chip-av {
            width: 20px; height: 20px; border-radius: 50%;
            background: linear-gradient(135deg, var(--blue), #0f1e36);
            display: flex; align-items: center; justify-content: center;
            font-size: 8px; font-weight: 800; color: #fff; flex-shrink: 0;
            overflow: hidden;
        }
        .member-chip-av img { width: 100%; height: 100%; object-fit: cover; }
        .member-chip-name { font-size: 11px; color: var(--text-secondary); font-weight: 500; }
        .no-members { font-size: 12px; color: var(--text-muted); font-style: italic; }

        /* ── Right sidebar widgets ── */
        .widget {
            background: var(--surface); border: 1px solid var(--border);
            border-radius: 12px; overflow: hidden;
            box-shadow: var(--shadow-sm); margin-bottom: 16px;
        }
        .widget-header {
            padding: 14px 18px; border-bottom: 1px solid var(--border);
            display: flex; align-items: center; gap: 10px;
        }
        .widget-header svg { color: var(--blue); flex-shrink: 0; }
        .widget-header h3 { font-size: 13px; font-weight: 700; color: var(--text-primary); flex: 1; }
        .widget-header a  { font-size: 11px; font-weight: 600; color: var(--blue); text-decoration: none; }
        .widget-body { padding: 4px 0; }
        .widget-item {
            display: flex; align-items: center; gap: 12px;
            padding: 10px 18px; border-bottom: 1px solid var(--border);
            text-decoration: none; transition: background 0.12s;
        }
        .widget-item:last-child { border-bottom: none; }
        .widget-item:hover { background: var(--bg); }
        .widget-item-icon {
            width: 32px; height: 32px; border-radius: 8px;
            display: flex; align-items: center; justify-content: center;
            flex-shrink: 0;
        }
        .widget-item-icon.blue   { background: var(--blue-light);  color: var(--blue); }
        .widget-item-icon.green  { background: var(--green-bg);    color: var(--green); }
        .widget-item-icon.amber  { background: var(--amber-bg);    color: var(--amber); }
        .widget-item-icon.purple { background: var(--purple-bg);   color: var(--purple); }
        .widget-item-body { flex: 1; min-width: 0; }
        .widget-item-title { font-size: 13px; font-weight: 600; color: var(--text-primary); white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
        .widget-item-sub   { font-size: 11px; color: var(--text-muted); margin-top: 1px; }
        .widget-empty { padding: 20px 18px; text-align: center; font-size: 12px; color: var(--text-muted); }

        /* Quick actions */
        .quick-actions { display: grid; grid-template-columns: 1fr 1fr; gap: 8px; padding: 14px; }
        .quick-action {
            display: flex; flex-direction: column; align-items: center; gap: 8px;
            padding: 14px 10px; border-radius: 10px;
            background: var(--bg); border: 1px solid var(--border);
            text-decoration: none; transition: var(--t); cursor: pointer;
        }
        .quick-action:hover { background: var(--blue-light); border-color: rgba(30,111,217,0.2); }
        .quick-action:hover svg { color: var(--blue); }
        .quick-action svg { color: var(--text-muted); }
        .quick-action span { font-size: 11px; font-weight: 600; color: var(--text-secondary); text-align: center; line-height: 1.3; }
    </style>
</head>
<body>
<%@ include file="/WEB-INF/views/includes/navbar.jsp" %>
<div class="main-content">

    <!-- Welcome Banner -->
    <div class="welcome-banner">
        <div class="wb-left">
            <div class="wb-greeting">Bienvenue</div>
            <div class="wb-name">${sessionScope.membreConnecte.nomComplet}</div>
            <div class="wb-subtitle">Laboratoire d'Intelligence Artificielle et Syst&egrave;mes &mdash; FSBM Casablanca</div>
        </div>
        <div class="wb-right">
            <div class="wb-badge">${not empty sessionScope.membreConnecte.roleActuel ? sessionScope.membreConnecte.roleActuel : sessionScope.membreConnecte.statut}</div>
        </div>
    </div>

    <!-- Stats -->
    <div class="stats-grid">
        <a href="${pageContext.request.contextPath}/membres" class="stat-card blue" style="text-decoration:none;">
            <div class="stat-card-top">
                <div>
                    <div class="stat-number">${totalMembres != null ? totalMembres : 0}</div>
                    <div class="stat-label">Membres actifs</div>
                </div>
                <div class="stat-card-icon blue">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/></svg>
                </div>
            </div>
        </a>
        <a href="${pageContext.request.contextPath}/publications" class="stat-card green" style="text-decoration:none;">
            <div class="stat-card-top">
                <div>
                    <div class="stat-number">${totalPublications != null ? totalPublications : 0}</div>
                    <div class="stat-label">Publications</div>
                </div>
                <div class="stat-card-icon green">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/></svg>
                </div>
            </div>
        </a>
        <a href="${pageContext.request.contextPath}/evenements" class="stat-card amber" style="text-decoration:none;">
            <div class="stat-card-top">
                <div>
                    <div class="stat-number">${totalEvenements != null ? totalEvenements : 0}</div>
                    <div class="stat-label">Événements</div>
                </div>
                <div class="stat-card-icon amber">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polygon points="23 7 16 12 23 17 23 7"/><rect x="1" y="5" width="15" height="14" rx="2" ry="2"/></svg>
                </div>
            </div>
        </a>
        <a href="${pageContext.request.contextPath}/equipes" class="stat-card purple" style="text-decoration:none;">
            <div class="stat-card-top">
                <div>
                    <div class="stat-number">${totalEquipes != null ? totalEquipes : 0}</div>
                    <div class="stat-label">Équipes</div>
                </div>
                <div class="stat-card-icon purple">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="5" r="3"/><path d="M12 8v13M9 10h6"/></svg>
                </div>
            </div>
        </a>
    </div>

    <!-- Main grid -->
    <div class="dash-grid">
        <!-- LEFT -->
        <div>
            <!-- About -->
            <div class="about-section">
                <div class="about-header">
                    <div class="about-header-icon">
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><line x1="12" y1="8" x2="12" y2="12"/><line x1="12" y1="16" x2="12.01" y2="16"/></svg>
                    </div>
                    <div>
                        <h2>Laboratoire LIAS</h2>
                        <p>Laboratoire d'Intelligence Artificielle et Syst&egrave;mes</p>
                    </div>
                </div>
                <div class="about-body">
                    <p>Le <strong>Laboratoire d'Intelligence Artificielle et Syst&egrave;mes (LIAS)</strong> est une unit&eacute; de recherche affili&eacute;e &agrave; la Facult&eacute; des Sciences Ben M'Sik (FSBM) de l'Universit&eacute; Hassan II de Casablanca.</p>
                    <p>Le LIAS regroupe des chercheurs permanents, associ&eacute;s et doctorants travaillant sur des th&eacute;matiques de pointe en intelligence artificielle, traitement des donn&eacute;es massives, machine learning et syst&egrave;mes distribu&eacute;s.</p>
                </div>
                <div class="about-tags">
                    <span class="about-tag">Intelligence Artificielle</span>
                    <span class="about-tag">Big Data</span>
                    <span class="about-tag">Machine Learning</span>
                    <span class="about-tag">Syst&egrave;mes Distribu&eacute;s</span>
                    <span class="about-tag">Deep Learning</span>
                    <span class="about-tag">Data Science</span>
                </div>
            </div>

            <!-- Teams -->
            <div class="section-title">
                <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/></svg>
                Équipes de recherche
            </div>
            <div class="teams-grid">
                <c:choose>
                    <c:when test="${not empty equipes}">
                        <c:forEach var="equipe" items="${equipes}">
                        <div class="team-card">
                            <div class="team-card-header">
                                <div class="team-card-icon">
                                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 20h9"/><path d="M16.5 3.5a2.121 2.121 0 0 1 3 3L7 19l-4 1 1-4L16.5 3.5z"/></svg>
                                </div>
                                <div>
                                    <div class="team-card-name">${equipe.nom}</div>
                                    <div class="team-card-count">
                                        ${not empty equipe.membres ? equipe.membres.size() : 0} membre(s)
                                    </div>
                                </div>
                            </div>
                            <div class="member-chips">
                                <c:choose>
                                    <c:when test="${not empty equipe.membres}">
                                        <c:forEach var="m" items="${equipe.membres}" end="5">
                                        <div class="member-chip">
                                            <div class="member-chip-av">
                                                <c:choose>
                                                    <c:when test="${not empty m.photoUrl}"><img src="${m.photoUrl}" alt=""/></c:when>
                                                    <c:otherwise>${fn:substring(m.prenom,0,1)}${fn:substring(m.nom,0,1)}</c:otherwise>
                                                </c:choose>
                                            </div>
                                            <span class="member-chip-name">${m.prenom} ${fn:substring(m.nom,0,1)}.</span>
                                        </div>
                                        </c:forEach>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="no-members">Aucun membre assign&eacute;</span>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <div style="grid-column:1/-1;">
                            <div class="empty-state">
                                <svg width="40" height="40" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/></svg>
                                <p>Aucune &eacute;quipe enregistr&eacute;e</p>
                            </div>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>

        <!-- RIGHT SIDEBAR -->
        <div>
            <!-- Quick actions -->
            <div class="widget">
                <div class="widget-header">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polygon points="13 2 3 14 12 14 11 22 21 10 12 10 13 2"/></svg>
                    <h3>Actions rapides</h3>
                </div>
                <div class="quick-actions">
                    <a href="${ctx}/publications?action=new" class="quick-action">
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/></svg>
                        <span>Nouvelle publication</span>
                    </a>
                    <a href="${ctx}/evenements?action=new" class="quick-action">
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="4" width="18" height="18" rx="2" ry="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/></svg>
                        <span>Nouvel &eacute;v&eacute;nement</span>
                    </a>
                    <a href="${ctx}/membres?action=new" class="quick-action">
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><line x1="19" y1="8" x2="19" y2="14"/><line x1="22" y1="11" x2="16" y2="11"/></svg>
                        <span>Ajouter membre</span>
                    </a>
                    <a href="${ctx}/adhesion" class="quick-action">
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/><polyline points="14 2 14 8 20 8"/></svg>
                        <span>Adh&eacute;sions</span>
                    </a>
                </div>
            </div>

            <!-- Recent publications -->
            <div class="widget">
                <div class="widget-header">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/></svg>
                    <h3>Publications r&eacute;centes</h3>
                    <a href="${ctx}/publications">Voir tout</a>
                </div>
                <div class="widget-body">
                    <c:choose>
                        <c:when test="${not empty recentPublications}">
                            <c:forEach var="pub" items="${recentPublications}" end="4">
                            <a href="${ctx}/publications" class="widget-item">
                                <div class="widget-item-icon green">
                                    <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/></svg>
                                </div>
                                <div class="widget-item-body">
                                    <div class="widget-item-title">${pub.titre}</div>
                                    <div class="widget-item-sub">${pub.annee} &mdash; ${pub.auteurPrincipalNom}</div>
                                </div>
                            </a>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <div class="widget-empty">Aucune publication.</div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>

            <!-- Upcoming events -->
            <div class="widget">
                <div class="widget-header">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="4" width="18" height="18" rx="2" ry="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/></svg>
                    <h3>Prochains &eacute;v&eacute;nements</h3>
                    <a href="${ctx}/evenements">Voir tout</a>
                </div>
                <div class="widget-body">
                    <c:choose>
                        <c:when test="${not empty prochainEvenements}">
                            <c:forEach var="ev" items="${prochainEvenements}" end="4">
                            <a href="${ctx}/evenements" class="widget-item">
                                <div class="widget-item-icon amber">
                                    <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polygon points="23 7 16 12 23 17 23 7"/><rect x="1" y="5" width="15" height="14" rx="2" ry="2"/></svg>
                                </div>
                                <div class="widget-item-body">
                                    <div class="widget-item-title">${ev.titre}</div>
                                    <div class="widget-item-sub">${ev.type} &mdash; ${ev.lieu}</div>
                                </div>
                            </a>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <div class="widget-empty">Aucun &eacute;v&eacute;nement &agrave; venir.</div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>

</div>

<footer class="lias-footer">
    <div class="footer-inner">
        <div class="footer-copy">
            &copy; 2025-2026 Laboratoire LIAS &mdash; Facult&eacute; des Sciences Ben M'Sik &mdash; Universit&eacute; Hassan II de Casablanca
        </div>
    </div>
</footer>

</body>
</html>