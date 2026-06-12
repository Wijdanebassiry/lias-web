<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<style>
    * { margin: 0; padding: 0; box-sizing: border-box; }
    body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: #f4f6f9; color: #333; min-height: 100vh; }
    .navbar { background: #1a3a5c; color: white; padding: 0 24px; display: flex; align-items: center; justify-content: space-between; height: 60px; box-shadow: 0 2px 8px rgba(0,0,0,0.2); position: sticky; top: 0; z-index: 100; }
    .navbar-brand { font-size: 20px; font-weight: 800; letter-spacing: 2px; color: white; text-decoration: none; }
    .navbar-nav { display: flex; gap: 4px; align-items: center; }
    .navbar-nav a { color: rgba(255,255,255,0.85); text-decoration: none; padding: 8px 14px; border-radius: 6px; font-size: 13px; font-weight: 500; transition: background 0.2s; }
    .navbar-nav a:hover, .navbar-nav a.active { background: rgba(255,255,255,0.15); color: white; }
    .navbar-user { display: flex; align-items: center; gap: 12px; font-size: 13px; color: rgba(255,255,255,0.85); }
    .btn-logout { background: rgba(255,255,255,0.15); color: white; border: 1px solid rgba(255,255,255,0.3); padding: 6px 12px; border-radius: 6px; cursor: pointer; font-size: 12px; text-decoration: none; transition: background 0.2s; }
    .btn-logout:hover { background: rgba(255,255,255,0.25); }
    .main-content { max-width: 1200px; margin: 0 auto; padding: 32px 24px; }
    .page-header { margin-bottom: 28px; }
    .page-header h2 { font-size: 26px; color: #1a3a5c; font-weight: 700; }
    .page-header p { color: #666; margin-top: 4px; font-size: 14px; }
    .badge-role { background: #1a3a5c; color: white; padding: 2px 8px; border-radius: 4px; font-size: 11px; font-weight: 600; }
    .stats-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 20px; margin-bottom: 36px; }
    .stat-card { background: white; border-radius: 12px; padding: 24px; display: flex; align-items: center; gap: 16px; box-shadow: 0 2px 12px rgba(0,0,0,0.06); border-left: 4px solid transparent; }
    .stat-card.blue { border-left-color: #1a3a5c; }
    .stat-card.green { border-left-color: #27ae60; }
    .stat-card.orange { border-left-color: #e67e22; }
    .stat-card.purple { border-left-color: #8e44ad; }
    .stat-icon { font-size: 32px; }
    .stat-info { display: flex; flex-direction: column; }
    .stat-number { font-size: 32px; font-weight: 800; color: #1a3a5c; line-height: 1; }
    .stat-label { font-size: 13px; color: #888; margin-top: 4px; }
    .section-title { font-size: 18px; color: #1a3a5c; margin-bottom: 16px; font-weight: 600; }
    .modules-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(180px, 1fr)); gap: 16px; }
    .module-card { background: white; border-radius: 12px; padding: 24px 20px; text-align: center; text-decoration: none; color: #333; box-shadow: 0 2px 12px rgba(0,0,0,0.06); transition: transform 0.2s, box-shadow 0.2s; border: 2px solid transparent; }
    .module-card:hover:not(.disabled) { transform: translateY(-4px); box-shadow: 0 8px 24px rgba(26,58,92,0.15); border-color: #1a3a5c; }
    .module-card.disabled { opacity: 0.45; cursor: not-allowed; }
    .module-icon { font-size: 36px; margin-bottom: 10px; }
    .module-name { font-weight: 700; font-size: 14px; margin-bottom: 4px; }
    .module-desc { font-size: 12px; color: #999; }
    .card { background: white; border-radius: 12px; box-shadow: 0 2px 12px rgba(0,0,0,0.06); overflow: hidden; }
    .card-header { padding: 20px 24px; border-bottom: 1px solid #f0f0f0; display: flex; align-items: center; justify-content: space-between; }
    .card-header h3 { font-size: 16px; color: #1a3a5c; font-weight: 700; }
    table { width: 100%; border-collapse: collapse; }
    th { background: #f8fafc; padding: 12px 16px; text-align: left; font-size: 12px; font-weight: 600; color: #666; text-transform: uppercase; letter-spacing: 0.5px; border-bottom: 1px solid #e8e8e8; }
    td { padding: 14px 16px; font-size: 13px; border-bottom: 1px solid #f5f5f5; }
    tr:last-child td { border-bottom: none; }
    tr:hover td { background: #fafbfc; }
    .badge { display: inline-block; padding: 3px 10px; border-radius: 20px; font-size: 11px; font-weight: 600; text-transform: uppercase; }
    .badge-PERMANENT { background: #e8f5e9; color: #27ae60; }
    .badge-ASSOCIE { background: #e3f2fd; color: #1565c0; }
    .badge-DOCTORANT { background: #fff3e0; color: #e65100; }
    .badge-RETRAITE { background: #f3e5f5; color: #6a1b9a; }
    .badge-ANCIEN { background: #fafafa; color: #999; }
    .btn { display: inline-block; padding: 8px 16px; border-radius: 7px; font-size: 13px; font-weight: 600; text-decoration: none; cursor: pointer; border: none; transition: background 0.2s; }
    .btn-primary { background: #1a3a5c; color: white; }
    .btn-primary:hover { background: #2c5364; }
    .btn-warning { background: #f39c12; color: white; }
    .btn-warning:hover { background: #d68910; }
    .btn-danger { background: #e74c3c; color: white; }
    .btn-danger:hover { background: #c0392b; }
    .btn-success { background: #27ae60; color: white; }
    .btn-success:hover { background: #1e8449; }
    .btn-sm { padding: 5px 10px; font-size: 12px; }
    .form-card { background: white; border-radius: 12px; padding: 32px; box-shadow: 0 2px 12px rgba(0,0,0,0.06); max-width: 640px; }
    .form-group { margin-bottom: 20px; }
    .form-group label { display: block; font-size: 13px; font-weight: 600; color: #444; margin-bottom: 6px; }
    .form-group input, .form-group select, .form-group textarea { width: 100%; padding: 10px 14px; border: 2px solid #e0e0e0; border-radius: 8px; font-size: 13px; transition: border-color 0.2s; outline: none; font-family: inherit; }
    .form-group input:focus, .form-group select:focus, .form-group textarea:focus { border-color: #1a3a5c; }
    .form-row { display: grid; grid-template-columns: 1fr 1fr; gap: 16px; }
    .alert { padding: 12px 16px; border-radius: 8px; margin-bottom: 20px; font-size: 13px; }
    .alert-success { background: #e8f5e9; color: #27ae60; border: 1px solid #c8e6c9; }
    .alert-error { background: #fde8e8; color: #c0392b; border: 1px solid #f5c6cb; }
</style>