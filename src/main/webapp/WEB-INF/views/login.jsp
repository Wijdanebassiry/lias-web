<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>LIAS — Connexion</title>
<style>
*,*::before,*::after{margin:0;padding:0;box-sizing:border-box;}
body{font-family:'Inter','Segoe UI',system-ui,-apple-system,sans-serif;background:#06101f;min-height:100vh;display:flex;align-items:stretch;overflow:hidden;}
.left-panel{flex:1;background:linear-gradient(160deg,#0d1f3c 0%,#0a1628 50%,#061020 100%);display:flex;flex-direction:column;justify-content:center;align-items:flex-start;padding:60px 64px;position:relative;overflow:hidden;}
.left-panel::before{content:'';position:absolute;inset:0;background-image:linear-gradient(rgba(30,111,217,0.06) 1px,transparent 1px),linear-gradient(90deg,rgba(30,111,217,0.06) 1px,transparent 1px);background-size:40px 40px;}
.left-panel::after{content:'';position:absolute;width:600px;height:600px;background:radial-gradient(circle,rgba(30,111,217,0.15) 0%,transparent 70%);top:50%;left:50%;transform:translate(-50%,-50%);pointer-events:none;}
.left-content{position:relative;z-index:1;max-width:420px;}
.lab-badge{display:inline-flex;align-items:center;gap:8px;background:rgba(30,111,217,0.15);border:1px solid rgba(30,111,217,0.3);border-radius:50px;padding:6px 14px;margin-bottom:32px;}
.lab-badge-dot{width:6px;height:6px;border-radius:50%;background:#1e6fd9;box-shadow:0 0 6px rgba(30,111,217,0.8);animation:pulse 2s ease-in-out infinite;}
@keyframes pulse{0%,100%{opacity:1;}50%{opacity:0.4;}}
.lab-badge span{font-size:11px;font-weight:700;color:rgba(255,255,255,0.6);text-transform:uppercase;letter-spacing:1px;}
.lp-title{font-size:44px;font-weight:900;color:#fff;line-height:1.1;letter-spacing:-1px;margin-bottom:8px;}
.lp-title span{color:#1e6fd9;}
.lp-subtitle{font-size:18px;font-weight:400;color:rgba(255,255,255,0.5);line-height:1.5;margin-bottom:48px;}
.features{display:flex;flex-direction:column;gap:20px;}
.feature{display:flex;align-items:flex-start;gap:14px;}
.feature-icon{width:36px;height:36px;border-radius:8px;background:rgba(30,111,217,0.15);border:1px solid rgba(30,111,217,0.2);display:flex;align-items:center;justify-content:center;flex-shrink:0;margin-top:2px;}
.feature-icon svg{color:#1e6fd9;}
.feature-text h4{font-size:14px;font-weight:700;color:rgba(255,255,255,0.85);margin-bottom:2px;}
.feature-text p{font-size:12px;color:rgba(255,255,255,0.4);line-height:1.5;}
.left-footer{position:absolute;bottom:32px;left:64px;font-size:11px;color:rgba(255,255,255,0.2);z-index:1;}
.right-panel{width:480px;flex-shrink:0;background:#ffffff;display:flex;flex-direction:column;justify-content:center;align-items:center;padding:60px 48px;}
.login-form-wrap{width:100%;max-width:340px;}
.login-logo{display:flex;align-items:center;gap:12px;margin-bottom:40px;}
.login-logo-icon{width:44px;height:44px;border-radius:10px;background:#0f1e36;display:flex;align-items:center;justify-content:center;}
.login-logo-icon svg{color:white;}
.login-logo-text h1{font-size:20px;font-weight:900;color:#0f172a;letter-spacing:0.5px;line-height:1.2;}
.login-logo-text p{font-size:11px;color:#94a3b8;margin-top:2px;line-height:1.3;}
.form-title{font-size:24px;font-weight:800;color:#0f172a;margin-bottom:6px;}
.form-subtitle{font-size:13px;color:#64748b;margin-bottom:32px;}
.alert{display:flex;align-items:center;gap:10px;padding:12px 14px;border-radius:8px;font-size:13px;margin-bottom:20px;border:1px solid;}
.alert svg{flex-shrink:0;}
.alert-error{background:#fef2f2;border-color:rgba(220,38,38,0.25);color:#991b1b;}
.alert-success{background:#ecfdf5;border-color:rgba(5,150,105,0.25);color:#065f46;}
.alert-warning{background:#fffbeb;border-color:rgba(217,119,6,0.25);color:#92400e;}
.f-group{margin-bottom:20px;}
.f-group label{display:block;font-size:12px;font-weight:700;color:#475569;text-transform:uppercase;letter-spacing:0.5px;margin-bottom:7px;}
.f-input-wrap{position:relative;}
.f-input-wrap svg{position:absolute;left:13px;top:50%;transform:translateY(-50%);color:#94a3b8;pointer-events:none;}
.f-group input{width:100%;background:#f8fafc;border:1.5px solid #e2e8f0;border-radius:8px;padding:11px 14px 11px 40px;font-size:14px;color:#0f172a;outline:none;transition:all 0.18s;font-family:inherit;}
.f-group input::placeholder{color:#cbd5e1;}
.f-group input:focus{border-color:#1e6fd9;background:#fff;box-shadow:0 0 0 3px rgba(30,111,217,0.1);}
.btn-login{width:100%;background:#1e6fd9;color:white;border:none;border-radius:8px;padding:13px 20px;font-size:14px;font-weight:700;cursor:pointer;font-family:inherit;transition:all 0.18s;display:flex;align-items:center;justify-content:center;gap:8px;box-shadow:0 2px 8px rgba(30,111,217,0.35);margin-top:8px;}
.btn-login:hover{background:#1659b8;box-shadow:0 4px 16px rgba(30,111,217,0.45);transform:translateY(-1px);}
.btn-login:active{transform:translateY(0);}
.form-footer{margin-top:28px;padding-top:20px;border-top:1px solid #f1f5f9;display:flex;align-items:center;justify-content:center;gap:6px;font-size:12px;color:#94a3b8;}
.form-footer a{color:#1e6fd9;text-decoration:none;font-weight:600;}
.form-footer a:hover{text-decoration:underline;}
.security-note{display:flex;align-items:center;gap:6px;font-size:11px;color:#94a3b8;margin-top:20px;justify-content:center;}
.security-note svg{color:#94a3b8;}
@media(max-width:900px){body{flex-direction:column;overflow:auto;}.left-panel{display:none;}.right-panel{width:100%;padding:40px 24px;min-height:100vh;}}
</style>
</head>
<body>
<div class="left-panel">
    <div class="left-content">
        <div class="lab-badge"><div class="lab-badge-dot"></div><span>Plateforme de recherche</span></div>
        <h1 class="lp-title">Laboratoire<br><span>LIAS</span></h1>
        <p class="lp-subtitle">Intelligence Artificielle &amp; Syst&egrave;mes<br>FSBM &mdash; Universit&eacute; Hassan II, Casablanca</p>
        <div class="features">
            <div class="feature">
                <div class="feature-icon"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/></svg></div>
                <div class="feature-text"><h4>Gestion des membres</h4><p>Cycle de vie complet, historisation automatique, mandats temporels</p></div>
            </div>
            <div class="feature">
                <div class="feature-icon"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/></svg></div>
                <div class="feature-text"><h4>Publications scientifiques</h4><p>Classement par auteur, ann&eacute;e et &eacute;quipe de recherche</p></div>
            </div>
            <div class="feature">
                <div class="feature-icon"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><line x1="18" y1="20" x2="18" y2="10"/><line x1="12" y1="20" x2="12" y2="4"/><line x1="6" y1="20" x2="6" y2="14"/></svg></div>
                <div class="feature-text"><h4>Rapport annuel automatique</h4><p>G&eacute;n&eacute;ration bas&eacute;e sur les activit&eacute;s enregistr&eacute;es</p></div>
            </div>
        </div>
    </div>
    <div class="left-footer">FSBM &mdash; Universit&eacute; Hassan II de Casablanca &mdash; 2025-2026</div>
</div>
<div class="right-panel">
    <div class="login-form-wrap">
        <div class="login-logo">
            <div class="login-logo-icon"><svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="white" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M9 3H5a2 2 0 0 0-2 2v4m6-6h10a2 2 0 0 1 2 2v4M9 3v18m0 0h10a2 2 0 0 0 2-2V9M9 21H5a2 2 0 0 1-2-2V9m0 0h18"/></svg></div>
            <div class="login-logo-text"><h1>LIAS</h1><p>Research Lab Platform</p></div>
        </div>
        <h2 class="form-title">Connexion</h2>
        <p class="form-subtitle">Connectez-vous &agrave; votre espace de gestion</p>
        <c:if test="${not empty error}"><div class="alert alert-error"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><line x1="15" y1="9" x2="9" y2="15"/><line x1="9" y1="9" x2="15" y2="15"/></svg>${error}</div></c:if>
        <c:if test="${param.success == 'deconnecte'}"><div class="alert alert-success"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="20 6 9 17 4 12"/></svg>Vous avez &eacute;t&eacute; d&eacute;connect&eacute; avec succ&egrave;s.</div></c:if>
        <c:if test="${param.error == 'session_expiree'}"><div class="alert alert-warning"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M10.29 3.86L1.82 18a2 2 0 0 0 1.71 3h16.94a2 2 0 0 0 1.71-3L13.71 3.86a2 2 0 0 0-3.42 0z"/><line x1="12" y1="9" x2="12" y2="13"/><line x1="12" y1="17" x2="12.01" y2="17"/></svg>Session expir&eacute;e. Veuillez vous reconnecter.</div></c:if>
        <c:if test="${param.error == 'acces_refuse'}"><div class="alert alert-error"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="11" width="18" height="11" rx="2" ry="2"/><path d="M7 11V7a5 5 0 0 1 10 0v4"/></svg>Acc&egrave;s refus&eacute; &mdash; droits insuffisants.</div></c:if>
        <form method="post" action="${pageContext.request.contextPath}/login">
            <input type="hidden" name="csrfToken" value="${csrfToken}">
            <div class="f-group">
                <label>Adresse e-mail</label>
                <div class="f-input-wrap">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"/><polyline points="22,6 12,13 2,6"/></svg>
                    <input type="email" name="email" required placeholder="votre@email.com" autocomplete="email">
                </div>
            </div>
            <div class="f-group">
                <label>Mot de passe</label>
                <div class="f-input-wrap">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="11" width="18" height="11" rx="2" ry="2"/><path d="M7 11V7a5 5 0 0 1 10 0v4"/></svg>
                    <input type="password" name="password" required placeholder="••••••••" autocomplete="current-password">
                </div>
            </div>
            <button type="submit" class="btn-login">
                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M15 3h4a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2h-4"/><polyline points="10 17 15 12 10 7"/><line x1="15" y1="12" x2="3" y2="12"/></svg>
                Se connecter
            </button>
        </form>
        <div class="form-footer">
            <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><line x1="2" y1="12" x2="22" y2="12"/><path d="M12 2a15.3 15.3 0 0 1 4 10 15.3 15.3 0 0 1-4 10 15.3 15.3 0 0 1-4-10 15.3 15.3 0 0 1 4-10z"/></svg>
            <a href="${pageContext.request.contextPath}/public">Consulter le site public</a>
        </div>
        <div class="security-note">
            <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/></svg>
            Connexion s&eacute;curis&eacute;e &mdash; Session chiffr&eacute;e
        </div>
    </div>
</div>
</body>
</html>