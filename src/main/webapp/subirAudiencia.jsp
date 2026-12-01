<%--
  Vista: Subir estado de audiencia
--%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestión Judicial - Subir Estado de Audiencia</title>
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
        .form-control:focus, .form-select:focus {
            border-color: var(--gob-verde);
            box-shadow: 0 0 0 0.25rem rgba(31, 63, 37, 0.25);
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
                <small class="text-white-50 d-block" style="font-size: 0.75rem;">Oficialía de Partes · Poder Judicial</small>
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

        <!-- Sidebar -->
        <div class="col-md-3 col-lg-2 sidebar p-3 d-flex flex-column justify-content-between">
            <div>
                <small class="text-muted text-uppercase fw-bold d-block mb-2" style="font-size: 0.7rem;">Espacio de Magistratura</small>
                <ul class="nav nav-pills flex-column mb-auto">
                    <li class="nav-item">
                        <a href="#" class="nav-link d-flex align-items-center gap-2">
                            <i class="bi bi-grid-fill"></i> Inicio
                        </a>
                    </li>
                    <li class="nav-item">
                        <a href="#" class="nav-link d-flex align-items-center gap-2">
                            <i class="bi bi-folder2-open"></i> Tocas recibidos
                        </a>
                    </li>
                    <li class="nav-item">
                        <a href="#" class="nav-link active d-flex align-items-center gap-2">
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
            </div>
        </div>

        <!-- Main Content -->
        <main class="col-md-9 col-lg-10 ms-sm-auto px-md-4 py-4">

            <div class="d-flex justify-content-between align-items-start mb-4">
                <div>
                    <small class="text-muted">Inicio / Agenda de audiencias / <span class="fw-bold text-guinda">Subir estado</span></small>
                    <h2 class="fw-bold text-dark mt-1">Subir estado de audiencia</h2>
                    <span class="text-muted">Registre los resultados y adjunte las actas correspondientes</span>
                </div>
                <button class="btn btn-outline-secondary d-flex align-items-center gap-2">
                    <i class="bi bi-arrow-left"></i> Volver a la agenda
                </button>
            </div>

            <div class="row g-4">
                <!-- Resumen del caso -->
                <div class="col-lg-4">
                    <div class="card border-0 shadow-sm rounded-3 h-100 p-2">
                        <div class="card-body">
                            <div class="d-flex align-items-center gap-2 mb-3">
                                <i class="bi bi-info-circle-fill fs-5 text-guinda"></i>
                                <h5 class="fw-bold mb-0 text-dark">Datos del Asunto</h5>
                            </div>

                            <ul class="list-group list-group-flush" style="font-size: 0.9rem;">
                                <li class="list-group-item px-0">
                                    <small class="text-muted d-block">Número de Toca</small>
                                    <strong class="text-guinda">TOC-140/2026</strong>
                                </li>
                                <li class="list-group-item px-0">
                                    <small class="text-muted d-block">Expediente de Origen</small>
                                    <strong class="text-dark">EXP-432/2026</strong>
                                </li>
                                <li class="list-group-item px-0">
                                    <small class="text-muted d-block">Tipo de Juicio</small>
                                    <strong class="text-dark">Apelación Civil</strong>
                                </li>
                                <li class="list-group-item px-0">
                                    <small class="text-muted d-block">Fecha y Hora Programada</small>
                                    <strong class="text-dark">23 oct 2026 · 09:00 h</strong>
                                </li>
                                <li class="list-group-item px-0 border-0">
                                    <small class="text-muted d-block">Sala Asignada</small>
                                    <strong class="text-dark">Sala 01</strong>
                                </li>
                            </ul>
                        </div>
                    </div>
                </div>

                <!-- Formulario de Estado -->
                <div class="col-lg-8">
                    <div class="card border-0 shadow-sm rounded-3">
                        <div class="card-body p-4">
                            <form>
                                <div class="row mb-4">
                                    <div class="col-md-6">
                                        <label class="form-label fw-bold text-dark">Estado de la audiencia *</label>
                                        <select class="form-select">
                                            <option selected disabled>Seleccione el resultado...</option>
                                            <option value="celebrada">Celebrada</option>
                                            <option value="diferida">Diferida</option>
                                            <option value="suspendida">Suspendida</option>
                                            <option value="no_celebrada">No celebrada</option>
                                        </select>
                                    </div>
                                    <div class="col-md-6">
                                        <label class="form-label fw-bold text-dark">Duración real (Opcional)</label>
                                        <input type="text" class="form-control" placeholder="Ej. 1 hora 30 minutos">
                                    </div>
                                </div>

                                <div class="mb-4">
                                    <label class="form-label fw-bold text-dark">Observaciones o Notas *</label>
                                    <textarea class="form-control" rows="4" placeholder="Describa brevemente los puntos clave o justificación del estado..."></textarea>
                                    <div class="form-text text-muted">Esta información será visible en el expediente electrónico.</div>
                                </div>

                                <hr class="text-muted" style="margin: 2rem 0;">

                                <h6 class="fw-bold mb-3 text-dark">Carga de Documentos Generados</h6>

                                <div class="row g-3">
                                    <div class="col-md-6">
                                        <label class="form-label fw-bold text-muted" style="font-size: 0.9rem;">Acta de Audiencia (PDF) *</label>
                                        <input class="form-control" type="file" accept=".pdf">
                                    </div>
                                    <div class="col-md-6">
                                        <label class="form-label fw-bold text-muted" style="font-size: 0.9rem;">Resolución / Sentencia (Opcional)</label>
                                        <input class="form-control" type="file" accept=".pdf,.doc,.docx">
                                    </div>
                                </div>

                                <div class="d-flex justify-content-end gap-3 mt-5">
                                    <button type="button" class="btn btn-outline-secondary px-4">Cancelar</button>
                                    <button type="button" class="btn btn-guinda px-4 d-flex align-items-center gap-2">
                                        <i class="bi bi-cloud-arrow-up"></i> Guardar Estado
                                    </button>
                                </div>
                            </form>
                        </div>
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