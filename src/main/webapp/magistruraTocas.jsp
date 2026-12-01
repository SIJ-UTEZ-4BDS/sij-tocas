<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Sistema de gestión judicial / Tocas</title>
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet" />
    <style>
        :root {
            --green-sidebar: #4B5E43;
            --green-header: #4A5D45;
            --green-dark: #1F271E;
            --gold-accent: #C2996D;
            --olive-muted: #71785B;
            --cream-active: #F5F3EC;
            --table-head-bg: #F7F7F3;
            --border-light: #E3E3DB;
            --border-sidebar: #DFDFD6;
            --border-btn-alt: #D5D2C8;
            --text-primary: #1F271E;
            --text-secondary: #4B524A;
            --text-muted: #5C635A;
            --badge-amber-bg: #F4EEDC;
            --badge-amber-text: #7D632B;
            --badge-green-bg: #EAF0E8;
            --badge-green-text: #4A5D45;
            --badge-gray-bg: #EEEEEA;
            --badge-gray-text: #5C635A;
        }

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
            background-color: #FFFFFF;
            color: var(--text-primary);
            min-height: 100vh;
            display: flex;
            -webkit-font-smoothing: antialiased;
        }

        /* ==================== SIDEBAR ==================== */
        .sidebar {
            width: 244px;
            min-width: 244px;
            min-height: 100vh;
            background-color: var(--green-sidebar);
            border-right: 1px solid var(--border-sidebar);
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            padding: 28px 21px 26px 21px;
            color: #FFFFFF;
        }

        .sidebar-top {
            display: flex;
            flex-direction: column;
        }

        /* Logo institucional Morelos */
        .brand-logo {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-bottom: 34px;
            overflow: hidden;
        }

        .brand-divider {
            width: 1px;
            height: 48px;
            background-color: #C59B6C;
            flex-shrink: 0;
        }

        .brand-text-block {
            display: flex;
            flex-direction: column;
            line-height: 1.1;
        }

        .brand-morelos {
            font-size: 16px;
            font-weight: 700;
            letter-spacing: 0.6px;
            color: #71785B;
        }

        .brand-slogan {
            font-size: 6.5px;
            font-weight: 600;
            letter-spacing: 0.4px;
            color: #C2996D;
            margin-top: 2px;
            padding-bottom: 2px;
            border-bottom: 0.5px solid #C2996D;
            white-space: nowrap;
        }

        .brand-gov {
            font-size: 5.5px;
            font-weight: 600;
            letter-spacing: 0.3px;
            color: #C2996D;
            margin-top: 3px;
        }

        .brand-years {
            font-size: 5.5px;
            font-weight: 600;
            color: #C2996D;
            margin-top: 1px;
        }

        .sidebar-role {
            font-size: 13px;
            font-weight: 600;
            color: var(--gold-accent);
            margin-bottom: 16px;
        }

        .nav-list {
            list-style: none;
            display: flex;
            flex-direction: column;
            gap: 8px;
        }

        .nav-link {
            display: flex;
            align-items: center;
            gap: 12px;
            height: 44px;
            padding: 0 14px;
            border-radius: 6px;
            text-decoration: none;
            color: #FFFFFF;
            font-size: 14.5px;
            font-weight: 500;
            transition: background-color 0.15s ease;
        }

        .nav-link:hover:not(.active) {
            background-color: rgba(255, 255, 255, 0.08);
        }

        .nav-link.active {
            background-color: var(--cream-active);
            color: var(--green-sidebar);
            font-weight: 600;
        }

        .nav-link svg {
            width: 20px;
            height: 20px;
            flex-shrink: 0;
        }

        /* Sidebar Footer */
        .sidebar-bottom {
            display: flex;
            flex-direction: column;
            gap: 18px;
            margin-top: 40px;
        }

        .session-status {
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 12.5px;
            color: #EAECE8;
        }

        .status-dot {
            width: 8px;
            height: 8px;
            border-radius: 50%;
            background-color: #F5F3EC;
            flex-shrink: 0;
        }

        .user-profile {
            display: flex;
            align-items: flex-start;
            gap: 12px;
        }

        .user-profile svg {
            width: 22px;
            height: 22px;
            color: #FFFFFF;
            flex-shrink: 0;
            margin-top: 2px;
        }

        .user-info {
            display: flex;
            flex-direction: column;
            gap: 3px;
        }

        .user-name {
            font-size: 14px;
            font-weight: 600;
            color: #FFFFFF;
        }

        .user-title {
            font-size: 12px;
            color: var(--gold-accent);
        }

        .btn-role {
            width: 165px;
            height: 44px;
            background-color: #FFFFFF;
            color: var(--green-sidebar);
            border: 1px solid var(--border-sidebar);
            border-radius: 6.5px;
            font-family: inherit;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            transition: background-color 0.15s ease;
        }

        .btn-role:hover {
            background-color: #F5F3EC;
        }

        .prototype-note {
            font-size: 11.5px;
            color: #DDE2DA;
        }

        .btn-logout {
            width: 129px;
            height: 39px;
            background-color: #FFFFFF;
            color: #2E352B;
            border: 1px solid var(--border-btn-alt);
            border-radius: 7.5px;
            font-family: inherit;
            font-size: 13.5px;
            font-weight: 500;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            transition: background-color 0.15s ease;
        }

        .btn-logout:hover {
            background-color: #F5F3EC;
        }

        /* ==================== MAIN AREA ==================== */
        .main-wrapper {
            flex: 1;
            display: flex;
            flex-direction: column;
            min-width: 0;
            background-color: #FFFFFF;
        }

        /* Top Header */
        .topbar {
            height: 80px;
            background-color: var(--green-header);
            padding: 0 32px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            color: #FFFFFF;
        }

        .topbar-left {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .topbar-title {
            font-size: 15px;
            font-weight: 600;
            color: #FFFFFF;
        }

        .topbar-sep {
            color: #B8C4B4;
            font-size: 14px;
        }

        .topbar-section {
            font-size: 14px;
            font-weight: 400;
            color: #E8ECE6;
        }

        .topbar-right {
            display: flex;
            align-items: center;
            gap: 20px;
        }

        .access-label {
            font-size: 12.5px;
            color: #E8ECE6;
        }

        .icon-btn {
            background: none;
            border: none;
            color: #FFFFFF;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            padding: 4px;
        }

        .locale-badge {
            font-size: 13px;
            font-weight: 600;
            color: #FFFFFF;
        }

        /* Content Container */
        .content {
            padding: 28px 32px 32px 32px;
            max-width: 1196px;
            width: 100%;
        }

        .page-eyebrow {
            font-size: 11px;
            font-weight: 700;
            letter-spacing: 0.4px;
            color: var(--green-header);
            text-transform: uppercase;
            margin-bottom: 10px;
        }

        .page-header-row {
            display: flex;
            align-items: baseline;
            justify-content: space-between;
            gap: 16px;
        }

        .page-title {
            font-size: 28px;
            font-weight: 700;
            color: var(--text-primary);
            letter-spacing: -0.3px;
        }

        .page-date {
            font-size: 13px;
            color: var(--text-secondary);
            white-space: nowrap;
        }

        .page-subtitle {
            font-size: 13.5px;
            color: var(--text-muted);
            margin-top: 8px;
        }

        /* KPI Cards */
        .kpi-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 16px;
            margin-top: 26px;
        }

        .kpi-card {
            height: 70px;
            background-color: #FFFFFF;
            border: 1px solid var(--border-light);
            border-radius: 10px;
            padding: 0 20px;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .kpi-label {
            font-size: 13px;
            color: #3D443C;
        }

        .kpi-value {
            font-size: 26px;
            font-weight: 700;
            color: var(--green-header);
            letter-spacing: -0.5px;
        }

        /* Search & Filters */
        .toolbar {
            display: flex;
            align-items: center;
            gap: 16px;
            margin-top: 24px;
        }

        .search-box {
            flex: 1;
            height: 51px;
            background-color: #FFFFFF;
            border: 1px solid var(--border-light);
            border-radius: 6px;
            padding: 0 16px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .search-box svg {
            width: 16px;
            height: 16px;
            color: #3D443C;
            flex-shrink: 0;
        }

        .search-box input {
            width: 100%;
            border: none;
            outline: none;
            font-family: inherit;
            font-size: 13px;
            color: var(--text-primary);
            background: transparent;
        }

        .search-box input::placeholder {
            color: var(--text-muted);
        }

        .filter-btn {
            height: 42px;
            padding: 0 16px;
            background-color: #FFFFFF;
            border: 1px solid var(--border-light);
            border-radius: 6px;
            font-family: inherit;
            font-size: 13px;
            font-weight: 600;
            color: #3D443C;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            cursor: pointer;
            white-space: nowrap;
        }

        .filter-btn:hover {
            background-color: #FAF9F6;
        }

        .filter-btn svg {
            width: 12px;
            height: 12px;
            color: #4B524A;
        }

        /* Table Card */
        .table-card {
            margin-top: 24px;
            background-color: #FFFFFF;
            border: 1px solid var(--border-light);
            border-radius: 10px;
            padding: 24px 25px 22px 25px;
        }

        .table-card-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 18px;
        }

        .table-card-title {
            font-size: 17.5px;
            font-weight: 700;
            color: var(--text-primary);
        }

        .table-card-count {
            font-size: 13px;
            color: var(--text-muted);
        }

        .table-responsive {
            width: 100%;
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            text-align: left;
        }

        thead tr {
            background-color: var(--table-head-bg);
            height: 39px;
        }

        th {
            font-size: 11px;
            font-weight: 700;
            color: #4A5248;
            text-transform: uppercase;
            letter-spacing: 0.4px;
            padding: 0 12px;
            white-space: nowrap;
        }

        th:first-child,
        td:first-child {
            padding-left: 4px;
        }

        tbody tr {
            height: 60px;
        }

        td {
            font-size: 13px;
            color: #4B524A;
            padding: 0 12px;
            vertical-align: middle;
            white-space: nowrap;
        }

        .toca-id {
            font-weight: 700;
            color: var(--green-header);
        }

        /* Status Badges */
        .badge {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            height: 26px;
            padding: 0 10px;
            border-radius: 4px;
            font-size: 12px;
            font-weight: 500;
        }

        .badge-amber {
            background-color: var(--badge-amber-bg);
            color: var(--badge-amber-text);
        }

        .badge-green {
            background-color: var(--badge-green-bg);
            color: var(--badge-green-text);
        }

        .badge-gray {
            background-color: var(--badge-gray-bg);
            color: var(--badge-gray-text);
        }

        .action-link {
            display: inline-flex;
            align-items: center;
            gap: 5px;
            font-size: 13px;
            font-weight: 600;
            color: var(--green-header);
            text-decoration: none;
        }

        .action-link:hover {
            text-decoration: underline;
        }

        /* Pagination */
        .table-footer {
            margin-top: 24px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 16px;
            flex-wrap: wrap;
        }

        .showing-text {
            font-size: 13px;
            color: var(--text-muted);
        }

        .pagination {
            display: flex;
            align-items: center;
            gap: 14px;
        }

        .page-nav {
            font-size: 13px;
            color: var(--text-muted);
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }

        .page-nav.next {
            color: #3D443C;
            font-weight: 500;
        }

        .page-nav:hover {
            color: var(--green-header);
        }

        .page-btn {
            width: 32px;
            height: 42px;
            border-radius: 6px;
            border: 1px solid var(--border-light);
            background-color: #FFFFFF;
            color: var(--text-primary);
            font-family: inherit;
            font-size: 13px;
            font-weight: 500;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            text-decoration: none;
        }

        .page-btn.active {
            width: 29px;
            height: 41px;
            background-color: var(--green-header);
            border-color: var(--green-header);
            color: #FFFFFF;
            font-weight: 600;
        }

        /* Footer Disclaimer */
        .confidential-note {
            margin-top: 24px;
            font-size: 12.5px;
            color: var(--text-muted);
        }

        @media (max-width: 1024px) {
            .kpi-grid {
                grid-template-columns: 1fr;
            }
            .toolbar {
                flex-wrap: wrap;
            }
            .search-box {
                min-width: 100%;
            }
        }
    </style>
</head>
<body>

<!-- SIDEBAR -->
<aside class="sidebar">
    <div class="sidebar-top">
        <!-- Logo Morelos -->
        <div class="brand-logo" aria-label="Morelos, La Tierra que Nos Une - Gobierno del Estado 2024-2030">
            <!-- Escudo -->
            <svg width="34" height="44" viewBox="0 0 34 44" fill="none" xmlns="http://www.w3.org/2000/svg" aria-hidden="true">
                <path d="M3 4H31V27C31 35 24 40 17 42C10 40 3 35 3 27V4Z" stroke="#C69C6D" stroke-width="1.4"/>
                <path d="M7 8H27V26C27 32 22 36 17 37.5C12 36 7 32 7 26V8Z" stroke="#C69C6D" stroke-width="0.9"/>
                <path d="M17 11L18.2 14.5H21.8L18.9 16.6L20 20L17 17.9L14 20L15.1 16.6L12.2 14.5H15.8L17 11Z" fill="#C69C6D"/>
                <path d="M17 21V33M17 25C14.5 24 12.5 22 12 20M17 25C19.5 24 21.5 22 22 20M17 29C14.5 28 13 26.5 12.5 25M17 29C19.5 28 21 26.5 21.5 25" stroke="#C69C6D" stroke-width="1.2" stroke-linecap="round"/>
            </svg>

            <div class="brand-divider"></div>

            <!-- Emblema -->
            <svg width="38" height="40" viewBox="0 0 38 40" fill="none" xmlns="http://www.w3.org/2000/svg" aria-hidden="true">
                <path d="M19 36C11 35 5 29 4 20H14M19 36C27 35 33 29 34 20H24" stroke="#C2996D" stroke-width="1.2" stroke-linecap="round"/>
                <path d="M7 20C8 27 12.5 32 19 33.5C25.5 32 30 27 31 20" stroke="#71785B" stroke-width="1.1"/>
                <path d="M10 15H15V9C15 6.8 16.8 5 19 5C21.2 5 23 6.8 23 9V15H28" stroke="#71785B" stroke-width="1.2" stroke-linecap="round"/>
                <path d="M19 11V33M15.5 18.5C15.5 22 17 25 19 27C21 25 22.5 22 22.5 18.5" stroke="#C2996D" stroke-width="1.2" stroke-linecap="round"/>
                <circle cx="11" cy="11" r="2" stroke="#C2996D" stroke-width="1"/>
                <circle cx="27" cy="11" r="2" stroke="#C2996D" stroke-width="1"/>
            </svg>

            <div class="brand-text-block">
                <span class="brand-morelos">MORELOS</span>
                <span class="brand-slogan">LA TIERRA QUE NOS UNE</span>
                <span class="brand-gov">GOBIERNO DEL ESTADO</span>
                <span class="brand-years">2024 - 2030</span>
            </div>
        </div>

        <div class="sidebar-role">Magistrado</div>

        <nav aria-label="Navegación principal">
            <ul class="nav-list">
                <li>
                    <a href="#" class="nav-link">
                        <!-- Icono Inicio -->
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                            <path d="M3 10.5L12 3l9 7.5" />
                            <path d="M5 9.5V20a1 1 0 0 0 1 1h4v-6h4v6h4a1 1 0 0 0 1-1V9.5" />
                        </svg>
                        <span>Inicio</span>
                    </a>
                </li>
                <li>
                    <a href="#" class="nav-link active" aria-current="page">
                        <!-- Icono Carpeta -->
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                            <path d="M3 7a2 2 0 0 1 2-2h4l2 2h8a2 2 0 0 1 2 2v8a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V7z" />
                        </svg>
                        <span>Tocas recibidos</span>
                    </a>
                </li>
                <li>
                    <a href="#" class="nav-link">
                        <!-- Icono Calendario -->
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                            <rect x="3" y="5" width="18" height="16" rx="2" />
                            <path d="M16 3v4M8 3v4M3 10h18" />
                            <path d="M8 14h2M14 14h2M8 18h2M14 18h2" />
                        </svg>
                        <span>Agenda de audiencias</span>
                    </a>
                </li>
            </ul>
        </nav>
    </div>

    <div class="sidebar-bottom">
        <div class="session-status">
            <span class="status-dot" aria-hidden="true"></span>
            <span>Sesión institucional segura</span>
        </div>

        <div class="user-profile">
            <!-- Icono Usuario -->
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                <circle cx="12" cy="8" r="4" />
                <path d="M4 20c0-3.5 3.6-6 8-6s8 2.5 8 6" />
            </svg>
            <div class="user-info">
                <span class="user-name">Elena Hernández</span>
                <span class="user-title">Magistrada · Primera Sala</span>
            </div>
        </div>

        <button type="button" class="btn-role">Ver rol Administración</button>

        <div class="prototype-note">Prototipo · Datos de ejemplo</div>

        <button type="button" class="btn-logout">Cerrar sesión</button>
    </div>
</aside>

<!-- CONTENIDO PRINCIPAL -->
<div class="main-wrapper">
    <!-- Barra superior -->
    <header class="topbar">
        <div class="topbar-left">
            <span class="topbar-title">Sistema de gestión judicial</span>
            <span class="topbar-sep">/</span>
            <span class="topbar-section">Tocas</span>
        </div>
        <div class="topbar-right">
            <span class="access-label">Acceso restringido</span>
            <button type="button" class="icon-btn" aria-label="Notificaciones">
                <!-- Icono Campana -->
                <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                    <path d="M18 8A6 6 0 0 0 6 8c0 7-3 9-3 9h18s-3-2-3-9" />
                    <path d="M13.73 21a2 2 0 0 1-3.46 0" />
                </svg>
            </button>
            <span class="locale-badge">MX</span>
        </div>
    </header>

    <!-- Área de contenido -->
    <main class="content">
        <div class="page-eyebrow">PRIMERA SALA CIVIL · DISTRITO CENTRO</div>

        <div class="page-header-row">
            <h1 class="page-title">Tocas recibidos</h1>
            <span class="page-date">19 nov 2026</span>
        </div>

        <p class="page-subtitle">Consulta el expediente de cada toca y programa sus audiencias.</p>

        <!-- Tarjetas KPI -->
        <section class="kpi-grid" aria-label="Resumen mensual">
            <div class="kpi-card">
                <span class="kpi-label">Recibidos este mes</span>
                <span class="kpi-value">24</span>
            </div>
            <div class="kpi-card">
                <span class="kpi-label">Pendientes de fecha</span>
                <span class="kpi-value">08</span>
            </div>
            <div class="kpi-card">
                <span class="kpi-label">Resueltos este mes</span>
                <span class="kpi-value">06</span>
            </div>
        </section>

        <!-- Buscador y filtros -->
        <section class="toolbar" aria-label="Búsqueda y filtros">
            <div class="search-box">
                <!-- Icono Lupa -->
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                    <circle cx="11" cy="11" r="7" />
                    <path d="M20 20l-3.5-3.5" />
                </svg>
                <input type="search" placeholder="Buscar por número de toca u órgano de origen" aria-label="Buscar por número de toca u órgano de origen" />
            </div>

            <button type="button" class="filter-btn">
                <span>Estado: todos</span>
                <svg viewBox="0 0 12 12" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                    <path d="M3 4.5l3 3 3-3" />
                </svg>
            </button>

            <button type="button" class="filter-btn">
                <span>Materia: civil</span>
                <svg viewBox="0 0 12 12" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                    <path d="M3 4.5l3 3 3-3" />
                </svg>
            </button>

            <button type="button" class="filter-btn">
                <span>Noviembre 2026</span>
                <svg viewBox="0 0 12 12" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                    <path d="M3 4.5l3 3 3-3" />
                </svg>
            </button>
        </section>

        <!-- Tabla de tocas -->
        <section class="table-card" aria-label="Listado de tocas">
            <div class="table-card-header">
                <h2 class="table-card-title">Listado de tocas</h2>
                <span class="table-card-count">24 tocas en noviembre</span>
            </div>

            <div class="table-responsive">
                <table>
                    <thead>
                    <tr>
                        <th>TOCA</th>
                        <th>ASUNTO</th>
                        <th>ÓRGANO DE ORIGEN</th>
                        <th>RECIBIDO</th>
                        <th>ESTADO</th>
                        <th>AUDIENCIA</th>
                        <th>ACCIÓN</th>
                    </tr>
                    </thead>
                    <tbody>
                    <tr>
                        <td class="toca-id">00482/2026</td>
                        <td>Apelación civil</td>
                        <td>Juzgado 3.° Civil</td>
                        <td>19 nov 2026</td>
                        <td><span class="badge badge-amber">Por programar</span></td>
                        <td>Sin programar</td>
                        <td>
                            <a href="#" class="action-link">
                                <span>Ver</span>
                                <span aria-hidden="true">→</span>
                            </a>
                        </td>
                    </tr>
                    <tr>
                        <td class="toca-id">00479/2026</td>
                        <td>Apelación civil</td>
                        <td>Juzgado 1.° Civil</td>
                        <td>18 nov 2026</td>
                        <td><span class="badge badge-green">Programada</span></td>
                        <td>20 nov · 09:00 h</td>
                        <td>
                            <a href="#" class="action-link">
                                <span>Ver</span>
                                <span aria-hidden="true">→</span>
                            </a>
                        </td>
                    </tr>
                    <tr>
                        <td class="toca-id">00473/2026</td>
                        <td>Queja</td>
                        <td>Juzgado 5.° Civil</td>
                        <td>18 nov 2026</td>
                        <td><span class="badge badge-green">En revisión</span></td>
                        <td>Sin programar</td>
                        <td>
                            <a href="#" class="action-link">
                                <span>Ver</span>
                                <span aria-hidden="true">→</span>
                            </a>
                        </td>
                    </tr>
                    <tr>
                        <td class="toca-id">00465/2026</td>
                        <td>Apelación civil</td>
                        <td>Juzgado 2.° Civil</td>
                        <td>17 nov 2026</td>
                        <td><span class="badge badge-green">Programada</span></td>
                        <td>19 nov · 12:00 h</td>
                        <td>
                            <a href="#" class="action-link">
                                <span>Ver</span>
                                <span aria-hidden="true">→</span>
                            </a>
                        </td>
                    </tr>
                    <tr>
                        <td class="toca-id">00458/2026</td>
                        <td>Apelación civil</td>
                        <td>Juzgado 4.° Civil</td>
                        <td>16 nov 2026</td>
                        <td><span class="badge badge-gray">Resuelto</span></td>
                        <td>Concluido</td>
                        <td>
                            <a href="#" class="action-link">
                                <span>Ver</span>
                                <span aria-hidden="true">→</span>
                            </a>
                        </td>
                    </tr>
                    <tr>
                        <td class="toca-id">00451/2026</td>
                        <td>Queja</td>
                        <td>Juzgado 3.° Civil</td>
                        <td>16 nov 2026</td>
                        <td><span class="badge badge-green">Programada</span></td>
                        <td>19 nov · 10:00 h</td>
                        <td>
                            <a href="#" class="action-link">
                                <span>Ver</span>
                                <span aria-hidden="true">→</span>
                            </a>
                        </td>
                    </tr>
                    </tbody>
                </table>
            </div>

            <div class="table-footer">
                <span class="showing-text">Mostrando 1–6 de 24 tocas</span>

                <nav class="pagination" aria-label="Paginación">
                    <a href="#" class="page-nav">Anterior</a>
                    <a href="#" class="page-btn active" aria-current="page">1</a>
                    <a href="#" class="page-btn">2</a>
                    <a href="#" class="page-btn">3</a>
                    <a href="#" class="page-btn">4</a>
                    <a href="#" class="page-nav next">Siguiente <span aria-hidden="true">→</span></a>
                </nav>
            </div>
        </section>

        <p class="confidential-note">
            La información de los expedientes es confidencial. Uso exclusivo de personal autorizado.
        </p>
    </main>
</div>

</body>
</html>