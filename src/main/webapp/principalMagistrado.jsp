<%--
  Created by IntelliJ IDEA.
  User: galil
  Date: 29/10/2026
  Time: 09:06 p. m.
  To change this template use File | Settings | File Templates.
--%>

<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestión Judicial - Panel de Magistratura</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        :root {
            --gob-verde: #1F3F25;
            --gob-verde-dark: #2F3F3B;
        }
        body {
            background-color: #f8f9fa;
            font-family: system-ui, -apple-system, "Segoe UI", Roboto, sans-serif;
        }
        .navbar-custom {
            background-color: var(--gob-verde);
        }
        .sidebar {
            min-height: calc(100vh - 56px);
            background-color: #F4F3EF;
            border-right: 1px solid #e9ecef;
        }
        .nav-link.active {
            background-color: #F4F3EF !important;
            color: var(--gob-verde) !important;
            font-weight: 600;
            border-radius: 8px;
        }
        .nav-link {
            color: #495057;
            border-radius: 8px;
            margin-bottom: 4px;
        }
        .nav-link:hover {
            background-color: #F4F3EF;
            color: var(--gob-verde);
        }
        .btn-guinda {
            background-color: var(--gob-verde);
            color: white;
        }
        .btn-guinda:hover {
            background-color: var(--gob-verde-dark);
            color: white;
        }
        .text-guinda {
            color: var(--gob-verde);
        }
        .timeline {
            position: relative;
            padding-left: 20px;
            border-left: 2px solid #F4F3EF;
        }
        .timeline-item {
            position: relative;
            margin-bottom: 1.5rem;
        }
        .timeline-item::before {
            content: "";
            position: absolute;
            left: -26px;
            top: 4px;
            width: 10px;
            height: 10px;
            border-radius: 50%;
            background-color: #D3C2A3 ;
        }
    </style>
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-dark navbar-custom px-3">
    <div class="container-fluid">
        <a class="navbar-brand d-flex align-items-center gap-3" href="#">
            <span class="fw-bold text-uppercase fs-6 border-end pe-3">GOBIERNO DEL ESTADO DE MORELOS</span>
            <div>
                <div class="fw-bold fs-6">Gestión judicial</div>
                <small class="text-white-50 d-block" style="font-size: 0.75rem;">Tocas y audiencias · Poder Judicial</small>
            </div>
        </a>

        <div class="d-flex align-items-center gap-3 ms-auto">
            <span class="badge bg-light text-dark text-uppercase px-2 py-1" style="font-size: 0.7rem;">ENTORNO DEMOSTRATIVO</span>
            <button class="btn btn-link text-white position-relative p-1">
                <i class="bi bi-bell fs-5"></i>
            </button>
            <div class="d-flex align-items-center gap-2 border-start ps-3 text-white">
                <div class="rounded-circle bg-secondary-subtle text-dark fw-bold d-flex align-items-center justify-content-center" style="width: 36px; height: 36px;">
                    LH
                </div>
                <div class="d-none d-md-block" style="font-size: 0.85rem;">
                    <div class="fw-bold leading-tight">Lucía Hernández</div>
                    <small class="text-white-50">Perfil: Magistrada/o</small>
                </div>
                <i class="bi bi-chevron-down ms-1"></i>
            </div>
        </div>
    </div>
</nav>

