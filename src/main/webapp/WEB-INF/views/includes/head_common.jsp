<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %><meta charset="UTF-8">
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<style>
    /* ═══════════════════════════════════════════
       LIAS — Design System Dark IA
    ═══════════════════════════════════════════ */
    * { margin:0; padding:0; box-sizing:border-box; }

    body {
        font-family: 'Segoe UI', system-ui, sans-serif;
        background: #0a0e1a;
        color: #e0e6f0;
        min-height: 100vh;
    }

    /* ── Navbar ── */
    .navbar {
        background: rgba(10,14,26,0.95);
        backdrop-filter: blur(12px);
        border-bottom: 1px solid rgba(255,255,255,0.06);
        padding: 0 32px;
        height: 58px;
        display: flex;
        align-items: center;
        position: sticky;
        top: 0;
        z-index: 1000;
    }
    .navbar-brand {
        font-size: 17px;
        font-weight: 800;
        color: white;
        text-decoration: none;
        letter-spacing: 1px;
        margin-right: 32px;
        white-space: nowrap;
    }
    .navbar-nav {
        display: flex;
        gap: 4px;
        flex: 1;
        flex-wrap: wrap;
    }
    .navbar-nav a {
        color: rgba(255,255,255,0.5);
        text-decoration: none;
        font-size: 13px;
        padding: 6px 12px;
        border-radius: 8px;
        transition: all 0.2s;
        white-space: nowrap;
    }
    .navbar-nav a:hover,
    .navbar-nav a.active {
        color: white;
        background: rgba(52,152,219,0.15);
    }
    .navbar-user {
        display: flex;
        align-items: center;
        gap: 12px;
        font-size: 12px;
        color: rgba(255,255,255,0.4);
        white-space: nowrap;
    }
    .btn-logout {
        background: rgba(231,76,60,0.15);
        border: 1px solid rgba(231,76,60,0.3);
        color: #e74c3c;
        padding: 6px 14px;
        border-radius: 8px;
        font-size: 12px;
        font-weight: 600;
        text-decoration: none;
        transition: all 0.2s;
    }
    .btn-logout:hover {
        background: rgba(231,76,60,0.25);
    }

    /* ── Main content ── */
    .main-content {
        max-width: 1300px;
        margin: 0 auto;
        padding: 32px;
    }

    /* ── Page header ── */
    .page-header {
        margin-bottom: 28px;
    }
    .page-header h2 {
        font-size: 22px;
        font-weight: 800;
        color: white;
        margin-bottom: 6px;
    }
    .page-header p {
        font-size: 13px;
        color: rgba(255,255,255,0.4);
    }
    .page-header p strong {
        color: #3498db;
    }

    /* ── Cards ── */
    .card {
        background: rgba(255,255,255,0.03);
        border: 1px solid rgba(255,255,255,0.07);
        border-radius: 16px;
        overflow: hidden;
        margin-bottom: 20px;
    }
    .card-header {
        padding: 18px 22px;
        border-bottom: 1px solid rgba(255,255,255,0.06);
    }
    .card-header h3 {
        font-size: 15px;
        font-weight: 700;
        color: rgba(255,255,255,0.85);
    }

    /* ── Table ── */
    table {
        width: 100%;
        border-collapse: collapse;
        font-size: 13px;
    }
    thead th {
        background: rgba(255,255,255,0.04);
        color: rgba(255,255,255,0.4);
        font-size: 11px;
        font-weight: 700;
        text-transform: uppercase;
        letter-spacing: 0.5px;
        padding: 12px 16px;
        text-align: left;
        border-bottom: 1px solid rgba(255,255,255,0.06);
    }
    tbody td {
        padding: 13px 16px;
        border-bottom: 1px solid rgba(255,255,255,0.04);
        color: rgba(255,255,255,0.75);
        vertical-align: middle;
    }
    tbody tr:hover td {
        background: rgba(52,152,219,0.04);
    }
    tbody tr:last-child td { border-bottom: none; }
    td strong { color: white; }

    /* ── Buttons ── */
    .btn {
        display: inline-flex;
        align-items: center;
        gap: 6px;
        padding: 8px 16px;
        border-radius: 8px;
        font-size: 13px;
        font-weight: 600;
        text-decoration: none;
        border: none;
        cursor: pointer;
        transition: all 0.2s;
    }
    .btn-primary {
        background: rgba(52,152,219,0.2);
        border: 1px solid rgba(52,152,219,0.3);
        color: #3498db;
    }
    .btn-primary:hover { background: rgba(52,152,219,0.3); }

    .btn-success {
        background: rgba(46,204,113,0.15);
        border: 1px solid rgba(46,204,113,0.3);
        color: #2ecc71;
    }
    .btn-success:hover { background: rgba(46,204,113,0.25); }

    .btn-warning {
        background: rgba(243,156,18,0.15);
        border: 1px solid rgba(243,156,18,0.3);
        color: #f39c12;
    }
    .btn-warning:hover { background: rgba(243,156,18,0.25); }

    .btn-danger {
        background: rgba(231,76,60,0.15);
        border: 1px solid rgba(231,76,60,0.3);
        color: #e74c3c;
    }
    .btn-danger:hover { background: rgba(231,76,60,0.25); }

    .btn-sm { padding: 5px 10px; font-size: 11px; }

    /* ── Alerts ── */
    .alert {
        padding: 12px 18px;
        border-radius: 10px;
        font-size: 13px;
        margin-bottom: 20px;
        display: flex;
        align-items: center;
        gap: 8px;
    }
    .alert-success {
        background: rgba(46,204,113,0.1);
        border: 1px solid rgba(46,204,113,0.25);
        color: #2ecc71;
    }
    .alert-error {
        background: rgba(231,76,60,0.1);
        border: 1px solid rgba(231,76,60,0.25);
        color: #e74c3c;
    }

    /* ── Forms ── */
    .form-card {
        background: rgba(255,255,255,0.03);
        border: 1px solid rgba(255,255,255,0.07);
        border-radius: 16px;
        padding: 28px;
    }
    .form-group {
        margin-bottom: 18px;
    }
    .form-row {
        display: grid;
        grid-template-columns: 1fr 1fr;
        gap: 16px;
    }
    .form-group label {
        display: block;
        font-size: 11px;
        font-weight: 700;
        color: rgba(255,255,255,0.4);
        text-transform: uppercase;
        letter-spacing: 0.5px;
        margin-bottom: 8px;
    }
    .form-group input,
    .form-group select,
    .form-group textarea {
        width: 100%;
        background: rgba(255,255,255,0.05);
        border: 1px solid rgba(255,255,255,0.1);
        border-radius: 10px;
        padding: 10px 14px;
        font-size: 13px;
        color: white;
        outline: none;
        transition: border-color 0.2s;
        font-family: inherit;
    }
    .form-group input::placeholder,
    .form-group textarea::placeholder {
        color: rgba(255,255,255,0.2);
    }
    .form-group input:focus,
    .form-group select:focus,
    .form-group textarea:focus {
        border-color: rgba(52,152,219,0.5);
        background: rgba(52,152,219,0.05);
    }
    .form-group select option {
        background: #1a2035;
        color: white;
    }

    /* ── Stats grid (dashboard) ── */
    .stats-grid {
        display: grid;
        grid-template-columns: repeat(auto-fill, minmax(180px,1fr));
        gap: 14px;
        margin-bottom: 24px;
    }
    .stat-card {
        background: rgba(255,255,255,0.04);
        border: 1px solid rgba(255,255,255,0.07);
        border-radius: 14px;
        padding: 20px;
        display: flex;
        align-items: center;
        gap: 14px;
        position: relative;
        overflow: hidden;
    }
    .stat-card::before {
        content:'';
        position:absolute;
        top:0;left:0;right:0;
        height:3px;
        border-radius:14px 14px 0 0;
    }
    .stat-card.blue::before   { background:linear-gradient(90deg,#3498db,#2980b9); }
    .stat-card.green::before  { background:linear-gradient(90deg,#2ecc71,#27ae60); }
    .stat-card.orange::before { background:linear-gradient(90deg,#f39c12,#e67e22); }
    .stat-card.purple::before { background:linear-gradient(90deg,#9b59b6,#8e44ad); }
    .stat-icon { font-size:28px; }
    .stat-number { font-size:28px; font-weight:800; color:white; line-height:1; }
    .stat-label  { font-size:11px; color:rgba(255,255,255,0.4); margin-top:3px; }

    /* ── Modules grid ── */
    .modules-grid {
        display: grid;
        grid-template-columns: repeat(auto-fill,minmax(150px,1fr));
        gap: 12px;
    }
    .module-card {
        background: rgba(255,255,255,0.03);
        border: 1px solid rgba(255,255,255,0.07);
        border-radius: 14px;
        padding: 20px 14px;
        text-align: center;
        text-decoration: none;
        transition: all 0.2s;
        display: block;
    }
    .module-card:hover {
        background: rgba(52,152,219,0.1);
        border-color: rgba(52,152,219,0.3);
        transform: translateY(-2px);
    }
    .module-card.disabled { opacity:0.3; cursor:not-allowed; }
    .module-icon { font-size:26px; margin-bottom:8px; }
    .module-name { font-size:13px; font-weight:600; color:rgba(255,255,255,0.8); }
    .module-desc { font-size:11px; color:rgba(255,255,255,0.3); margin-top:3px; }

    /* ── Section title ── */
    .section-title {
        font-size:13px;
        font-weight:700;
        color:rgba(255,255,255,0.3);
        text-transform:uppercase;
        letter-spacing:1px;
        margin:24px 0 14px;
    }

    /* ── Scrollbar ── */
    ::-webkit-scrollbar { width:6px; height:6px; }
    ::-webkit-scrollbar-track { background:rgba(255,255,255,0.03); }
    ::-webkit-scrollbar-thumb { background:rgba(255,255,255,0.1); border-radius:3px; }
    ::-webkit-scrollbar-thumb:hover { background:rgba(255,255,255,0.2); }
</style>