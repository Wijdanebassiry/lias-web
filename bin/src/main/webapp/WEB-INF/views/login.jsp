<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>LIAS — Connexion</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', sans-serif; background: linear-gradient(135deg, #0f2027, #203a43, #2c5364); min-height: 100vh; display: flex; align-items: center; justify-content: center; }
        .login-card { background: white; border-radius: 16px; padding: 48px 40px; width: 420px; box-shadow: 0 25px 60px rgba(0,0,0,0.4); }
        .logo-area { text-align: center; margin-bottom: 32px; }
        .logo-area .badge { display: inline-block; background: #1a3a5c; color: white; font-size: 28px; font-weight: 800; padding: 14px 20px; border-radius: 12px; letter-spacing: 2px; margin-bottom: 12px; }
        .logo-area h1 { font-size: 20px; color: #1a3a5c; font-weight: 700; }
        .logo-area p { font-size: 12px; color: #888; margin-top: 4px; }
        .form-group { margin-bottom: 20px; }
        label { display: block; font-size: 13px; font-weight: 600; color: #444; margin-bottom: 6px; }
        input[type="email"], input[type="password"] { width: 100%; padding: 12px 14px; border: 2px solid #e0e0e0; border-radius: 8px; font-size: 14px; transition: border-color 0.2s; outline: none; }
        input:focus { border-color: #1a3a5c; }
        .btn-login { width: 100%; padding: 14px; background: #1a3a5c; color: white; border: none; border-radius: 8px; font-size: 15px; font-weight: 600; cursor: pointer; transition: background 0.2s; margin-top: 8px; }
        .btn-login:hover { background: #2c5364; }
        .alert-error { background: #fde8e8; border: 1px solid #f5c6cb; color: #c0392b; padding: 10px 14px; border-radius: 8px; font-size: 13px; margin-bottom: 20px; }
        .footer-text { text-align: center; font-size: 11px; color: #bbb; margin-top: 24px; }
        .demo-info { background: #f0f7ff; border: 1px solid #b8d4f0; border-radius: 8px; padding: 10px 14px; font-size: 12px; color: #1a3a5c; margin-top: 16px; }
    </style>
</head>
<body>
<div class="login-card">
    <div class="logo-area">
        <div class="badge">LIAS</div>
        <h1>Laboratoire LIAS</h1>
        <p>Faculté des Sciences Ben M'Sik — Casablanca</p>
    </div>
    <% if (request.getAttribute("erreur") != null) { %>
        <div class="alert-error">⚠ ${erreur}</div>
    <% } %>
    <form method="post" action="${pageContext.request.contextPath}/login">
        <div class="form-group">
            <label for="email">Adresse email</label>
            <input type="email" id="email" name="email" placeholder="votre@email.ma" value="${param.email}" required>
        </div>
        <div class="form-group">
            <label for="password">Mot de passe</label>
            <input type="password" id="password" name="password" placeholder="••••••••" required>
        </div>
        <button type="submit" class="btn-login">Connexion →</button>
    </form>
    <div class="demo-info"><strong>Compte démo :</strong> admin@lias.ma / admin123</div>
    <p class="footer-text">Master Data Science & Big Data — 2025-2026</p>
</div>
</body>
</html>