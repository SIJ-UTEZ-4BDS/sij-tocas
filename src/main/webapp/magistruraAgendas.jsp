<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Agenda Institucional — Gobierno del Estado de Morelos</title>
    <style>
        :root {
            --sidebar-bg: #4B5E43;
            --primary: #4A5D45;
            --primary-hover: #3d4d39;
            --gold: #C2996D;
            --gold-soft: #C59B6C;
            --active-nav-bg: #F5F3EC;
            --page-bg: #F7F7F3;
            --card-bg: #FFFFFF;
            --highlight-day: #F4F0E6;
            --badge-bg: #EAF0E8;
            --border: #E3E3DB;
            --sidebar-border: #DFDFD6;
            --btn-border: #D5D2C8;
            --text-main: #252E23;
            --text-muted: #667063;
            --text-on-dark: #F5F3EC;
        }

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif;
            background-color: var(--page-bg);
            color: var(--text-main);
            min-height: 100vh;
            display: flex;
        }

        /* ===== BARRA LATERAL (244px) ===== */
        .sidebar {
            width: 244px;
            min-height: 100vh;
            background-color: var(--sidebar-bg);
            border-right: 1px solid var(--sidebar-border);
            color: var(--text-on-dark);
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            padding: 28px 21px 26px;
            flex-shrink: 0;
        }

        .brand {
            display: flex;
            align-items: center;
            gap: 12px;
            padding-bottom: 24px;
            border-bottom: 1px solid rgba(197, 155, 108, 0.35);
            margin-bottom: 24px;
        }

        .brand-emblem {
            width: 40px;
            height: 40px;
            border-radius: 8px;
            border: 1px solid var(--gold);
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--gold);
            flex-shrink: 0;
        }

        .brand-text h1 {
            font-size: 14px;
            letter-spacing: 0.12em;
            font-weight: 700;
            color: #FFFFFF;
        }

        .brand-text p {
            font-size: 9px;
            letter-spacing: 0.08em;
            color: var(--gold);
            margin-top: 2px;
            text-transform: uppercase;
        }

        .brand-text span {
            display: block;
            font-size: 9px;
            color: rgba(245, 243, 236, 0.75);
            margin-top: 2px;
        }

        .nav-menu {
            display: flex;
            flex-direction: column;
            gap: 6px;
        }

        .nav-item {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 11px 14px;
            border-radius: 6px;
            text-decoration: none;
            color: rgba(245, 243, 236, 0.88);
            font-size: 14px;
            font-weight: 500;
            transition: background-color 0.15s ease, color 0.15s ease;
        }

        .nav-item:hover {
            background-color: rgba(245, 243, 236, 0.12);
            color: #FFFFFF;
        }

        .nav-item.active {
            background-color: var(--active-nav-bg);
            color: var(--primary);
            font-weight: 600;
        }

        .nav-item svg {
            width: 18px;
            height: 18px;
            flex-shrink: 0;
        }

        .sidebar-footer {
            display: flex;
            flex-direction: column;
            gap: 14px;
            padding-top: 20px;
            border-top: 1px solid rgba(223, 223, 214, 0.2);
        }

        .user-section-label {
            font-size: 11px;
            text-transform: uppercase;
            letter-spacing: 0.08em;
            color: var(--gold);
            font-weight: 600;
        }

        .user-info {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .user-avatar {
            width: 34px;
            height: 34px;
            border-radius: 50%;
            background-color: rgba(245, 243, 236, 0.18);
            border: 1px solid var(--gold);
            display: flex;
            align-items: center;
            justify-content: center;
            color: #FFFFFF;
            font-size: 13px;
            font-weight: 600;
            flex-shrink: 0;
        }

        .user-meta strong {
            display: block;
            font-size: 13px;
            color: #FFFFFF;
        }

        .user-meta span {
            font-size: 11px;
            color: rgba(245, 243, 236, 0.78);
        }

        .sidebar-btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            background-color: #FFFFFF;
            color: var(--primary);
            border: 1px solid var(--sidebar-border);
            border-radius: 7px;
            padding: 10px 14px;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
            text-decoration: none;
            transition: background-color 0.15s ease;
        }

        .sidebar-btn:hover {
            background-color: var(--active-nav-bg);
        }

        .sidebar-btn.logout {
            width: 145px;
            border-color: var(--btn-border);
            color: var(--text-main);
        }

        /* ===== CONTENIDO PRINCIPAL ===== */
        .main-wrapper {
            flex: 1;
            display: flex;
            flex-direction: column;
            min-width: 0;
        }

        .topbar {
            height: 80px;
            background-color: var(--primary);
            color: #FFFFFF;
            padding: 0 32px;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .topbar-left,
        .topbar-right {
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 14px;
        }

        .topbar-left {
            font-weight: 600;
            letter-spacing: 0.02em;
        }

        .topbar-right {
            color: rgba(245, 243, 236, 0.9);
            font-size: 13px;
        }

        .content {
            padding: 32px;
            max-width: 1196px;
            width: 100%;
        }

        .page-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 20px;
            margin-bottom: 24px;
            flex-wrap: wrap;
        }

        .page-title h2 {
            font-size: 26px;
            font-weight: 700;
            color: var(--text-main);
            margin-bottom: 6px;
        }

        .page-title p {
            font-size: 14px;
            color: var(--text-muted);
        }

        .btn-primary {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background-color: var(--primary);
            color: #FFFFFF;
            border: none;
            border-radius: 7px;
            padding: 11px 18px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            transition: background-color 0.15s ease;
        }

        .btn-primary:hover {
            background-color: var(--primary-hover);
        }

        /* ===== TARJETAS ===== */
        .card {
            background-color: var(--card-bg);
            border: 1px solid var(--border);
            border-radius: 10px;
            padding: 24px 25px;
            margin-bottom: 24px;
            box-shadow: 0 2px 8px rgba(38, 51, 38, 0.035);
        }

        /* ===== CALENDARIO SEMANAL ===== */
        .calendar-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 18px;
            gap: 12px;
            flex-wrap: wrap;
        }

        .calendar-title {
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 17px;
            font-weight: 600;
        }

        .calendar-controls {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .ctrl-btn {
            height: 42px;
            min-width: 34px;
            padding: 0 12px;
            background-color: #FFFFFF;
            border: 1px solid var(--border);
            border-radius: 6px;
            color: var(--text-main);
            font-size: 13px;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            transition: background-color 0.15s ease;
        }

        .ctrl-btn:hover {
            background-color: var(--page-bg);
        }

        .week-grid {
            display: grid;
            grid-template-columns: repeat(7, minmax(0, 1fr));
            gap: 10px;
        }

        .day-card {
            background-color: var(--page-bg);
            border-radius: 6px;
            padding: 14px 12px;
            min-height: 84px;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            cursor: pointer;
            border: 1px solid transparent;
            transition: transform 0.12s ease, border-color 0.15s ease;
        }

        .day-card:hover {
            border-color: var(--gold);
            transform: translateY(-1px);
        }

        .day-card.active {
            background-color: var(--primary);
            color: #FFFFFF;
        }

        .day-card.highlight {
            background-color: var(--highlight-day);
            border-color: rgba(194, 153, 109, 0.45);
        }

        .day-name {
            font-size: 12px;
            font-weight: 600;
            text-transform: uppercase;
            color: var(--text-muted);
        }

        .day-card.active .day-name,
        .day-card.active .day-count {
            color: rgba(245, 243, 236, 0.9);
        }

        .day-number {
            font-size: 22px;
            font-weight: 700;
            margin: 4px 0;
        }

        .day-count {
            font-size: 11px;
            color: var(--text-muted);
        }

        /* ===== ENCABEZADO DE SECCIÓN ===== */
        .section-heading {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin: 26px 0 14px;
        }

        .section-heading h3 {
            font-size: 17px;
            font-weight: 700;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .section-heading span {
            font-size: 13px;
            color: var(--text-muted);
        }

        /* ===== LISTA DE ACTIVIDADES ===== */
        .activity-list {
            padding: 8px 25px;
        }

        .activity-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 16px;
            padding: 20px 0;
            border-bottom: 1px solid var(--border);
        }

        .activity-row:last-child {
            border-bottom: none;
        }

        .activity-main {
            display: flex;
            align-items: flex-start;
            gap: 14px;
        }

        .activity-icon {
            width: 38px;
            height: 38px;
            border-radius: 8px;
            background-color: var(--page-bg);
            color: var(--primary);
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
        }

        .activity-info h4 {
            font-size: 15px;
            font-weight: 600;
            margin-bottom: 4px;
        }

        .activity-meta {
            display: flex;
            align-items: center;
            gap: 16px;
            flex-wrap: wrap;
            font-size: 13px;
            color: var(--text-muted);
        }

        .activity-meta span {
            display: inline-flex;
            align-items: center;
            gap: 5px;
        }

        .status-badge {
            background-color: var(--badge-bg);
            color: var(--primary);
            font-size: 12px;
            font-weight: 600;
            padding: 6px 12px;
            border-radius: 4px;
            white-space: nowrap;
        }

        /* ===== TARJETA INFERIOR ===== */
        .summary-card {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 16px;
            padding: 22px 25px;
            flex-wrap: wrap;
        }

        .summary-left {
            display: flex;
            align-items: center;
            gap: 12px;
            font-size: 14px;
            color: var(--text-muted);
        }

        .summary-left strong {
            color: var(--text-main);
        }

        @media (max-width: 960px) {
            body {
                flex-direction: column;
            }
            .sidebar {
                width: 100%;
                min-height: auto;
            }
            .week-grid {
                grid-template-columns: repeat(auto-fit, minmax(110px, 1fr));
            }
        }
    </style>
</head>
<body>
<!-- BARRA LATERAL -->
<aside class="sidebar">
    <div>
        <div class="brand">
            <div class="brand-emblem" aria-hidden="true">
                <!-- Ícono institucional -->
                <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M12 2L3 7v6c0 5.55 3.84 10.74 9 12 5.16-1.26 9-6.45 9-12V7l-9-5z"/>
                    <path d="M12 8v8"/>
                    <path d="M8 12h8"/>
                </svg>
            </div>
            <div class="brand-text">
                <h1>MORELOS</h1>
                <p>La tierra que nos une</p>
                <span>Gobierno del Estado 2024–2030</span>
            </div>
        </div>

        <nav class="nav-menu" aria-label="Navegación principal">
            <a href="#" class="nav-item">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"/>
                    <polyline points="9 22 9 12 15 12 15 22"/>
                </svg>
                Inicio
            </a>
            <a href="#" class="nav-item">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/>
                    <polyline points="14 2 14 8 20 8"/>
                    <line x1="16" y1="13" x2="8" y2="13"/>
                    <line x1="16" y1="17" x2="8" y2="17"/>
                </svg>
                Trámites y gestión
            </a>
            <a href="#" class="nav-item active">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <rect x="3" y="4" width="18" height="18" rx="2" ry="2"/>
                    <line x1="16" y1="2" x2="16" y2="6"/>
                    <line x1="8" y1="2" x2="8" y2="6"/>
                    <line x1="3" y1="10" x2="21" y2="10"/>
                </svg>
                Agenda semanal
            </a>
            <a href="#" class="nav-item">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/>
                    <circle cx="9" cy="7" r="4"/>
                    <path d="M23 21v-2a4 4 0 0 0-3-3.87"/>
                    <path d="M16 3.13a4 4 0 0 1 0 7.75"/>
                </svg>
                Atención ciudadana
            </a>
        </nav>
    </div>

    <div class="sidebar-footer">
        <div class="user-section-label">Sesión activa</div>
        <div class="user-info">
            <div class="user-avatar">AD</div>
            <div class="user-meta">
                <strong>Administración</strong>
                <span>Dirección General</span>
            </div>
        </div>

        <a href="#" class="sidebar-btn">
            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                <circle cx="12" cy="12" r="3"/>
                <path d="M19.4 15a1.65 1.65 0 0 0 .33 1.82l.06.06a2 2 0 1 1-2.83 2.83l-.06-.06a1.65 1.65 0 0 0-1.82-.33 1.65 1.65 0 0 0-1 1.51V21a2 2 0 1 1-4 0v-.09a1.65 1.65 0 0 0-1-1.51 1.65 1.65 0 0 0-1.82.33l-.06.06a2 2 0 1 1-2.83-2.83l.06-.06a1.65 1.65 0 0 0 .33-1.82 1.65 1.65 0 0 0-1.51-1H3a2 2 0 1 1 0-4h.09a1.65 1.65 0 0 0 1.51-1 1.65 1.65 0 0 0-.33-1.82l-.06-.06a2 2 0 1 1 2.83-2.83l.06.06a1.65 1.65 0 0 0 1.82.33h.01a1.65 1.65 0 0 0 1-1.51V3a2 2 0 1 1 4 0v.09a1.65 1.65 0 0 0 1 1.51h.01a1.65 1.65 0 0 0 1.82-.33l.06-.06a2 2 0 1 1 2.83 2.83l-.06.06a1.65 1.65 0 0 0-.33 1.82v.01a1.65 1.65 0 0 0 1.51 1H21a2 2 0 1 1 0 4h-.09a1.65 1.65 0 0 0-1.51 1z"/>
            </svg>
            Configuración
        </a>

        <button type="button" class="sidebar-btn logout">
            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                <path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/>
                <polyline points="16 17 21 12 16 7"/>
                <line x1="21" y1="12" x2="9" y2="12"/>
            </svg>
            Cerrar sesión
        </button>
    </div>
</aside>

<!-- CONTENIDO PRINCIPAL -->
<div class="main-wrapper">
    <header class="topbar">
        <div class="topbar-left">
            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                <rect x="3" y="4" width="18" height="18" rx="2" ry="2"/>
                <line x1="16" y1="2" x2="16" y2="6"/>
                <line x1="8" y1="2" x2="8" y2="6"/>
                <line x1="3" y1="10" x2="21" y2="10"/>
            </svg>
            Sistema de Coordinación y Agenda
        </div>
        <div class="topbar-right">
            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                <circle cx="12" cy="12" r="10"/>
                <polyline points="12 6 12 12 16 14"/>
            </svg>
            Cuernavaca, Morelos
        </div>
    </header>

    <main class="content">
        <section class="page-header">
            <div class="page-title">
                <h2>Programación Semanal</h2>
                <p>Consulta, organiza y da seguimiento a las reuniones y actividades confirmadas.</p>
            </div>
            <button type="button" class="btn-primary">
                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round">
                    <line x1="12" y1="5" x2="12" y2="19"/>
                    <line x1="5" y1="12" x2="19" y2="12"/>
                </svg>
                Nueva actividad
            </button>
        </section>

        <!-- TARJETA DEL CALENDARIO SEMANAL -->
        <section class="card" aria-label="Calendario semanal">
            <div class="calendar-header">
                <div class="calendar-title">
                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="#4A5D45" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <rect x="3" y="4" width="18" height="18" rx="2" ry="2"/>
                        <line x1="16" y1="2" x2="16" y2="6"/>
                        <line x1="8" y1="2" x2="8" y2="6"/>
                        <line x1="3" y1="10" x2="21" y2="10"/>
                    </svg>
                    Noviembre 2026
                </div>

                <div class="calendar-controls">
                    <button type="button" class="ctrl-btn" aria-label="Semana anterior">
                        <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <polyline points="15 18 9 12 15 6"/>
                        </svg>
                    </button>
                    <button type="button" class="ctrl-btn">Hoy</button>
                    <button type="button" class="ctrl-btn" aria-label="Semana siguiente">
                        <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <polyline points="9 18 15 12 9 6"/>
                        </svg>
                    </button>
                </div>
            </div>

            <div class="week-grid">
                <div class="day-card">
                    <span class="day-name">Lun</span>
                    <span class="day-number">23</span>
                    <span class="day-count">2 eventos</span>
                </div>
                <div class="day-card">
                    <span class="day-name">Mar</span>
                    <span class="day-number">24</span>
                    <span class="day-count">1 evento</span>
                </div>
                <div class="day-card">
                    <span class="day-name">Mié</span>
                    <span class="day-number">25</span>
                    <span class="day-count">4 eventos</span>
                </div>
                <div class="day-card active">
                    <span class="day-name">Jue</span>
                    <span class="day-number">26</span>
                    <span class="day-count">3 eventos</span>
                </div>
                <div class="day-card highlight">
                    <span class="day-name">Vie</span>
                    <span class="day-number">27</span>
                    <span class="day-count">2 eventos</span>
                </div>
                <div class="day-card">
                    <span class="day-name">Sáb</span>
                    <span class="day-number">28</span>
                    <span class="day-count">Sin eventos</span>
                </div>
                <div class="day-card">
                    <span class="day-name">Dom</span>
                    <span class="day-number">29</span>
                    <span class="day-count">Sin eventos</span>
                </div>
            </div>
        </section>

        <!-- ENCABEZADO DE ACTIVIDADES -->
        <div class="section-heading">
            <h3>
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="#4A5D45" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <line x1="8" y1="6" x2="21" y2="6"/>
                    <line x1="8" y1="12" x2="21" y2="12"/>
                    <line x1="8" y1="18" x2="21" y2="18"/>
                    <line x1="3" y1="6" x2="3.01" y2="6"/>
                    <line x1="3" y1="12" x2="3.01" y2="12"/>
                    <line x1="3" y1="18" x2="3.01" y2="18"/>
                </svg>
                Actividades del día
            </h3>
            <span>3 registros programados</span>
        </div>

        <!-- LISTA DE ACTIVIDADES -->
        <section class="card activity-list" aria-label="Lista de actividades">
            <article class="activity-row">
                <div class="activity-main">
                    <div class="activity-icon" aria-hidden="true">
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <circle cx="12" cy="12" r="10"/>
                            <polyline points="12 6 12 12 16 14"/>
                        </svg>
                    </div>
                    <div class="activity-info">
                        <h4>Reunión de coordinación interinstitucional</h4>
                        <div class="activity-meta">
                <span>
                  <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <circle cx="12" cy="12" r="10"/>
                    <polyline points="12 6 12 12 16 14"/>
                  </svg>
                  09:00 – 10:30 h
                </span>
                            <span>
                  <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"/>
                    <circle cx="12" cy="10" r="3"/>
                  </svg>
                  Sala de Juntas Principal
                </span>
                        </div>
                    </div>
                </div>
                <span class="status-badge">Confirmada</span>
            </article>

            <article class="activity-row">
                <div class="activity-main">
                    <div class="activity-icon" aria-hidden="true">
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/>
                            <polyline points="14 2 14 8 20 8"/>
                        </svg>
                    </div>
                    <div class="activity-info">
                        <h4>Revisión de informes técnicos y seguimiento</h4>
                        <div class="activity-meta">
                <span>
                  <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <circle cx="12" cy="12" r="10"/>
                    <polyline points="12 6 12 12 16 14"/>
                  </svg>
                  12:00 – 13:30 h
                </span>
                            <span>
                  <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"/>
                    <circle cx="12" cy="10" r="3"/>
                  </svg>
                  Oficina de Planeación
                </span>
                        </div>
                    </div>
                </div>
                <span class="status-badge">Confirmada</span>
            </article>

            <article class="activity-row">
                <div class="activity-main">
                    <div class="activity-icon" aria-hidden="true">
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/>
                            <circle cx="9" cy="7" r="4"/>
                        </svg>
                    </div>
                    <div class="activity-info">
                        <h4>Mesa de atención y vinculación ciudadana</h4>
                        <div class="activity-meta">
                <span>
                  <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <circle cx="12" cy="12" r="10"/>
                    <polyline points="12 6 12 12 16 14"/>
                  </svg>
                  16:00 – 17:30 h
                </span>
                            <span>
                  <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"/>
                    <circle cx="12" cy="10" r="3"/>
                  </svg>
                  Auditorio Estatal
                </span>
                        </div>
                    </div>
                </div>
                <span class="status-badge">Confirmada</span>
            </article>
        </section>

        <!-- TARJETA INFERIOR -->
        <section class="card summary-card" aria-label="Resumen de jornada">
            <div class="summary-left">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="#4A5D45" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <circle cx="12" cy="12" r="10"/>
                    <line x1="12" y1="16" x2="12" y2="12"/>
                    <line x1="12" y1="8" x2="12.01" y2="8"/>
                </svg>
                <span><strong>Resumen:</strong> Todas las actividades cuentan con sala asignada y confirmación vigente.</span>
            </div>
            <button type="button" class="ctrl-btn">Exportar agenda</button>
        </section>
    </main>
</div>
</body>
</html>