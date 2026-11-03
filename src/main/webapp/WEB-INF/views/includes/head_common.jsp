<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<meta charset="UTF-8">
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<style>
:root {
    --sidebar-w:           248px;
    --sidebar-w-collapsed: 64px;
    --topbar-h:            60px;
    --navy:          #0A0A0A;
    --navy-dark:     #000000;
    --navy-light:    #1A1A1D;
    --blue:          #00AEEF;
    --blue2:         #0072FF;
    --blue-hover:    #33C6FF;
    --blue-light:    rgba(0,174,239,0.16);
    --bg: rgba(255,255,255,0.05);
    --surface:       rgba(255,255,255,0.07);
    --surface-2:     rgba(255,255,255,0.04);
    --border:        rgba(255,255,255,0.14);
    --border-dark:   rgba(255,255,255,0.24);
    --green:         #34D399;
    --green-bg:      rgba(52,211,153,0.16);
    --amber:         #FBBF24;
    --amber-bg:      rgba(251,191,36,0.16);
    --red:           #F87171;
    --red-bg:        rgba(248,113,113,0.16);
    --purple:        #A78BFA;
    --purple-bg:     rgba(167,139,250,0.16);
    --text-primary:  #F5F7FA;
    --text-secondary:rgba(245,247,250,0.68);
    --text-muted:    rgba(245,247,250,0.42);
    --shadow-sm:  0 2px 10px rgba(0,0,0,0.30);
    --shadow:     0 8px 24px rgba(0,0,0,0.35);
    --shadow-md:  0 14px 36px rgba(0,0,0,0.40);
    --r-sm: 6px; --r: 8px; --r-md: 12px; --r-lg: 16px;
    --t: all 0.18s cubic-bezier(0.4,0,0.2,1);
    --mono: 'SF Mono','Consolas','IBM Plex Mono',monospace;
    --blur: blur(22px);
}
*, *::before, *::after { margin:0; padding:0; box-sizing:border-box; }
html, body {
    font-family: 'Inter','Segoe UI',system-ui,-apple-system,sans-serif;
    background:
        radial-gradient(900px 700px at 8% -5%, rgba(0,174,239,0.32), transparent 60%),
        radial-gradient(1000px 800px at 100% 10%, rgba(0,114,255,0.22), transparent 55%),
        radial-gradient(800px 600px at 25% 115%, rgba(0,200,220,0.18), transparent 60%),
        linear-gradient(160deg, #050810 0%, #0A0E1A 45%, #060A14 100%);
    background-attachment: fixed;
    color: var(--text-primary);
    min-height: 100vh; font-size: 14px; line-height: 1.5;
    -webkit-font-smoothing: antialiased;
}
/* Effet verre appliqué à tous les panneaux qui utilisent --surface */
.topbar, .sidebar, .card, .form-card, .stat-card,
.topbar-dropdown, .topbar-profile-dropdown, .widget {
    backdrop-filter: var(--blur); -webkit-backdrop-filter: var(--blur);
}
body { padding-top: var(--topbar-h); padding-left: var(--sidebar-w); transition: padding-left 0.22s cubic-bezier(0.4,0,0.2,1); }
body.sidebar-collapsed { padding-left: var(--sidebar-w-collapsed); }
@media (max-width:900px) { body, body.sidebar-collapsed { padding-left:0; } }

/* TOPBAR */
.topbar {
    position:fixed; top:0; left:0; right:0; height:var(--topbar-h);
    background:var(--surface); border-bottom:1px solid var(--border);
    display:flex; align-items:center; padding:0 20px; gap:12px;
    z-index:1100; box-shadow:var(--shadow-sm);
}
.topbar-toggle {
    width:36px; height:36px; border-radius:var(--r);
    display:flex; align-items:center; justify-content:center;
    background:none; border:none; cursor:pointer; color:var(--text-muted); transition:var(--t); flex-shrink:0;
}
.topbar-toggle:hover { background:var(--bg); color:var(--text-primary); }
.topbar-brand { display:flex; align-items:center; gap:10px; text-decoration:none; flex-shrink:0; }
.topbar-brand-img { height:28px; width:auto; display:block; }
.topbar-brand-chip { display:inline-flex; align-items:center; background:#fff; border-radius:8px; padding:4px 8px; box-shadow:0 2px 10px rgba(0,0,0,0.25); }
.topbar-brand-text { display:flex; flex-direction:column; }
.topbar-brand-name { font-size:15px; font-weight:800; color:var(--text-primary); letter-spacing:0.3px; line-height:1.2; }
.topbar-brand-sub  { font-size:10px; color:var(--text-muted); line-height:1.2; margin-top:1px; }
.topbar-divider { width:1px; height:28px; background:var(--border); flex-shrink:0; }
.topbar-search { flex:1; max-width:380px; position:relative; }
.topbar-search form { display:flex; align-items:center; }
.topbar-search svg { position:absolute; left:12px; top:50%; transform:translateY(-50%); color:var(--text-muted); pointer-events:none; }
.topbar-search input {
    width:100%; background:var(--bg); border:1px solid var(--border); border-radius:50px;
    padding:8px 16px 8px 38px; font-size:13px; color:var(--text-primary);
    outline:none; transition:var(--t); font-family:inherit;
}
.topbar-search input::placeholder { color:var(--text-muted); }
.topbar-search input:focus { border-color:var(--blue); background:var(--surface); box-shadow:0 0 0 3px rgba(30,111,217,0.1); }
.topbar-spacer { flex:1; }
.topbar-actions { display:flex; align-items:center; gap:4px; flex-shrink:0; }
.topbar-icon-btn {
    position:relative; width:38px; height:38px; border-radius:var(--r);
    display:flex; align-items:center; justify-content:center;
    color:var(--text-muted); cursor:pointer; transition:var(--t); background:none; border:none;
}
.topbar-icon-btn:hover { background:var(--bg); color:var(--text-primary); }
.topbar-icon-btn.active { background:var(--blue-light); color:var(--blue); }
.topbar-badge {
    position:absolute; top:4px; right:4px; min-width:16px; height:16px; padding:0 4px;
    border-radius:8px; background:var(--red); color:#fff; font-size:10px; font-weight:700;
    display:flex; align-items:center; justify-content:center; border:2px solid var(--surface);
}
.topbar-dropdown {
    position:absolute; top:calc(var(--topbar-h) + 6px); right:0;
    width:340px; max-height:420px; overflow-y:auto;
    background:var(--surface); border:1px solid var(--border);
    border-radius:var(--r-lg); box-shadow:var(--shadow-md); display:none; z-index:1200;
}
.topbar-dropdown.show { display:block; }
.topbar-dd-header {
    padding:14px 16px 12px; border-bottom:1px solid var(--border);
    display:flex; justify-content:space-between; align-items:center;
}
.topbar-dd-header span { font-size:13px; font-weight:700; color:var(--text-primary); }
.topbar-dd-header a { font-size:12px; font-weight:600; color:var(--blue); text-decoration:none; }
.dd-item {
    display:flex; gap:12px; padding:12px 16px;
    text-decoration:none; border-bottom:1px solid var(--border); transition:background 0.12s;
}
.dd-item:hover { background:var(--bg); }
.dd-item:last-child { border-bottom:none; }
.dd-item.unread { background:rgba(30,111,217,0.03); }
.dd-item-icon {
    width:34px; height:34px; border-radius:var(--r);
    background:var(--blue-light); display:flex; align-items:center; justify-content:center;
    flex-shrink:0; color:var(--blue);
}
.dd-item-body { flex:1; min-width:0; }
.dd-item-title { font-size:13px; font-weight:600; color:var(--text-primary); margin-bottom:2px; }
.dd-item-text  { font-size:12px; color:var(--text-secondary); overflow:hidden; text-overflow:ellipsis; white-space:nowrap; }
.dd-item-time  { font-size:11px; color:var(--text-muted); margin-top:2px; }
.dd-empty { padding:28px 16px; text-align:center; color:var(--text-muted); font-size:13px; }
.dd-footer { padding:10px 16px; text-align:center; border-top:1px solid var(--border); }
.dd-footer a { font-size:12px; font-weight:600; color:var(--text-muted); text-decoration:none; }
.dd-footer a:hover { color:var(--blue); }
.topbar-profile {
    display:flex; align-items:center; gap:8px;
    padding:5px 10px 5px 12px; border-radius:var(--r-md);
    border-left:1px solid var(--border); margin-left:4px;
    cursor:pointer; position:relative; text-decoration:none; color:var(--text-primary); transition:var(--t);
}
.topbar-profile:hover { background:var(--bg); }
.topbar-avatar {
    width:32px; height:32px; border-radius:50%;
    background:linear-gradient(135deg,var(--blue),var(--navy));
    display:flex; align-items:center; justify-content:center;
    font-size:12px; font-weight:800; color:#fff; flex-shrink:0; overflow:hidden;
    border:2px solid var(--border);
}
.topbar-avatar img { width:100%; height:100%; object-fit:cover; }
.topbar-profile-info { display:flex; flex-direction:column; }
.topbar-profile-name { font-size:13px; font-weight:600; color:var(--text-primary); white-space:nowrap; max-width:130px; overflow:hidden; text-overflow:ellipsis; line-height:1.3; }
.topbar-profile-role { font-size:10px; color:var(--text-muted); line-height:1.3; }
.topbar-profile-caret { color:var(--text-muted); flex-shrink:0; }
.topbar-profile-dropdown {
    position:absolute; top:calc(100% + 8px); right:0; width:220px;
    background:var(--surface); border:1px solid var(--border);
    border-radius:var(--r-md); box-shadow:var(--shadow-md); display:none; z-index:1200; overflow:hidden;
}
.topbar-profile-dropdown.show { display:block; }
.pd-header { padding:14px 16px; border-bottom:1px solid var(--border); }
.pd-header .pd-name  { font-size:14px; font-weight:700; color:var(--text-primary); }
.pd-header .pd-email { font-size:11px; color:var(--text-muted); margin-top:2px; }
.pd-link {
    display:flex; align-items:center; gap:10px; padding:10px 16px;
    font-size:13px; color:var(--text-secondary); text-decoration:none; transition:background 0.12s;
}
.pd-link:hover { background:var(--bg); color:var(--text-primary); }
.pd-link svg { color:var(--text-muted); flex-shrink:0; }
.pd-link:hover svg { color:var(--blue); }
.pd-link.danger { color:var(--red); }
.pd-link.danger svg { color:var(--red); }
.pd-link.danger:hover { background:var(--red-bg); }
.pd-sep { border-top:1px solid var(--border); margin:4px 0; }

/* SIDEBAR */
.sidebar {
    position:fixed; top:var(--topbar-h); left:0; bottom:0;
    width:var(--sidebar-w); background:var(--surface); border-right:1px solid var(--border);
    overflow-y:auto; overflow-x:hidden; z-index:1000;
    transition:width 0.22s cubic-bezier(0.4,0,0.2,1); padding-bottom:20px;
}
.sidebar.collapsed { width:var(--sidebar-w-collapsed); }
.sidebar.collapsed .sb-label, .sidebar.collapsed .sb-section { display:none; }
.sidebar.collapsed .sb-link { justify-content:center; padding:10px 0; }
.sidebar.collapsed .sb-tooltip { display:block; }
.sidebar-header { padding:16px 16px 12px; border-bottom:1px solid rgba(255,255,255,0.06); margin-bottom:8px; }
.sidebar-header .lab-name { font-size:11px; font-weight:700; color:rgba(255,255,255,0.35); text-transform:uppercase; letter-spacing:1.5px; }
.sidebar.collapsed .sidebar-header { padding:16px 0 12px; text-align:center; }
.sb-section {
    font-size:10px; font-weight:700; color:rgba(255,255,255,0.28);
    text-transform:uppercase; letter-spacing:1.5px; padding:14px 16px 5px; white-space:nowrap;
}
.sb-link {
    display:flex; align-items:center; gap:11px; padding:9px 14px;
    border-radius:var(--r); color:rgba(255,255,255,0.58);
    text-decoration:none; font-size:13px; font-weight:500;
    white-space:nowrap; overflow:hidden; transition:var(--t); margin:1px 8px; position:relative;
}
.sb-link:hover { background:rgba(255,255,255,0.08); color:rgba(255,255,255,0.9); }
.sb-link.active { background:linear-gradient(135deg, var(--blue), var(--blue2)); color:#fff; font-weight:600; box-shadow:0 4px 16px rgba(0,174,239,0.4); }
.sb-link.active svg { color:#fff; }
.sb-link svg { flex-shrink:0; }
.sb-label { overflow:hidden; text-overflow:ellipsis; }
.sb-tooltip {
    display:none; position:absolute; left:calc(100% + 8px); top:50%; transform:translateY(-50%);
    background:var(--navy-dark); color:#fff; padding:4px 10px; border-radius:var(--r-sm);
    font-size:12px; font-weight:600; white-space:nowrap; pointer-events:none; z-index:2000; box-shadow:var(--shadow);
}
.sidebar-footer { padding:12px 8px 0; border-top:1px solid rgba(255,255,255,0.06); margin-top:8px; }

/* MAIN */
.main-content { max-width:1440px; margin:0 auto; padding:28px 32px; }

/* PAGE HEADER */
.page-header { margin-bottom:24px; display:flex; align-items:flex-start; justify-content:space-between; flex-wrap:wrap; gap:12px; }
.page-header h2 { font-size:22px; font-weight:800; color:var(--text-primary); }
.page-header p  { font-size:13px; color:var(--text-muted); margin-top:3px; }

/* CARD */
.card { background:var(--surface); border:1px solid var(--border); border-radius:var(--r-lg); box-shadow:var(--shadow-sm), inset 0 1px 0 rgba(255,255,255,0.06); overflow:hidden; margin-bottom:20px; }
.card-header { padding:16px 20px; border-bottom:1px solid var(--border); display:flex; align-items:center; justify-content:space-between; gap:12px; }
.card-header h3 { font-size:14px; font-weight:700; color:var(--text-primary); }
.card-header.blue  { background:var(--blue);  color:#fff; border-bottom:none; }
.card-header.navy  { background:var(--navy);  color:#fff; border-bottom:none; }
.card-header.green { background:var(--green); color:#fff; border-bottom:none; }
.card-header.blue h3, .card-header.navy h3, .card-header.green h3 { color:#fff; }
.card-body { padding:20px; }

/* STATS */
.stats-grid { display:grid; grid-template-columns:repeat(auto-fill,minmax(200px,1fr)); gap:16px; margin-bottom:24px; }
.stat-card {
    background:var(--surface); border:1px solid var(--border); border-radius:var(--r-md); padding:20px;
    display:flex; flex-direction:column; gap:12px; box-shadow:var(--shadow-sm);
    transition:transform 0.15s, box-shadow 0.15s; position:relative; overflow:hidden;
    cursor:pointer; color:inherit;
}
.stat-card:hover { transform:translateY(-3px); box-shadow:var(--shadow-md); border-color:var(--border-dark); }
.stat-card::before { content:''; position:absolute; top:0; left:0; right:0; height:3px; }
.stat-card.blue::before   { background:var(--blue); }
.stat-card.green::before  { background:var(--green); }
.stat-card.amber::before  { background:var(--amber); }
.stat-card.purple::before { background:var(--purple); }
.stat-card.red::before    { background:var(--red); }
.stat-card-top { display:flex; align-items:flex-start; justify-content:space-between; }
.stat-card-icon { width:40px; height:40px; border-radius:var(--r); display:flex; align-items:center; justify-content:center; flex-shrink:0; }
.stat-card-icon.blue   { background:var(--blue-light); color:var(--blue); }
.stat-card-icon.green  { background:var(--green-bg);   color:var(--green); }
.stat-card-icon.amber  { background:var(--amber-bg);   color:var(--amber); }
.stat-card-icon.purple { background:var(--purple-bg);  color:var(--purple); }
.stat-card-icon.red    { background:var(--red-bg);     color:var(--red); }
.stat-number { font-size:30px; font-weight:800; font-family:var(--mono); color:var(--text-primary); line-height:1; }
.stat-label  { font-size:12px; font-weight:600; color:var(--text-muted); text-transform:uppercase; letter-spacing:0.5px; }

/* TABLE */
table { width:100%; border-collapse:collapse; font-size:13px; }
thead th { background:var(--surface-2); color:var(--text-muted); font-size:11px; font-weight:700; text-transform:uppercase; letter-spacing:0.6px; padding:11px 16px; text-align:left; border-bottom:1px solid var(--border); white-space:nowrap; }
tbody td { padding:12px 16px; border-bottom:1px solid var(--border); color:var(--text-primary); vertical-align:middle; }
tbody tr:hover td { background:var(--surface-2); }
tbody tr:last-child td { border-bottom:none; }

/* BUTTONS */
.btn { display:inline-flex; align-items:center; gap:7px; padding:8px 16px; border-radius:var(--r); font-size:13px; font-weight:600; font-family:inherit; text-decoration:none; border:none; cursor:pointer; transition:var(--t); white-space:nowrap; line-height:1; }
.btn svg { flex-shrink:0; }
.btn-primary { background:linear-gradient(135deg, var(--blue), var(--blue2)); color:#fff; box-shadow:0 4px 14px rgba(0,174,239,0.35); }
.btn-primary:hover { background:var(--blue-hover); }
.btn-success { background:var(--green); color:#fff; }
.btn-success:hover { background:#047857; }
.btn-danger  { background:var(--red); color:#fff; }
.btn-danger:hover  { background:#b91c1c; }
.btn-warning { background:var(--amber); color:#fff; }
.btn-warning:hover { background:#b45309; }
.btn-outline { background:transparent; color:var(--text-secondary); border:1px solid var(--border); }
.btn-outline:hover { background:var(--bg); color:var(--text-primary); border-color:var(--border-dark); }
.btn-ghost   { background:transparent; color:var(--text-muted); border:none; }
.btn-ghost:hover   { background:var(--bg); color:var(--text-primary); }
.btn-sm { padding:5px 12px; font-size:12px; border-radius:var(--r-sm); gap:5px; }
.btn-lg { padding:11px 22px; font-size:14px; }
.btn-validate { background:var(--green-bg); color:var(--green); border:1px solid rgba(5,150,105,0.2); font-size:12px; padding:5px 12px; }
.btn-validate:hover { background:var(--green); color:#fff; }
.btn-refuse   { background:var(--red-bg); color:var(--red); border:1px solid rgba(220,38,38,0.2); font-size:12px; padding:5px 12px; }
.btn-refuse:hover   { background:var(--red); color:#fff; }

/* BADGES */
.badge { display:inline-flex; align-items:center; gap:5px; padding:3px 9px; border-radius:20px; font-size:11px; font-weight:700; text-transform:uppercase; letter-spacing:0.3px; white-space:nowrap; }
.badge-permanent { background:var(--blue-light); color:var(--blue); border:1px solid rgba(30,111,217,0.2); }
.badge-associe   { background:var(--amber-bg);   color:var(--amber); border:1px solid rgba(217,119,6,0.2); }
.badge-doctorant { background:var(--purple-bg);  color:var(--purple); border:1px solid rgba(124,58,237,0.2); }
.badge-retraite  { background:var(--surface-2);  color:var(--text-muted); border:1px solid var(--border); }
.badge-ancien    { background:var(--surface-2);  color:var(--text-muted); border:1px solid var(--border); }
.badge-success   { background:var(--green-bg);   color:var(--green); border:1px solid rgba(5,150,105,0.2); }
.badge-warning   { background:var(--amber-bg);   color:var(--amber); border:1px solid rgba(217,119,6,0.2); }
.badge-danger    { background:var(--red-bg);     color:var(--red); border:1px solid rgba(220,38,38,0.2); }
.badge-blue      { background:var(--blue-light); color:var(--blue); border:1px solid rgba(30,111,217,0.2); }
.badge-neutral   { background:var(--surface-2);  color:var(--text-muted); border:1px solid var(--border); }

/* ALERTS */
.alert { padding:12px 16px; border-radius:var(--r); font-size:13px; margin-bottom:20px; display:flex; align-items:center; gap:10px; border:1px solid; }
.alert svg { flex-shrink:0; }
.alert-success { background:var(--green-bg);   border-color:rgba(5,150,105,0.25);   color:#065f46; }
.alert-error   { background:var(--red-bg);     border-color:rgba(220,38,38,0.25);   color:#991b1b; }
.alert-warning { background:var(--amber-bg);   border-color:rgba(217,119,6,0.25);   color:#92400e; }
.alert-info    { background:var(--blue-light); border-color:rgba(30,111,217,0.25);  color:#1e40af; }

/* FORMS */
.form-card { background:var(--surface); border:1px solid var(--border); border-radius:var(--r-lg); padding:28px; box-shadow:var(--shadow-sm); }
.form-group { margin-bottom:20px; }
.form-row   { display:grid; grid-template-columns:1fr 1fr; gap:16px; }
@media(max-width:640px){ .form-row { grid-template-columns:1fr; } }
.form-label, .form-group label { display:block; font-size:12px; font-weight:700; color:var(--text-secondary); text-transform:uppercase; letter-spacing:0.5px; margin-bottom:6px; }
.form-group input, .form-group select, .form-group textarea, .form-control {
    width:100%; background:var(--bg); border:1.5px solid var(--border); border-radius:var(--r);
    padding:9px 12px; font-size:13px; color:var(--text-primary);
    outline:none; transition:var(--t); font-family:inherit;
}
.form-group input::placeholder, .form-group textarea::placeholder { color:var(--text-muted); }
.form-group input:focus, .form-group select:focus, .form-group textarea:focus, .form-control:focus { border-color:var(--blue); background:var(--surface); box-shadow:0 0 0 3px rgba(30,111,217,0.1); }
.form-hint { font-size:11px; color:var(--text-muted); margin-top:5px; }

/* SECTION TITLE */
.section-title { font-size:11px; font-weight:700; color:var(--text-muted); text-transform:uppercase; letter-spacing:1.2px; margin:24px 0 14px; display:flex; align-items:center; gap:8px; }
.section-title::after { content:''; flex:1; height:1px; background:var(--border); }

/* AVATAR */
.avatar { border-radius:50%; background:linear-gradient(135deg,var(--blue),var(--navy)); display:flex; align-items:center; justify-content:center; font-weight:800; color:#fff; flex-shrink:0; overflow:hidden; border:2px solid var(--border); }
.avatar img { width:100%; height:100%; object-fit:cover; }
.avatar-sm { width:28px; height:28px; font-size:10px; }
.avatar-md { width:36px; height:36px; font-size:13px; }
.avatar-lg { width:48px; height:48px; font-size:16px; }
.avatar-xl { width:64px; height:64px; font-size:20px; }

/* EMPTY STATE */
.empty-state { padding:48px 20px; text-align:center; display:flex; flex-direction:column; align-items:center; gap:12px; }
.empty-state svg { color:var(--border-dark); }
.empty-state h3  { font-size:16px; font-weight:700; color:var(--text-secondary); }
.empty-state p   { font-size:13px; color:var(--text-muted); max-width:320px; }

/* FOOTER */
.lias-footer { margin-top:48px; background:var(--surface); border-top:1px solid var(--border); padding:20px 32px; }
.footer-inner { max-width:1440px; margin:0 auto; }
.footer-copy  { font-size:12px; color:var(--text-muted); text-align:center; }

/* PROGRESS */
.progress-bar { width:100%; height:6px; background:var(--border); border-radius:3px; overflow:hidden; }
.progress-fill { height:100%; border-radius:3px; transition:width 0.6s ease; }
.progress-fill.blue  { background:var(--blue); }
.progress-fill.green { background:var(--green); }
.progress-fill.amber { background:var(--amber); }

/* SCROLLBAR */
::-webkit-scrollbar { width:5px; height:5px; }
::-webkit-scrollbar-track { background:transparent; }
::-webkit-scrollbar-thumb { background:var(--border-dark); border-radius:3px; }
::-webkit-scrollbar-thumb:hover { background:var(--text-muted); }

/* RESPONSIVE */
@media (max-width:900px) {
    .sidebar { transform:translateX(-100%); transition:transform 0.22s cubic-bezier(0.4,0,0.2,1); width:var(--sidebar-w); }
    .sidebar.mobile-open { transform:translateX(0); }
    .sidebar.collapsed { width:var(--sidebar-w); }
    .sidebar.collapsed .sb-label, .sidebar.collapsed .sb-section { display:block; }
    body, body.sidebar-collapsed { padding-left:0; }
    .topbar-search { display:none; }
    .topbar-profile-info { display:none; }
    .main-content { padding:20px 16px; }
}

/* UTILITY */
.text-muted   { color:var(--text-muted) !important; }
.text-blue    { color:var(--blue) !important; }
.text-green   { color:var(--green) !important; }
.text-red     { color:var(--red) !important; }
.fw-700 { font-weight:700; }
.fw-800 { font-weight:800; }
.flex         { display:flex; }
.flex-center  { display:flex; align-items:center; }
.flex-between { display:flex; align-items:center; justify-content:space-between; }
.w-full       { width:100%; }
.mt-8  { margin-top:8px; }
.mt-16 { margin-top:16px; }
.gap-8 { gap:8px; }
.gap-12{ gap:12px; }
/* ══ GLOBAL FIX — boutons et onglets ══ */
button, input[type="button"], input[type="submit"] {
    color: var(--text-primary);
}

/* Tous les boutons qui ne sont pas .btn-primary/.btn-success/etc */
button:not([class*="btn-"]):not(.topbar-icon-btn):not(.topbar-toggle):not(.sb-link):not(#sidebarToggle) {
    background: var(--surface);
    color: var(--text-secondary);
    border: 1px solid var(--border);
    border-radius: var(--r);
    padding: 7px 14px;
    font-size: 13px;
    font-weight: 600;
    cursor: pointer;
    font-family: inherit;
    transition: var(--t);
}
button:not([class*="btn-"]):not(.topbar-icon-btn):not(.topbar-toggle):not(.sb-link):not(#sidebarToggle):hover {
    background: var(--bg);
    color: var(--text-primary);
    border-color: var(--border-dark);
}
button:not([class*="btn-"]):not(.topbar-icon-btn):not(.topbar-toggle):not(.sb-link):not(#sidebarToggle).active {
    background: var(--blue);
    color: #ffffff;
    border-color: var(--blue);
}

/* Onglets génériques */
.tabs, .tab-list { display: flex; gap: 6px; flex-wrap: wrap; margin-bottom: 20px; }
.tab, .tab-btn, .filter-tab {
    padding: 7px 16px;
    border-radius: var(--r);
    border: 1px solid var(--border);
    background: var(--surface);
    color: var(--text-secondary);
    font-size: 13px; font-weight: 600;
    cursor: pointer; font-family: inherit;
    display: inline-flex; align-items: center; gap: 7px;
    text-decoration: none; transition: var(--t);
    white-space: nowrap;
}
.tab:hover, .tab-btn:hover, .filter-tab:hover {
    background: var(--bg);
    color: var(--text-primary);
    border-color: var(--border-dark);
}
.tab.active, .tab-btn.active, .filter-tab.active,
.tab.selected, .tab-btn.selected {
    background: var(--blue);
    color: #ffffff;
    border-color: var(--blue);
    box-shadow: 0 2px 6px rgba(30,111,217,0.25);
}
</style>