<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>LIAS — Connexion</title>
    <style>
        * { margin:0; padding:0; box-sizing:border-box; }
        body {
            font-family: 'Segoe UI', sans-serif;
            background: #0a0e1a;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            position: relative;
            overflow: hidden;
        }

        canvas {
            position: fixed;
            top:0; left:0;
            width:100%; height:100%;
            z-index: 0;
        }

        .login-box {
            position: relative;
            z-index: 10;
            background: rgba(255,255,255,0.04);
            backdrop-filter: blur(20px);
            border: 1px solid rgba(255,255,255,0.1);
            border-radius: 20px;
            padding: 48px 44px;
            width: 100%;
            max-width: 420px;
        }

        .login-logo {
            text-align: center;
            margin-bottom: 32px;
        }
        .login-logo .icon { font-size: 48px; margin-bottom: 12px; }
        .login-logo h1 {
            font-size: 26px;
            font-weight: 800;
            color: white;
            letter-spacing: 2px;
        }
        .login-logo p {
            font-size: 12px;
            color: rgba(255,255,255,0.4);
            margin-top: 6px;
        }

        .form-group { margin-bottom: 18px; }
        .form-group label {
            display: block;
            font-size: 12px;
            font-weight: 600;
            color: rgba(255,255,255,0.5);
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin-bottom: 8px;
        }
        .form-group input {
            width: 100%;
            background: rgba(255,255,255,0.06);
            border: 1px solid rgba(255,255,255,0.1);
            border-radius: 10px;
            padding: 12px 16px;
            font-size: 14px;
            color: white;
            outline: none;
            transition: border-color 0.2s;
        }
        .form-group input::placeholder { color: rgba(255,255,255,0.25); }
        .form-group input:focus {
            border-color: rgba(52,152,219,0.6);
            background: rgba(52,152,219,0.06);
        }

        .btn-login {
            width: 100%;
            background: linear-gradient(135deg, #3498db, #1abc9c);
            color: white;
            border: none;
            border-radius: 10px;
            padding: 14px;
            font-size: 15px;
            font-weight: 700;
            cursor: pointer;
            margin-top: 8px;
            transition: opacity 0.2s, transform 0.1s;
            letter-spacing: 0.5px;
        }
        .btn-login:hover { opacity: 0.9; transform: translateY(-1px); }
        .btn-login:active { transform: translateY(0); }

        .alert-error {
            background: rgba(231,76,60,0.15);
            border: 1px solid rgba(231,76,60,0.3);
            border-radius: 10px;
            padding: 12px 16px;
            color: #e74c3c;
            font-size: 13px;
            margin-bottom: 20px;
        }
        .alert-success {
            background: rgba(46,204,113,0.15);
            border: 1px solid rgba(46,204,113,0.3);
            border-radius: 10px;
            padding: 12px 16px;
            color: #2ecc71;
            font-size: 13px;
            margin-bottom: 20px;
        }

        .login-footer {
            text-align: center;
            margin-top: 24px;
            font-size: 12px;
            color: rgba(255,255,255,0.25);
        }
        .login-footer a {
            color: rgba(52,152,219,0.7);
            text-decoration: none;
        }

        .security-badge {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 6px;
            margin-top: 20px;
            font-size: 11px;
            color: rgba(255,255,255,0.2);
        }
    </style>
</head>
<body>

<canvas id="bg"></canvas>

<div class="login-box">
    <div class="login-logo">
        <div class="icon">🔬</div>
        <h1>LIAS</h1>
        <p>Laboratoire d'Intelligence Artificielle et Syst&egrave;mes</p>
        <p style="margin-top:2px;">FSBM &mdash; Universit&eacute; Hassan II, Casablanca</p>
    </div>

    <c:if test="${not empty error}">
        <div class="alert-error">⚠ ${error}</div>
    </c:if>
    <c:if test="${param.success == 'deconnecte'}">
        <div class="alert-success">✔ Vous avez &eacute;t&eacute; d&eacute;connect&eacute; avec succ&egrave;s.</div>
    </c:if>
    <c:if test="${param.error == 'session_expiree'}">
        <div class="alert-error">⏱ Session expir&eacute;e. Veuillez vous reconnecter.</div>
    </c:if>
    <c:if test="${param.error == 'acces_refuse'}">
        <div class="alert-error">🔒 Acc&egrave;s refus&eacute; — droits insuffisants.</div>
    </c:if>

    <form method="post" action="${pageContext.request.contextPath}/login">
        <input type="hidden" name="csrfToken" value="${csrfToken}">

        <div class="form-group">
            <label>Adresse email</label>
            <input type="email" name="email" required
                   placeholder="votre@email.com" autocomplete="email">
        </div>

        <div class="form-group">
            <label>Mot de passe</label>
            <input type="password" name="password" required
                   placeholder="••••••••" autocomplete="current-password">
        </div>

        <button type="submit" class="btn-login">🔐 Se connecter</button>
    </form>

    <div class="login-footer">
        <a href="${pageContext.request.contextPath}/public">Consulter le site public →</a>
    </div>

    <div class="security-badge">
        🔒 Connexion s&eacute;curis&eacute;e — Session chiffr&eacute;e
    </div>
</div>

<script>
const canvas = document.getElementById('bg');
const ctx = canvas.getContext('2d');
function resize() { canvas.width = innerWidth; canvas.height = innerHeight; }
resize();
window.addEventListener('resize', resize);
const nodes = Array.from({length:50}, () => ({
    x: Math.random()*innerWidth,
    y: Math.random()*innerHeight,
    vx:(Math.random()-.5)*.3,
    vy:(Math.random()-.5)*.3,
    r: Math.random()*2+1
}));
function draw() {
    ctx.clearRect(0,0,canvas.width,canvas.height);
    nodes.forEach((a,i) => {
        nodes.slice(i+1).forEach(b => {
            const d = Math.hypot(a.x-b.x, a.y-b.y);
            if(d<150) {
                ctx.beginPath();
                ctx.moveTo(a.x,a.y);
                ctx.lineTo(b.x,b.y);
                ctx.strokeStyle=`rgba(52,152,219,${.1*(1-d/150)})`;
                ctx.lineWidth=.6;
                ctx.stroke();
            }
        });
        ctx.beginPath();
        ctx.arc(a.x,a.y,a.r,0,Math.PI*2);
        ctx.fillStyle='rgba(52,152,219,.4)';
        ctx.fill();
        a.x+=a.vx; a.y+=a.vy;
        if(a.x<0||a.x>canvas.width)  a.vx*=-1;
        if(a.y<0||a.y>canvas.height) a.vy*=-1;
    });
    requestAnimationFrame(draw);
}
draw();
</script>

</body>
</html>