<div class="container-fluid">
    <div class="row">

        <div class="col-md-3 col-lg-2 sidebar p-3 d-flex flex-column justify-content-between">
            <div>
                <small class="text-muted text-uppercase fw-bold d-block mb-2" style="font-size: 0.7rem;">Espacio de Magistratura</small>
                <ul class="nav nav-pills flex-column mb-auto">
                    <li class="nav-item">
                        <a href="#" class="nav-link active d-flex align-items-center gap-2">
                            <i class="bi bi-grid-fill"></i> Inicio
                        </a>
                    </li>
                    <li class="nav-item">
                        <a href="#" class="nav-link d-flex align-items-center gap-2">
                            <i class="bi bi-folder2-open"></i> Tocas recibidos
                        </a>
                    </li>
                    <li class="nav-item">
                        <a href="#" class="nav-link d-flex align-items-center gap-2">
                            <i class="bi bi-calendar-event"></i> Agenda de audiencias
                        </a>
                    </li>
                    <li class="nav-item">
                        <a href="#" class="nav-link d-flex align-items-center gap-2">
                            <i class="bi bi-check-circle"></i> Casos concluidos
                        </a>
                    </li>
                </ul>

                <div class="mt-4 p-3 bg-light rounded-3">
                    <small class="text-muted text-uppercase fw-bold d-block mb-1" style="font-size: 0.65rem;">SALA ASIGNADA</small>
                    <div class="fw-bold text-dark" style="font-size: 0.85rem;">Sala 01 · Civil</div>
                    <small class="text-muted" style="font-size: 0.75rem;">Ciudad de México</small>
                </div>
            </div>

            <div class="pt-3 border-top">
                <a href="#" class="text-decoration-none text-muted d-flex align-items-center gap-2" style="font-size: 0.85rem;">
                    <i class="bi bi-question-circle"></i> Ayuda y soporte
                </a>
                <small class="text-muted d-block mt-2" style="font-size: 0.7rem;">
                    Versión de diseño 1.0 · Datos ficticios · Sin validez oficial
                </small>
            </div>
        </div>

        <main class="col-md-9 col-lg-10 ms-sm-auto px-md-4 py-4">

            <div class="d-flex justify-content-between align-items-start mb-3">
                <div>
                    <small class="text-muted">Inicio / Buen día, magistrada Hernández</small>
                    <h2 class="fw-bold text-dark mt-1">Buen día, magistrada Hernández</h2>
                    <span class="text-muted">Sala 01 · Civil · Ciudad de México</span>
                </div>
                <button class="btn btn-guinda d-flex align-items-center gap-2">
                    <i class="bi bi-folder2-open"></i>Ver tocas recibidos
                </button>
            </div>


            <div class="row g-3 mb-4">
                <div class="col-sm-6 col-xl-3">
                    <div class="card border-0 shadow-sm rounded-3 h-100 p-2">
                        <div class="card-body">
                            <div class="d-flex justify-content-between align-items-start text-muted mb-2">
                                <span>Tocas recibidos</span>
                                <i class="bi bi-folder-plus fs-5 text-guinda"></i>
                            </div>
                            <h2 class="fw-bold mb-1">24</h2>
                            <small class="text-muted">Octubre de 2026 · 3 sin revisar </small>
                        </div>
                    </div>
                </div>
                <div class="col-sm-6 col-xl-3">
                    <div class="card border-0 shadow-sm rounded-3 h-100 p-2">
                        <div class="card-body">
                            <div class="d-flex justify-content-between align-items-start text-muted mb-2">
                                <span>Por programar</span>
                                <i class="bi bi-calendar-plus fs-5 text-guinda"></i>
                            </div>
                            <h2 class="fw-bold mb-1">6</h2>
                            <small class="text-muted">Pendientes de fecha de audiencia</small>
                        </div>
                    </div>
                </div>
                <div class="col-sm-6 col-xl-3">
                    <div class="card border-0 shadow-sm rounded-3 h-100 p-2">
                        <div class="card-body">
                            <div class="d-flex justify-content-between align-items-start text-muted mb-2">
                                <span>Próximas audiencias</span>
                                <i class="bi bi-calendar-event fs-5 text-guinda"></i>
                            </div>
                            <h2 class="fw-bold mb-1">8</h2>
                            <small class="text-muted">Durante los siguientes 7 días</small>
                        </div>
                    </div>
                </div>
                <div class="col-sm-6 col-xl-3">
                    <div class="card border-0 shadow-sm rounded-3 h-100 p-2">
                        <div class="card-body">
                            <div class="d-flex justify-content-between align-items-start text-muted mb-2">
                                <span>Casos concluidos</span>
                                <i class="bi bi-check-circle fs-5 text-guinda"></i>
                            </div>
                            <h2 class="fw-bold mb-1">10</h2>
                            <small class="text-muted">Resoluciones cargadas este mes</small>
                        </div>
                    </div>
                </div>
            </div>

            <div class="row g-4 mb-4">
                <div class="col-lg-8">
                    <div class="card border-0 shadow-sm rounded-3">
                        <div class="card-body p-4">
                            <div class="d-flex justify-content-between align-items-center mb-3">
                                <div>
                                    <h5 class="fw-bold mb-0">Próximas audiencias</h5>
                                    <small class="text-muted">Hora del centro de México · UTC-6</small>
                                </div>
                                <a href="#" class="text-decoration-none fw-bold text-guinda" style="font-size: 0.85rem;">Ver agenda &rarr;</a>
                            </div>
                            <div class="table-responsive">
                                <table class="table align-middle mb-0">
                                    <thead class="bg-light text-muted small text-uppercase">
                                    <tr>
                                        <th>Fecha y hora </th>
                                        <th>Toca / Asunto</th>
                                        <th>Sala</th>
                                        <th>Acción</th>
                                    </tr>
                                    </thead>
                                    <tbody style="font-size: 0.88rem;">
                                    <tr>
                                        <td>
                                            <div class="fw-bold text-dark">Lun, 26 oct 2026</div>
                                            <div class="text-muted small">10:00 – 11:00 h</div>
                                        </td>
                                        <td>
                                            <div class="fw-bold">TOC-147/2026</div>
                                            <div class="text-muted small">Apelación civil</div>
                                        </td>
                                        <td>Sala 01</td>
                                        <td><a href="#" class="text-decoration-none fw-bold text-guinda" style="font-size: 0.85rem;">Ver detalle</a></td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <div class="fw-bold text-dark">Mar, 27 oct 2026</div>
                                            <div class="text-muted small">11:30 – 12:30 h</div>
                                        </td>
                                        <td>
                                            <div class="fw-bold">TOC-145/2026</div>
                                            <div class="text-muted small">Apelación civil</div>
                                        </td>
                                        <td>Sala 01</td>
                                        <td><a href="#" class="text-decoration-none fw-bold text-guinda" style="font-size: 0.85rem;">Ver detalle</a></td>
                                    </tr>
                                    <tr>
                                        <td>
                                            <div class="fw-bold text-dark">Mié, 28 oct 2026</div>
                                            <div class="text-muted small">12:00 – 13:00 h</div>
                                        </td>
                                        <td>
                                            <div class="fw-bold">TOC-142/2026</div>
                                            <div class="text-muted small">Apelación civil</div>
                                        </td>
                                        <td>Sala 01</td>
                                        <td><a href="#" class="text-decoration-none fw-bold text-guinda" style="font-size: 0.85rem;">Ver detalle</a></td>
                                    </tr>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                        </div>
                    </div>

                <div class="col-lg-4">
                    <div class="card border-0 shadow-sm rounded-3 h-100">
                        <div class="card-body p-4">
                            <h5 class="fw-bold mb-1">Atención pendiente</h5>
                            <small class="text-muted d-block mb-4">Prioridades de su sala</small>

                            <div class="d-flex gap-3 mb-4">
                                <div class="fs-4">
                                    <i class="bi bi-folder"></i>
                                </div>
                                <div>
                                    <h6 class="fw-bold mb-1 text-dark">3 tocas nuevos por revisar</h6>
                                    <p class="text-muted small mb-1" style="line-height: 1.3;">
                                        Revise la documentación recibida y programe la audiencia correspondiente.
                                    </p>
                                    <a href="#" class="text-decoration-none fw-bold text-guinda" style="font-size: 0.85rem;">Revisar tocas &rarr;</a>
                                </div>
                            </div>

                            <div class="d-flex gap-3 mb-4">
                                <div class="fs-4">
                                    <i class="bi bi-file-arrow-up"></i>
                                </div>
                                <div>
                                    <h6 class="fw-bold mb-1 text-dark">1 resultador por cargar</h6>
                                    <p class="text-muted small mb-1" style="line-height: 1.3;">
                                        TOC-140/2026 · Audiencia celebrada el 23 oct a las 09:00 h.
                                    </p>
                                    <a href="#" class="text-decoration-none fw-bold text-guinda" style="font-size: 0.85rem;">Subir resultado de audiencia &rarr;</a>
                                </div>
                            </div>

                            </div>
                        </div>
                    </div>
                </div>
            <div class="card border-0 shadow-sm rounded-3 mb-4">
                <div class="card-body p-4">
                    <div class="d-flex justify-content-between align-items-center mb-3">
                        <div>
                            <h5 class="fw-bold mb-0">Tocas de reciente recepción</h5>
                            <small class="text-muted">Últimos asuntos asignados a su sala</small>
                        </div>
                        <a href="#" class="text-decoration-none fw-bold text-guinda" style="font-size: 0.85rem;">Ver todos &rarr;</a>
                    </div>

                    <div class="table-responsive">
                        <table class="table align-middle mb-0">
                            <thead class="bg-light text-muted small text-uppercase">
                            <tr>
                                <th>TOCA</th>
                                <th>EXPEDIENTE DE ORIGEN</th>
                                <th>FECHA DE RECEPCIÓN</th>
                                <th>ESTADO</th>
                                <th>ACCIÓN</th>
                            </tr>
                            </thead>
                            <tbody style="font-size: 0.88rem;">
                            <tr>
                                <td class="fw-bold text-secondary">TOC-148/2026</td>
                                <td class="text-muted">EXP-482/2026</td>
                                <td class="text-dark">22 oct 2026</td>
                                <td>
                                    <span class="badge rounded-pill bg-success-subtle text-success border border-success-subtle px-3">• Recibido</span>
                                </td>
                                <td>
                                    <a href="#" class="text-decoration-none fw-bold text-guinda" style="font-size: 0.85rem;">Programar audiencia</a>
                                </td>
                            </tr>
                            <tr>
                                <td class="fw-bold text-secondary">TOC-146/2026</td>
                                <td class="text-muted">EXP-461/2026</td>
                                <td class="text-dark">21 oct 2026</td>
                                <td>
                                    <span class="badge rounded-pill bg-warning-subtle text-warning-emphasis border border-warning-subtle px-3">• En revisión</span>
                                </td>
                                <td>
                                    <a href="#" class="text-decoration-none fw-bold text-guinda" style="font-size: 0.85rem;">Ver detalle</a>
                                </td>
                            </tr>
                            <tr>
                                <td class="fw-bold text-secondary">TOC-143/2026</td>
                                <td class="text-muted">EXP-432/2026</td>
                                <td class="text-dark">19 oct 2026</td>
                                <td>
                                    <span class="badge rounded-pill bg-success-subtle text-success border border-success-subtle px-3">• Recibido</span>
                                </td>
                                <td>
                                    <a href="#" class="text-decoration-none fw-bold text-guinda" style="font-size: 0.85rem;">Ver detalle</a>
                                </td>
                            </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>


            <div class="d-flex justify-content-between align-items-center text-muted mt-4" style="font-size: 0.75rem;">
                <span>Propuesta de interfaz · Registros legales ficticios</span>
                <span>23 de octubre de 2026</span>
            </div>

        </main>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
