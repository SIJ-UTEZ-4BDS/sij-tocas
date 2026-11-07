<%--
  Created by IntelliJ IDEA.
  User: galil
  Date: 04/11/2026
  Time: 07:09 p. m.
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
        .btn-border {
            border-color: var(--gob-verde);
            color: var(--gob-verde);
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

        .upload-dropzone {
            border: 2px dashed #d3c2a3;
            background-color: #faf9f6;
            transition: all 0.2s ease-in-out;
            cursor: pointer;
        }

        .upload-dropzone:hover,
        .upload-dropzone.dragover {
            border-color: var(--gob-verde);
            background-color: #f4f3ef;
        }

        .cursor-pointer {
            cursor: pointer;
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
                <small class="text-muted d-block mt-2" style="font-size: 0.7rem;">
                    Versión de diseño 1.0 · Datos ficticios · Sin validez oficial
                </small>
            </div>
        </div>

        <main class="col-md-9 col-lg-10 ms-sm-auto px-md-4 py-4">

            <div class="d-flex justify-content-between align-items-start mb-3">
                <div>
                    <small class="text-muted">Inicio / Subir resultado de ponencia</small>
                    <h2 class="fw-bold text-dark mt-1">Subir resultado de audiencia</h2>
                    <span class="text-muted">Registre la resolución y actualice el estado del toca</span>
                </div>
                <button class="btn btn-light border d-flex align-items-center gap-2 rounded-2">
                    <i class="bi bi-arrow-left"></i>Volver a la agenda
                </button>
            </div>




            <div class="row g-4 mb-4">
                <div class="col-lg-8">
                    <div class="card border-0 shadow-sm rounded-3">
                        <div class="card-body p-4">
                            <div class="d-flex justify-content-between align-items-center mb-3">
                                <div>
                                    <h5 class="fw-bold mb-0">Resultado de la ponencia</h5>
                                    <small class="text-muted">TOC-140/2026 · Expediente EXP-409/2026</small>
                                </div>
                            </div>
                            <div class="table-responsive">
                                <div class="mt-3">
                                    <label class="form-label fw-bold text-dark">Resolución en PDF *</label>

                                    <div class="upload-dropzone text-center p-4 rounded-3 position-relative" id="dropzone">
                                        <input type="file" id="pdfInput" accept="application/pdf" class="position-absolute top-0 start-0 w-100 h-100 opacity-0 cursor-pointer" style="z-index: 2;">

                                        <div class="upload-content">
                                            <div class="mb-2 text-guinda fs-1">
                                                <i class="bi bi-cloud-arrow-up"></i>
                                            </div>

                                            <p class="fw-bold mb-1 text-dark">Arrastre aquí el PDF de la resolución</p>
                                            <p class="text-muted small mb-3">o seleccione un archivo desde su equipo</p>

                                            <button type="button" class="btn btn-guinda-border btn-sm px-3 py-2 fw-semibold position-relative" style="z-index: 1;">
                                                <i class="bi bi-upload me-1"></i> Seleccionar PDF
                                            </button>

                                            <p class="text-muted mt-3 mb-0" style="font-size: 0.75rem;">
                                                Solo PDF - Tamaño máximo: 20 MB
                                            </p>
                                        </div>
                                    </div>

                                    <span class="text-muted small mt-2 d-block" id="fileName">Ningún archivo seleccionado.</span>
                                </div>

                                <div class="mt-4">
                                    <label for="resumenNotas" class="form-label fw-bold text-dark">Resumen y notas de la ponencia *</label>
                                    <textarea class="form-control" id="resumenNotas" rows="4" placeholder="Describa los puntos tratados, acuerdos y sentido de la resolución..."></textarea>
                                </div>
                                <span class="text-muted small mt-2 d-block" id="fileName">Este resumen no sustituye el documento de resolución.</span>

                                <div class="mt-4">
                                    <label for="actualizarEstado" class="form-label fw-bold text-dark">Actualizar estado del toca *</label>
                                    <select class="form-select" id="actualizarEstado">
                                        <option selected>Concluido</option>
                                        <option value="1">Pendiente</option>
                                        <option value="2">En proceso</option>
                                    </select>
                                    <span class="text-muted small mt-2 d-block" id="fileName">Al guardar, el expediente se moverá a Casos concluidos.</span>
                                </div>

                                <div class="alert alert-warning rounded-3 border-0 d-flex gap-3 align-items-center mb-4 p-3">
                                    <i class="bi bi-info-circle fs-5 flex-shrink-0"></i>
                                    <span class="small">Verifique que la resolución corresponda a <strong>TOC-140/2026</strong>. Se requiere un PDF y un resumen para guardar el resultado.</span>
                                </div>

                                <div class="d-flex justify-content-between align-items-center border-top pt-3">
                                    <span class="text-muted small">* Campos obligatorios</span>
                                    <div class="d-flex gap-2">
                                        <button class="btn btn-light px-4 fw-semibold border">Cancelar</button>
                                        <button class="btn btn-guinda px-4 fw-semibold d-flex align-items-center gap-2">
                                            <i class="bi bi-file-earmark-check"></i> Guardar resultado
                                        </button>
                                    </div>
                                </div>

                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-lg-4">
                    <div class="card border-0 shadow-sm rounded-3 h-80">
                        <div class="card-body p-4">
                            <h5 class="fw-bold mb-1">Audiencia de referencia</h5>
                            <br>

                            <div class="d-flex gap-2 mb-4">
                                <div class="d-flex justify-content-between align-items-start gap-4 mb-3">
                                    <h6 class="fw-bold mb-1 text-dark">TOC-140/2026</h6>
                                    <span class="badge rounded-pill bg-primary-subtle text-primary border border-primary-subtle px-3">• Programado</span>
                                </div>
                            </div>
                            <div class="d-flex gap-3 mb-4">
                                <div>
                                    <p class="text-muted small mb-1" style="line-height: 1.3;">
                                        Asunto
                                    </p>
                                    <h6 class="fw-bold mb-1 text-dark">Apelación civil</h6>
                                </div>
                            </div>

                            <div class="d-flex gap-3 mb-4">
                                <div>
                                    <p class="text-muted small mb-1" style="line-height: 1.3;">
                                        Fecha y hora
                                    </p>
                                    <h6 class="fw-bold mb-1 text-dark">23 oct 2026 · 09:00 a 10:00 h</h6>
                                </div>
                            </div>

                            <div class="d-flex gap-3 mb-4">
                                <div>
                                    <p class="text-muted small mb-1" style="line-height: 1.3;">
                                        Zona horaria
                                    </p>
                                    <h6 class="fw-bold mb-1 text-dark">Centro de México · UTC−6</h6>
                                </div>
                            </div>

                            <hr class="my-3 opacity-25">

                            <div class="d-flex gap-3 mb-4">
                                <div>
                                    <p class="text-muted small mb-1" style="line-height: 1.3;">
                                        Sala
                                    </p>
                                    <h6 class="fw-bold mb-1 text-dark">Sala 01 · Civil</h6>
                                </div>
                            </div>

                            <div class="d-flex gap-3 mb-4">
                                <div>
                                    <p class="text-muted small mb-1" style="line-height: 1.3;">
                                        Magistrada/o
                                    </p>
                                    <h6 class="fw-bold mb-1 text-dark">Lucía Hernández Ruiz</h6>
                                </div>
                            </div>

                            <div class="d-flex gap-3 mb-4">
                                <div>
                                    <p class="text-muted small mb-1" style="line-height: 1.3;">
                                        Ubicación
                                    </p>
                                    <h6 class="fw-bold mb-1 text-dark">Ciudad de México</h6>
                                </div>
                            </div>
                        </div>
                    </div>

                    <br>
                    <div class="card bg-warning-subtle border-warning-subtle border-0 shadow-sm rounded-3 h-80">
                        <div class="card-body p-4">
                            <div class="fs-4">
                                <i class="bi bi-clipboard-check"></i>
                            </div>
                            <h5 class="fw-bold mb-1">Antes de guardar</h5>
                            <div class="d-flex gap-3 mb-4">
                                <ul class="text-muted small mb-0 ps-3 mt-2" style="line-height: 1.6;">
                                    <li>Adjunte la resolución completa y legible.</li>
                                    <li>No incluya información ajena al expediente.</li>
                                    <li>Confirme el estado final del toca.</li>
                                </ul>
                            </div>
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

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js">
    const dropzone = document.getElementById('dropzone');
    const pdfInput = document.getElementById('pdfInput');
    const fileNameDisplay = document.getElementById('fileName');

    ['dragenter', 'dragover'].forEach(eventName => {
        dropzone.addEventListener(eventName, (e) => {
            e.preventDefault();
            dropzone.classList.add('dragover');
        }, false);
    });

    ['dragleave', 'drop'].forEach(eventName => {
        dropzone.addEventListener(eventName, (e) => {
            e.preventDefault();
            dropzone.classList.remove('dragover');
        }, false);
    });

    pdfInput.addEventListener('change', () => {
        if (pdfInput.files.length > 0) {
            fileNameDisplay.textContent = `Archivo seleccionado: ${pdfInput.files[0].name}`;
            fileNameDisplay.classList.remove('text-muted');
            fileNameDisplay.classList.add('text-success', 'fw-semibold');
        } else {
            fileNameDisplay.textContent = 'Ningún archivo seleccionado.';
            fileNameDisplay.classList.add('text-muted');
            fileNameDisplay.classList.remove('text-success', 'fw-semibold');
        }
    });
</script>
</body>
</html>
