<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sistema de gestión judicial - Inicio</title>
    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif;
            background-color: #F1EFE7;
            color: #28362B;
            min-height: 100vh;
            display: flex;
        }

        /* ================= SIDEBAR ================= */
        .sidebar {
            width: 244px;
            min-width: 244px;
            background-color: #4B5E43;
            border-right: 1px solid #DFDFD6;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            padding: 24px 20px;
            min-height: 100vh;
        }

        .brand-logo {
            display: flex;
            align-items: center;
            gap: 10px;
            padding-bottom: 24px;
            margin-bottom: 12px;
        }

        .brand-emblem {
            width: 42px;
            height: 46px;
            border: 1px solid #C2996D;
            border-radius: 3px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #C2996D;
            font-size: 10px;
            font-weight: 700;
            text-align: center;
            flex-shrink: 0;
        }

        .brand-divider {
            width: 1px;
            height: 44px;
            background-color: #C59B6C;
            flex-shrink: 0;
        }

        .brand-text {
            display: flex;
            flex-direction: column;
            line-height: 1.15;
        }

        .brand-title {
            font-size: 16px;
            font-weight: 700;
            letter-spacing: 0.08em;
            color: #71785B;
        }

        .brand-subtitle {
            font-size: 7.5px;
            font-weight: 600;
            letter-spacing: 0.06em;
            color: #C2996D;
            margin-top: 2px;
            padding-bottom: 3px;
            border-bottom: 1px solid #C2996D;
        }

        .brand-meta {
            font-size: 6.5px;
            color: #C2996D;
            margin-top: 3px;
            letter-spacing: 0.04em;
        }

        .role-label {
            font-size: 12px;
            font-weight: 500;
            color: #C2996D;
            margin-bottom: 12px;
            padding-left: 2px;
        }

        .nav-menu {
            list-style: none;
            display: flex;
            flex-direction: column;
            gap: 8px;
        }

        .nav-link {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 11px 14px;
            border-radius: 6px;
            text-decoration: none;
            font-size: 14px;
            font-weight: 500;
            color: #F5F3EC;
        }

        .nav-link.active {
            background-color: #F5F3EC;
            color: #28362B;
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
            gap: 16px;
            margin-top: 40px;
        }

        .session-status {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 12px;
            color: #F5F3EC;
        }

        .status-dot {
            width: 8px;
            height: 8px;
            border-radius: 50%;
            background-color: #F5F3EC;
            display: inline-block;
        }

        .user-info {
            display: flex;
            align-items: flex-start;
            gap: 10px;
        }

        .user-icon {
            width: 18px;
            height: 18px;
            color: #F5F3EC;
            margin-top: 2px;
            flex-shrink: 0;
        }

        .user-name {
            font-size: 14px;
            font-weight: 600;
            color: #FFFFFF;
            line-height: 1.2;
        }

        .user-role {
            font-size: 12px;
            color: #C2996D;
            margin-top: 3px;
        }

        .btn-sidebar-white {
            background-color: #FFFFFF;
            color: #28362B;
            border: 1px solid #DFDFD6;
            border-radius: 7px;
            padding: 11px 16px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            text-align: center;
            width: 166px;
        }

        .prototype-note {
            font-size: 11.5px;
            color: #C6CFC3;
        }

        .btn-logout {
            background-color: #FFFFFF;
            color: #28362B;
            border: 1px solid #D5D2C8;
            border-radius: 8px;
            padding: 9px 16px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            text-align: center;
            width: 130px;
        }

        /* ================= MAIN LAYOUT ================= */
        .main-wrapper {
            flex: 1;
            display: flex;
            flex-direction: column;
            min-width: 0;
        }

        /* ================= TOP BAR ================= */
        .topbar {
            height: 80px;
            background-color: #4A5D45;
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
            font-size: 15px;
        }

        .breadcrumb-main {
            font-weight: 700;
            color: #FFFFFF;
        }

        .breadcrumb-sep {
            color: #C6CFC3;
        }

        .breadcrumb-current {
            font-weight: 400;
            color: #F5F3EC;
        }

        .topbar-right {
            display: flex;
            align-items: center;
            gap: 20px;
            font-size: 13px;
            color: #F5F3EC;
        }

        .bell-icon {
            width: 18px;
            height: 18px;
            color: #FFFFFF;
        }

        .locale-badge {
            font-weight: 700;
            color: #FFFFFF;
            font-size: 13px;
        }

        /* ================= CONTENT ================= */
        .content {
            padding: 32px;
            display: flex;
            flex-direction: column;
            gap: 24px;
            max-width: 1196px;
            width: 100%;
        }

        /* Header de bienvenida */
        .page-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 16px;
        }

        .page-eyebrow {
            font-size: 11px;
            font-weight: 700;
            letter-spacing: 0.04em;
            color: #3D4A38;
            text-transform: uppercase;
            margin-bottom: 6px;
        }

        .page-title {
            font-size: 32px;
            font-weight: 700;
            color: #28362B;
            line-height: 1.2;
            margin-bottom: 6px;
        }

        .page-subtitle {
            font-size: 14px;
            color: #5D5E5F;
        }

        .btn-primary {
            background-color: #4A5D45;
            color: #FFFFFF;
            border: none;
            border-radius: 7px;
            padding: 12px 20px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            white-space: nowrap;
        }

        /* KPI Cards */
        .kpi-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 16px;
        }

        .card {
            background-color: #FFFFFF;
            border: 1px solid #E3E3DB;
            border-radius: 10px;
            padding: 22px 24px;
        }

        .kpi-label {
            font-size: 13px;
            font-weight: 500;
            color: #5D5E5F;
            margin-bottom: 14px;
        }

        .kpi-value {
            font-size: 34px;
            font-weight: 700;
            color: #4A5D45;
            line-height: 1.1;
            margin-bottom: 14px;
        }

        .kpi-meta {
            font-size: 12px;
            color: #5D5E5F;
        }

        /* Middle Grid */
        .middle-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 16px;
            align-items: start;
        }

        .card-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 18px;
        }

        .card-title {
            font-size: 18px;
            font-weight: 700;
            color: #28362B;
        }

        .date-range {
            font-size: 11px;
            font-weight: 700;
            color: #3D4A38;
            letter-spacing: 0.03em;
        }

        /* Lista de próximas audiencias */
        .hearing-list {
            display: flex;
            flex-direction: column;
            gap: 16px;
        }

        .hearing-item {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 4px 0;
        }

        .hearing-left {
            display: flex;
            align-items: flex-start;
            gap: 28px;
        }

        .hearing-time-block {
            min-width: 56px;
        }

        .hearing-time {
            font-size: 19px;
            font-weight: 700;
            color: #4A5D45;
            line-height: 1.1;
        }

        .hearing-day {
            font-size: 10px;
            font-weight: 600;
            color: #5D5E5F;
            margin-top: 4px;
            text-transform: uppercase;
        }

        .hearing-title {
            font-size: 14px;
            font-weight: 700;
            color: #28362B;
            margin-bottom: 3px;
        }

        .hearing-meta {
            font-size: 12.5px;
            color: #5D5E5F;
        }

        .arrow-link {
            color: #28362B;
            text-decoration: none;
            font-size: 18px;
            line-height: 1;
        }

        /* Pendientes de programación */
        .pending-number {
            font-size: 44px;
            font-weight: 700;
            color: #4A5D45;
            line-height: 1.1;
            margin-top: 8px;
            margin-bottom: 20px;
        }

        .pending-desc {
            font-size: 13.5px;
            color: #5D5E5F;
            line-height: 1.5;
            margin-bottom: 24px;
            max-width: 480px;
        }

        /* Tabla Tocas de atención prioritaria */
        .btn-outline {
            background-color: #FFFFFF;
            color: #28362B;
            border: 1px solid #E3E3DB;
            border-radius: 6px;
            padding: 10px 16px;
            font-size: 13.5px;
            font-weight: 600;
            cursor: pointer;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }

        .table-container {
            width: 100%;
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        thead tr {
            background-color: #F7F7F3;
        }

        th {
            text-align: left;
            padding: 12px 14px;
            font-size: 11px;
            font-weight: 700;
            color: #5D5E5F;
            letter-spacing: 0.04em;
            text-transform: uppercase;
        }

        td {
            padding: 18px 14px;
            font-size: 13.5px;
            color: #5D5E5F;
            border-bottom: 1px solid #F1EFE7;
        }

        tbody tr:last-child td {
            border-bottom: none;
        }

        .toca-code {
            font-weight: 700;
            color: #28362B;
        }

        .badge {
            display: inline-block;
            padding: 5px 10px;
            border-radius: 4px;
            font-size: 12px;
            font-weight: 600;
        }

        .badge-warning {
            background-color: #F4EEDC;
            color: #75603A;
        }

        .badge-success {
            background-color: #EAF0E8;
            color: #4A5D45;
        }

        .action-link {
            color: #28362B;
            font-weight: 600;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }
    </style>
</head>
<body>

<!-- ================= SIDEBAR ================= -->

<aside class="sidebar">
    <div>
        <!-- Encabezado / Logo institucional (puedes reemplazar el bloque por tu <img> oficial) -->
        <div class="brand-logo">
            <div class="brand-emblem">ESCUDO</div>
            <div class="brand-divider"></div>
            <div class="brand-text">
                <span class="brand-title">MORELOS</span>
                <span class="brand-subtitle">LA TIERRA QUE NOS UNE</span>
                <span class="brand-meta">GOBIERNO DEL ESTADO · 2024 - 2030</span>
            </div>
        </div>

        <div class="role-label">Magistrado</div>

        <ul class="nav-menu">
            <li>
                <a href="#" class="nav-link active">
                    <svg class="nav-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M3 10.5L12 3l9 7.5"></path>
                        <path d="M5 9.5V21h14V9.5"></path>
                        <path d="M9 21v-6h6v6"></path>
                    </svg>
                    <span>Inicio</span>
                </a>
            </li>
            <li>
                <a href="#" class="nav-link">
                    <svg class="nav-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M3 7a2 2 0 0 1 2-2h4l2 2h8a2 2 0 0 1 2 2v9a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V7z"></path>
                    </svg>
                    <span>Tocas recibidos</span>
                </a>
            </li>
            <li>
                <a href="#" class="nav-link">
                    <svg class="nav-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <rect x="3" y="4" width="18" height="18" rx="2"></rect>
                        <line x1="16" y1="2" x2="16" y2="6"></line>
                        <line x1="8" y1="2" x2="8" y2="6"></line>
                        <line x1="3" y1="10" x2="21" y2="10"></line>
                    </svg>
                    <span>Agenda de audiencias</span>
                </a>
            </li>
        </ul>
    </div>

    <div class="sidebar-footer">
        <div class="session-status">
            <span class="status-dot"></span>
            <span>Sesión institucional segura</span>
        </div>

        <div class="user-info">
            <svg class="user-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                <circle cx="12" cy="8" r="4"></circle>
                <path d="M4 20c0-4 3.6-7 8-7s8 3 8 7"></path>
            </svg>
            <div>
                <div class="user-name">Elena Hernández</div>
                <div class="user-role">Magistrada · Primera Sala</div>
            </div>
        </div>

        <button type="button" class="btn-sidebar-white">Ver rol Administración</button>

        <div class="prototype-note">Prototipo · Datos de ejemplo</div>

        <button type="button" class="btn-logout">Cerrar sesión</button>
    </div>
</aside>

<!-- ================= MAIN WRAPPER ================= -->
<div class="main-wrapper">

    <!-- TOP BAR -->
    <header class="topbar">
        <div class="breadcrumb">
            <span class="breadcrumb-main">Sistema de gestión judicial</span>
            <span class="breadcrumb-sep">/</span>
            <span class="breadcrumb-current">Inicio</span>
        </div>

        <div class="topbar-right">
            <span>Acceso restringido</span>
            <svg class="bell-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                <path d="M18 8a6 6 0 0 0-12 0c0 7-3 9-3 9h18s-3-2-3-9"></path>
                <path d="M13.73 21a2 2 0 0 1-3.46 0"></path>
            </svg>
            <span class="locale-badge">MX</span>
        </div>
    </header>

    <!-- MAIN CONTENT -->
    <main class="content">

        <!-- Bienvenida -->
        <section class="page-header">
            <div>
                <div class="page-eyebrow">PRIMERA SALA CIVIL · DISTRITO CENTRO</div>
                <h1 class="page-title">Buen día, magistrada Hernández</h1>
                <p class="page-subtitle">Consulta tus asuntos pendientes y las próximas audiencias de tu sala.</p>
            </div>
            <a href="#" class="btn-primary">Ver tocas recibidos</a>
        </section>

        <!-- KPIs -->
        <section class="kpi-grid">
            <div class="card">
                <div class="kpi-label">Tocas recibidos</div>
                <div class="kpi-value">24</div>
                <div class="kpi-meta">Durante noviembre de 2026</div>
            </div>

            <div class="card">
                <div class="kpi-label">Por programar</div>
                <div class="kpi-value">08</div>
                <div class="kpi-meta">Pendientes de fecha de audiencia</div>
            </div>

            <div class="card">
                <div class="kpi-label">Próximas audiencias</div>
                <div class="kpi-value">03</div>
                <div class="kpi-meta">Hoy y mañana</div>
            </div>

            <div class="card">
                <div class="kpi-label">Tocas concluidos</div>
                <div class="kpi-value">148</div>
                <div class="kpi-meta">Acumulado del año</div>
            </div>
        </section>

        <!-- Fila intermedia -->
        <section class="middle-grid">

            <!-- Próximas audiencias -->
            <div class="card">
                <div class="card-header">
                    <h2 class="card-title">Próximas audiencias</h2>
                    <span class="date-range">19–20 NOV</span>
                </div>

                <div class="hearing-list">
                    <div class="hearing-item">
                        <div class="hearing-left">
                            <div class="hearing-time-block">
                                <div class="hearing-time">10:00</div>
                                <div class="hearing-day">HOY</div>
                            </div>
                            <div>
                                <div class="hearing-title">Toca 00451/2026</div>
                                <div class="hearing-meta">Primera Sala Civil · Presencial</div>
                            </div>
                        </div>
                        <a href="#" class="arrow-link" aria-label="Ver audiencia">→</a>
                    </div>

                    <div class="hearing-item">
                        <div class="hearing-left">
                            <div class="hearing-time-block">
                                <div class="hearing-time">12:00</div>
                                <div class="hearing-day">HOY</div>
                            </div>
                            <div>
                                <div class="hearing-title">Toca 00465/2026</div>
                                <div class="hearing-meta">Primera Sala Civil · Presencial</div>
                            </div>
                        </div>
                        <a href="#" class="arrow-link" aria-label="Ver audiencia">→</a>
                    </div>

                    <div class="hearing-item">
                        <div class="hearing-left">
                            <div class="hearing-time-block">
                                <div class="hearing-time">09:00</div>
                                <div class="hearing-day">MAÑANA</div>
                            </div>
                            <div>
                                <div class="hearing-title">Toca 00479/2026</div>
                                <div class="hearing-meta">Primera Sala Civil · Presencial</div>
                            </div>
                        </div>
                        <a href="#" class="arrow-link" aria-label="Ver audiencia">→</a>
                    </div>
                </div>
            </div>

            <!-- Pendientes de programación -->
            <div class="card">
                <div class="card-header">
                    <h2 class="card-title">Pendientes de programación</h2>
                </div>

                <div class="pending-number">08</div>
                <p class="pending-desc">
                    Revisa los tocas recibidos y asigna una fecha de audiencia para dar continuidad al proceso.
                </p>
                <a href="#" class="btn-primary">Revisar tocas pendientes →</a>
            </div>

        </section>

        <!-- Tocas de atención prioritaria -->
        <section class="card">
            <div class="card-header">
                <h2 class="card-title">Tocas de atención prioritaria</h2>
                <a href="#" class="btn-outline">Ver todos →</a>
            </div>

            <div class="table-container">
                <table>
                    <thead>
                    <tr>
                        <th>TOCA</th>
                        <th>ASUNTO</th>
                        <th>RECIBIDO</th>
                        <th>ESTADO</th>
                        <th>ACCIÓN</th>
                    </tr>
                    </thead>
                    <tbody>
                    <tr>
                        <td class="toca-code">00482/2026</td>
                        <td>Apelación civil</td>
                        <td>19 nov 2026</td>
                        <td><span class="badge badge-warning">Por programar</span></td>
                        <td><a href="#" class="action-link">Ver toca →</a></td>
                    </tr>
                    <tr>
                        <td class="toca-code">00479/2026</td>
                        <td>Apelación civil</td>
                        <td>18 nov 2026</td>
                        <td><span class="badge badge-success">Programada</span></td>
                        <td><a href="#" class="action-link">Ver toca →</a></td>
                    </tr>
                    <tr>
                        <td class="toca-code">00473/2026</td>
                        <td>Queja</td>
                        <td>18 nov 2026</td>
                        <td><span class="badge badge-success">En revisión</span></td>
                        <td><a href="#" class="action-link">Ver toca →</a></td>
                    </tr>
                    </tbody>
                </table>
            </div>
        </section>

    </main>
</div>

</body>
</html>