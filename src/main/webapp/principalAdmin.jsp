<%--
  Created by IntelliJ IDEA.
  User: simba
  Date: 29/10/2026
  Time: 07:18 p. m.
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestión Judicial - Panel de Administración</title>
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
                    AL
                </div>
                <div class="d-none d-md-block" style="font-size: 0.85rem;">
                    <div class="fw-bold leading-tight">Ana López</div>
                    <small class="text-white-50">Perfil: Admin</small>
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
                <small class="text-muted text-uppercase fw-bold d-block mb-2" style="font-size: 0.7rem;">ADMINISTRACIÓN</small>
                <ul class="nav nav-pills flex-column mb-auto">
                    <li class="nav-item">
                        <a href="#" class="nav-link active d-flex align-items-center gap-2">
                            <i class="bi bi-grid-fill"></i> Inicio
                        </a>
                    </li>
                    <li class="nav-item">
                        <a href="#" class="nav-link d-flex align-items-center gap-2">
                            <i class="bi bi-bank"></i> Salas y magistrados
                        </a>
                    </li>
                    <li class="nav-item">
                        <a href="#" class="nav-link d-flex align-items-center gap-2">
                            <i class="bi bi-bar-chart"></i> Reportes
                        </a>
                    </li>
                </ul>

                <div class="mt-4 p-3 bg-light rounded-3">
                    <small class="text-muted text-uppercase fw-bold d-block mb-1" style="font-size: 0.65rem;">ÁMBITO DE ACCESO</small>
                    <div class="fw-bold text-dark" style="font-size: 0.85rem;">Administración general</div>
                    <small class="text-muted" style="font-size: 0.75rem;">Salas y personal judicial</small>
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
                    <small class="text-muted">Inicio / Panel de administración</small>
                    <h2 class="fw-bold text-dark mt-1">Panel de administración</h2>
                    <span class="text-muted">Supervisión de salas, adscripciones y actividad judicial.</span>
                </div>
                <button class="btn btn-guinda d-flex align-items-center gap-2">
                    <i class="bi bi-bank"></i> Gestionar salas
                </button>
            </div>

            <div class="d-flex justify-content-between align-items-center mb-3">
                <span class="text-muted fw-semibold">Vista general institucional</span>
                <button class="btn btn-outline-secondary btn-sm d-flex align-items-center gap-2 bg-white">
                    <i class="bi bi-calendar3"></i> Octubre de 2026 <i class="bi bi-chevron-down"></i>
                </button>
            </div>

            <div class="row g-3 mb-4">
                <div class="col-sm-6 col-xl-3">
                    <div class="card border-0 shadow-sm rounded-3 h-100 p-2">
                        <div class="card-body">
                            <div class="d-flex justify-content-between align-items-start text-muted mb-2">
                                <span>Salas registradas</span>
                                <i class="bi bi-bank fs-5 text-guinda"></i>
                            </div>
                            <h2 class="fw-bold mb-1">12</h2>
                            <small class="text-muted">12 activas en el catálogo</small>
                        </div>
                    </div>
                </div>
                <div class="col-sm-6 col-xl-3">
                    <div class="card border-0 shadow-sm rounded-3 h-100 p-2">
                        <div class="card-body">
                            <div class="d-flex justify-content-between align-items-start text-muted mb-2">
                                <span>Magistrados/as registrados</span>
                                <i class="bi bi-people fs-5 text-guinda"></i>
                            </div>
                            <h2 class="fw-bold mb-1">12</h2>
                            <small class="text-muted">Personal con acceso vigente</small>
                        </div>
                    </div>
                </div>
                <div class="col-sm-6 col-xl-3">
                    <div class="card border-0 shadow-sm rounded-3 h-100 p-2">
                        <div class="card-body">
                            <div class="d-flex justify-content-between align-items-start text-muted mb-2">
                                <span>Salas con adscripción</span>
                                <i class="bi bi-person-check fs-5 text-guinda"></i>
                            </div>
                            <h2 class="fw-bold mb-1">11 de 12</h2>
                            <small class="text-muted">1 sala pendiente de asignación</small>
                        </div>
                    </div>
                </div>
                <div class="col-sm-6 col-xl-3">
                    <div class="card border-0 shadow-sm rounded-3 h-100 p-2">
                        <div class="card-body">
                            <div class="d-flex justify-content-between align-items-start text-muted mb-2">
                                <span>Audiencias del mes</span>
                                <i class="bi bi-calendar-event fs-5 text-guinda"></i>
                            </div>
                            <h2 class="fw-bold mb-1">48</h2>
                            <small class="text-muted">32 realizadas · 16 programadas</small>
                        </div>
                    </div>
                </div>
            </div>

            <div class="alert alert-warning border-0 shadow-sm d-flex align-items-center gap-2 mb-4" style="background-color: #fffbeb; color: #92400e;">
                <i class="bi bi-info-circle-fill fs-5"></i>
                <div style="font-size: 0.88rem;">
                    Hay 1 sala sin magistrado/a. Complete la adscripción de Sala 12 para habilitar la recepción de tocas.
                </div>
            </div>

            <div class="row g-4 mb-4">
                <div class="col-lg-8">
                    <div class="card border-0 shadow-sm rounded-3">
                        <div class="card-body p-4">
                            <div class="d-flex justify-content-between align-items-center mb-3">
                                <div>
                                    <h5 class="fw-bold mb-0">Salas y adscripciones</h5>
                                    <small class="text-muted">Últimos registros actualizados</small>
                                </div>
                                <a href="#" class="text-decoration-none fw-bold text-guinda" style="font-size: 0.85rem;">Ver todas &rarr;</a>
                            </div>
                            <div class="table-responsive">
                                <table class="table table-hover align-middle mb-0">
                                    <thead class="table-light text-uppercase text-muted" style="font-size: 0.75rem;">
                                    <tr>
                                        <th>Sala</th>
                                        <th>Magistrado/a</th>
                                        <th>Ubicación</th>
                                        <th>Estado</th>
                                    </tr>
                                    </thead>
                                    <tbody style="font-size: 0.88rem;">
                                    <tr>
                                        <td class="fw-semibold">Sala 01 · Civil</td>
                                        <td>Lucía Hernández Ruiz</td>
                                        <td>Ciudad de México</td>
                                        <td><span class="badge rounded-pill bg-success-subtle text-success border border-success-subtle px-3">• Activa</span></td>
                                    </tr>
                                    <tr>
                                        <td class="fw-semibold">Sala 02 · Penal</td>
                                        <td>Javier Mendoza Ortiz</td>
                                        <td>Toluca, Edo. Méx.</td>
                                        <td><span class="badge rounded-pill bg-success-subtle text-success border border-success-subtle px-3">• Activa</span></td>
                                    </tr>
                                    <tr>
                                        <td class="fw-semibold">Sala 03 · Familiar</td>
                                        <td>Elena Torres Salgado</td>
                                        <td>Puebla, Puebla</td>
                                        <td><span class="badge rounded-pill bg-success-subtle text-success border border-success-subtle px-3">• Activa</span></td>
                                    </tr>
                                    <tr>
                                        <td class="fw-semibold">Sala 12 · Civil</td>
                                        <td class="text-muted italic">Sin asignar</td>
                                        <td>Mérida, Yucatán</td>
                                        <td><span class="badge rounded-pill bg-warning-subtle text-warning-emphasis border border-warning-subtle px-3">• Pendiente</span></td>
                                    </tr>
                                    </tbody>
                                </table>
                            </div>
                            <div class="mt-3 text-muted d-flex align-items-center gap-2" style="font-size: 0.8rem;">
                                <i class="bi bi-info-circle"></i> Cada sala admite un solo magistrado/a titular.
                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-lg-4">
                    <div class="card border-0 shadow-sm rounded-3 h-100">
                        <div class="card-body p-4">
                            <h5 class="fw-bold mb-1">Actividad reciente</h5>
                            <small class="text-muted d-block mb-4">Trazabilidad administrativa</small>

                            <div class="timeline">
                                <div class="timeline-item">
                                    <h6 class="fw-bold mb-0" style="font-size: 0.88rem;">Asignación actualizada</h6>
                                    <small class="text-muted d-block" style="font-size: 0.8rem;">Sala 03 · Elena Torres Salgado</small>
                                    <small class="text-muted d-block mt-1" style="font-size: 0.72rem;">Hoy, 09:42</small>
                                </div>
                                <div class="timeline-item">
                                    <h6 class="fw-bold mb-0" style="font-size: 0.88rem;">Magistrado registrado</h6>
                                    <small class="text-muted d-block" style="font-size: 0.8rem;">Ricardo Ávila Cruz · Sin adscripción</small>
                                    <small class="text-muted d-block mt-1" style="font-size: 0.72rem;">Hoy, 09:15</small>
                                </div>
                                <div class="timeline-item mb-0">
                                    <h6 class="fw-bold mb-0" style="font-size: 0.88rem;">Catálogo sincronizado</h6>
                                    <small class="text-muted d-block" style="font-size: 0.8rem;">12 ubicaciones verificadas</small>
                                    <small class="text-muted d-block mt-1" style="font-size: 0.72rem;">Hoy, 08:00</small>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="card border-0 shadow-sm rounded-3">
                <div class="card-body p-3 d-flex align-items-center justify-content-between">
                    <div class="d-flex align-items-center gap-3">
                        <i class="bi bi-database fs-4 text-guinda"></i>
                        <div>
                            <h6 class="fw-bold mb-0" style="font-size: 0.9rem;">Ubicaciones administradas por el sistema externo</h6>
                            <small class="text-muted" style="font-size: 0.8rem;">Los datos de sede se consultan automáticamente y no pueden modificarse en esta plataforma.</small>
                        </div>
                    </div>
                    <span class="badge rounded-pill bg-success-subtle text-success border border-success-subtle px-3">• Activo</span>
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