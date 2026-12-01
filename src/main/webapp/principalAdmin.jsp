<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Panel de Control — Gobierno del Estado de Morelos</title>
    <style>
        :root {
            --bg-page: #F1EFE7;
            --sidebar-bg: #4B5E43;
            --topbar-bg: #4A5D45;
            --primary: #4A5D45;
            --primary-hover: #3D4A38;
            --gold: #B89B5E;
            --gold-accent: #B89758;
            --nav-active-bg: #F5F3EC;
            --card-bg: #FFFFFF;
            --border-light: #E3E3DB;
            --border-sidebar: #DFDFD6;
            --border-btn: #D5D2C8;
            --text-dark: #28362B;
            --text-muted: #5D5E5F;
            --text-topbar-muted: #C6CFC3;
            --shadow-card: 0 2px 6px rgba(40, 54, 43, 0.06);
        }

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Oxygen, Ubuntu, Cantarell, sans-serif;
            background-color: var(--bg-page);
            color: var(--text-dark);
            min-height: 100vh;
            display: flex;
        }

        /* ================= SIDEBAR ================= */
        .sidebar {
            width: 244px;
            min-height: 100vh;
            background-color: var(--sidebar-bg);
            border-right: 1px solid var(--border-sidebar);
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            padding: 29px 21px 25px;
            flex-shrink: 0;
            color: #FFFFFF;
        }

        .sidebar-logo {
            width: 190px;
            height: 45px;
            display: flex;
            align-items: center;
            gap: 10px;
            margin-bottom: 24px;
            border-bottom: 1px solid rgba(197, 155, 108, 0.35);
            padding-bottom: 12px;
        }

        .logo-title {
            font-size: 14px;
            font-weight: 700;
            letter-spacing: 0.08em;
            color: #F5F3EC;
            line-height: 1.1;
        }

        .logo-subtitle {
            font-size: 9px;
            color: #C2996D;
            letter-spacing: 0.06em;
            text-transform: uppercase;
        }

        .nav-section-label {
            font-size: 11px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.08em;
            color: var(--gold);
            margin-bottom: 10px;
            padding-left: 4px;
        }

        .nav-list {
            list-style: none;
            display: flex;
            flex-direction: column;
            gap: 8px;
        }

        .nav-item a {
            display: flex;
            align-items: center;
            gap: 12px;
            height: 44px;
            padding: 0 14px;
            border-radius: 6px;
            text-decoration: none;
            font-size: 14px;
            font-weight: 500;
            color: var(--nav-active-bg);
            transition: background-color 0.2s ease, color 0.2s ease;
        }

        .nav-item a:hover {
            background-color: rgba(245, 243, 236, 0.12);
        }

        .nav-item.active a {
            background-color: var(--nav-active-bg);
            color: var(--sidebar-bg);
            font-weight: 600;
        }

        .nav-icon {
            width: 18px;
            height: 18px;
            flex-shrink: 0;
        }

        .sidebar-footer {
            display: flex;
            flex-direction: column;
            gap: 14px;
            margin-top: 40px;
        }

        .status-line {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 12px;
            color: #FFFFFF;
        }

        .status-dot {
            width: 8px;
            height: 8px;
            border-radius: 50%;
            background-color: #FFFFFF;
            flex-shrink: 0;
        }

        .user-profile {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .user-avatar {
            width: 28px;
            height: 28px;
            border-radius: 50%;
            border: 1.5px solid #FFFFFF;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #FFFFFF;
            flex-shrink: 0;
        }

        .user-avatar svg {
            width: 15px;
            height: 15px;
        }

        .user-info {
            display: flex;
            flex-direction: column;
            line-height: 1.25;
        }

        .user-name {
            font-size: 13px;
            font-weight: 600;
            color: #FFFFFF;
        }

        .user-role {
            font-size: 11px;
            color: rgba(255, 255, 255, 0.8);
        }

        .sidebar-btn-primary {
            width: 141px;
            height: 44px;
            background-color: #FFFFFF;
            color: var(--primary);
            border: 1px solid var(--border-sidebar);
            border-radius: 7px;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            transition: background-color 0.2s ease;
        }

        .sidebar-btn-primary:hover {
            background-color: var(--nav-active-bg);
        }

        .sidebar-helper {
            font-size: 11px;
            color: rgba(255, 255, 255, 0.85);
        }

        .sidebar-btn-secondary {
            width: 129px;
            height: 39px;
            background-color: #FFFFFF;
            color: var(--primary-hover);
            border: 1px solid var(--border-btn);
            border-radius: 8px;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            transition: background-color 0.2s ease;
        }

        .sidebar-btn-secondary:hover {
            background-color: var(--nav-active-bg);
        }

        /* ================= MAIN LAYOUT ================= */
        .main-wrapper {
            flex: 1;
            display: flex;
            flex-direction: column;
            min-width: 0;
        }

        /* Top Header Bar */
        .topbar {
            height: 80px;
            background-color: var(--topbar-bg);
            padding: 0 32px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            color: #FFFFFF;
        }

        .breadcrumb {
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 14px;
        }

        .breadcrumb-sep {
            color: var(--text-topbar-muted);
        }

        .topbar-right {
            display: flex;
            align-items: center;
            gap: 16px;
            font-size: 14px;
        }

        .bell-icon {
            width: 18px;
            height: 18px;
            color: #FFFFFF;
            cursor: pointer;
        }

        /* Page Content */
        .content {
            padding: 32px;
            max-width: 1196px;
            width: 100%;
        }

        /* Page Header */
        .page-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 20px;
            margin-bottom: 31px;
        }

        .page-eyebrow {
            font-size: 12px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.06em;
            color: var(--primary);
            margin-bottom: 4px;
        }

        .page-title {
            font-size: 28px;
            font-weight: 700;
            color: var(--text-dark);
            margin-bottom: 6px;
        }

        .page-subtitle {
            font-size: 14px;
            color: var(--text-muted);
        }

        .btn-primary {
            min-width: 172px;
            height: 43px;
            padding: 0 20px;
            background-color: var(--primary);
            color: #FFFFFF;
            border: none;
            border-radius: 7px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            transition: background-color 0.2s ease;
        }

        .btn-primary:hover {
            background-color: var(--primary-hover);
        }

        .btn-icon {
            width: 16px;
            height: 16px;
            flex-shrink: 0;
        }

        /* KPI Grid */
        .kpi-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 16px;
            margin-bottom: 31px;
        }

        .kpi-card {
            background-color: var(--card-bg);
            border: 1px solid var(--border-light);
            border-radius: 10px;
            padding: 21px;
            min-height: 139px;
            box-shadow: var(--shadow-card);
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .kpi-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 8px;
        }

        .kpi-label {
            font-size: 13px;
            font-weight: 500;
            color: var(--text-muted);
        }

        .kpi-accent {
            width: 10px;
            height: 10px;
            border-radius: 50%;
            background-color: var(--gold-accent);
            flex-shrink: 0;
        }

        .kpi-value {
            font-size: 32px;
            font-weight: 700;
            color: var(--primary);
            line-height: 1.1;
            margin: 10px 0 6px;
        }

        .kpi-meta {
            font-size: 12px;
            color: var(--text-muted);
        }

        /* Main Progress Card */
        .detail-card {
            background-color: var(--card-bg);
            border: 1px solid var(--border-light);
            border-radius: 10px;
            padding: 25px;
            min-height: 323px;
            box-shadow: var(--shadow-card);
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .detail-title {
            font-size: 20px;
            font-weight: 700;
            color: var(--text-dark);
            margin-bottom: 14px;
        }

        .detail-highlight {
            font-size: 28px;
            font-weight: 700;
            color: var(--primary);
            margin-bottom: 10px;
        }

        .detail-description {
            font-size: 14px;
            color: var(--text-muted);
            margin-bottom: 18px;
        }

        .progress-track {
            width: 100%;
            height: 8px;
            background-color: var(--bg-page);
            border-radius: 4px;
            overflow: hidden;
            margin-bottom: 20px;
        }

        .progress-fill {
            width: 81.4%;
            height: 100%;
            background-color: var(--primary);
            border-radius: 4px;
        }

        .detail-note {
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 13px;
            color: var(--text-muted);
            margin-bottom: 24px;
        }

        .detail-note-dot {
            width: 9px;
            height: 9px;
            border-radius: 50%;
            background-color: var(--gold-accent);
            flex-shrink: 0;
        }

        .btn-outline {
            width: 175px;
            height: 42px;
            background-color: #FFFFFF;
            color: var(--primary);
            border: 1px solid var(--border-light);
            border-radius: 6px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            transition: background-color 0.2s ease, border-color 0.2s ease;
        }

        .btn-outline:hover {
            background-color: var(--nav-active-bg);
            border-color: var(--border-btn);
        }

        .footer-caption {
            margin-top: 24px;
            font-size: 12px;
            color: var(--text-muted);
        }

        /* Responsive */
        @media (max-width: 1100px) {
            .kpi-grid {
                grid-template-columns: repeat(2, 1fr);
            }
        }

        @media (max-width: 768px) {
            body {
                flex-direction: column;
            }
            .sidebar {
                width: 100%;
                min-height: auto;
            }
            .page-header {
                flex-direction: column;
                align-items: flex-start;
            }
            .kpi-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>

<!-- Barra lateral -->
<aside class="sidebar">
    <div>
        <div class="sidebar-logo">
            <div>
                <div class="logo-title">MORELOS</div>
                <div class="logo-subtitle">Gobierno del Estado 2024–2030</div>
            </div>
        </div>

        <div class="nav-section-label">Navegación</div>
        <nav>
            <ul class="nav-list">
                <li class="nav-item active">
                    <a href="#">
                        <svg class="nav-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M3 10.5L12 3l9 7.5"></path>
                            <path d="M5 9.5V21h14V9.5"></path>
                            <path d="M9 21v-6h6v6"></path>
                        </svg>
                        <span>Inicio</span>
                    </a>
                </li>
                <li class="nav-item">
                    <a href="#">
                        <svg class="nav-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M3 7a2 2 0 0 1 2-2h4l2 2h8a2 2 0 0 1 2 2v9a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V7z"></path>
                        </svg>
                        <span>Registros</span>
                    </a>
                </li>
                <li class="nav-item">
                    <a href="#">
                        <svg class="nav-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <line x1="18" y1="20" x2="18" y2="10"></line>
                            <line x1="12" y1="20" x2="12" y2="4"></line>
                            <line x1="6" y1="20" x2="6" y2="14"></line>
                        </svg>
                        <span>Reportes</span>
                    </a>
                </li>
                <li class="nav-item">
                    <a href="#">
                        <svg class="nav-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <circle cx="12" cy="12" r="3"></circle>
                            <path d="M19.4 15a1.65 1.65 0 0 0 .33 1.82l.06.06a2 2 0 0 1-2.83 2.83l-.06-.06a1.65 1.65 0 0 0-1.82-.33 1.65 1.65 0 0 0-1 1.51V21a2 2 0 0 1-4 0v-.09A1.65 1.65 0 0 0 9 19.4a1.65 1.65 0 0 0-1.82.33l-.06.06a2 2 0 0 1-2.83-2.83l.06-.06a1.65 1.65 0 0 0 .33-1.82 1.65 1.65 0 0 0-1.51-1H3a2 2 0 0 1 0-4h.09A1.65 1.65 0 0 0 4.6 9a1.65 1.65 0 0 0-.33-1.82l-.06-.06a2 2 0 0 1 2.83-2.83l.06.06a1.65 1.65 0 0 0 1.82.33H9a1.65 1.65 0 0 0 1-1.51V3a2 2 0 0 1 4 0v.09a1.65 1.65 0 0 0 1 1.51 1.65 1.65 0 0 0 1.82-.33l.06-.06a2 2 0 0 1 2.83 2.83l-.06.06a1.65 1.65 0 0 0-.33 1.82V9a1.65 1.65 0 0 0 1.51 1H21a2 2 0 0 1 0 4h-.09a1.65 1.65 0 0 0-1.51 1z"></path>
                        </svg>
                        <span>Configuración</span>
                    </a>
                </li>
            </ul>
        </nav>
    </div>

    <div class="sidebar-footer">
        <div class="status-line">
            <span class="status-dot"></span>
            <span>Sistema en línea</span>
        </div>

        <div class="user-profile">
            <div class="user-avatar">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <circle cx="12" cy="8" r="4"></circle>
                    <path d="M4 20c0-4 3.6-7 8-7s8 3 8 7"></path>
                </svg>
            </div>
            <div class="user-info">
                <span class="user-name">Usuario</span>
                <span class="user-role">Administrador</span>
            </div>
        </div>

        <button class="sidebar-btn-primary" type="button">Acción rápida</button>
        <div class="sidebar-helper">Sesión activa</div>
        <button class="sidebar-btn-secondary" type="button">Cerrar sesión</button>
    </div>
</aside>

<!-- Contenido principal -->
<div class="main-wrapper">
    <header class="topbar">
        <div class="breadcrumb">
            <span>Portal Institucional</span>
            <span class="breadcrumb-sep">/</span>
            <strong>Panel Principal</strong>
        </div>
        <div class="topbar-right">
            <span>Ejercicio 2026</span>
            <svg class="bell-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-label="Notificaciones">
                <path d="M18 8a6 6 0 0 0-12 0c0 7-3 9-3 9h18s-3-2-3-9"></path>
                <path d="M13.73 21a2 2 0 0 1-3.46 0"></path>
            </svg>
        </div>
    </header>

    <main class="content">
        <!-- Encabezado de página -->
        <section class="page-header">
            <div>
                <div class="page-eyebrow">Resumen General</div>
                <h1 class="page-title">Tablero de Seguimiento</h1>
                <p class="page-subtitle">Consulta los indicadores clave y el avance actualizado de la gestión.</p>
            </div>
            <button class="btn-primary" type="button">
                <svg class="btn-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round">
                    <line x1="12" y1="5" x2="12" y2="19"></line>
                    <line x1="5" y1="12" x2="19" y2="12"></line>
                </svg>
                <span>Nuevo registro</span>
            </button>
        </section>

        <!-- 4 Tarjetas KPI -->
        <section class="kpi-grid">
            <article class="kpi-card">
                <div class="kpi-header">
                    <span class="kpi-label">Indicador 1</span>
                    <span class="kpi-accent"></span>
                </div>
                <div class="kpi-value">128</div>
                <div class="kpi-meta">Actualizado hoy</div>
            </article>

            <article class="kpi-card">
                <div class="kpi-header">
                    <span class="kpi-label">Indicador 2</span>
                    <span class="kpi-accent"></span>
                </div>
                <div class="kpi-value">45</div>
                <div class="kpi-meta">En proceso</div>
            </article>

            <article class="kpi-card">
                <div class="kpi-header">
                    <span class="kpi-label">Indicador 3</span>
                    <span class="kpi-accent"></span>
                </div>
                <div class="kpi-value">81%</div>
                <div class="kpi-meta">Meta alcanzada</div>
            </article>

            <article class="kpi-card">
                <div class="kpi-header">
                    <span class="kpi-label">Indicador 4</span>
                    <span class="kpi-accent"></span>
                </div>
                <div class="kpi-value">12</div>
                <div class="kpi-meta">Pendientes de revisión</div>
            </article>
        </section>

        <!-- Tarjeta principal con barra de progreso -->
        <section class="detail-card">
            <div>
                <h2 class="detail-title">Avance Global del Programa</h2>
                <div class="detail-highlight">81.4%</div>
                <p class="detail-description">
                    Progreso acumulado respecto a los objetivos programados para el periodo actual.
                </p>

                <div class="progress-track" role="progressbar" aria-valuenow="81" aria-valuemin="0" aria-valuemax="100">
                    <div class="progress-fill"></div>
                </div>

                <div class="detail-note">
                    <span class="detail-note-dot"></span>
                    <span>Nota informativa o estado de la última actualización registrada.</span>
                </div>
            </div>

            <div>
                <button class="btn-outline" type="button">Ver detalle completo</button>
            </div>
        </section>

        <p class="footer-caption">
            Gobierno del Estado de Morelos - Información de uso institucional.
        </p>
    </main>
</div>

</body>
</html>