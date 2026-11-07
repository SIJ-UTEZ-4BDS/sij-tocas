<%--
  Created by IntelliJ IDEA.
  User: simba
  Date: 05/11/2026
  Time: 02:51 p. m.
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestión Judicial - Salas y Magistrados</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        :root {
            --gob-verde: #4A5D45;
            --gob-verde-dark: #33452F;
        }
        body {
            background-color: #ffffff;
            font-family: system-ui, -apple-system, "Segoe UI", Roboto, sans-serif;
        }
        .navbar-custom {
            background-color: var(--gob-verde);
        }
        .sidebar {
            min-height: calc(100vh - 56px);
            background-color: #ffffff;
            border-right: 1px solid #e9ecef;
        }
        .nav-link.active {
            background-color: #f8d7da !important;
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
            background-color: #f8f9fa;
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
        .btn-outline-guinda {
            border-color: var(--gob-verde);
            color: var(--gob-verde);
        }
        .btn-outline-guinda:hover {
            background-color: var(--gob-verde);
            color: white;
        }
        .text-guinda {
            color: var(--gob-verde);
        }
        .tab-custom {
            border-bottom: 2px solid var(--gob-verde);
            color: var(--gob-verde);
            font-weight: 600;
        }
    </style>
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-dark navbar-custom px-3">
    <div class="container-fluid">
        <a class="navbar-brand d-flex align-items-center gap-3" href="#">
            <span class="fw-bold text-uppercase fs-6 border-end pe-3">GOBIERNO DE MÉXICO</span>
            <div>
                <div class="fw-bold fs-6">Gestión judicial</div>
                <small class="text-white-50 d-block" style="font-size: 0.75rem;">Tocas y audiencias · Poder Judicial</small>
            </div>
        </a>

        <div class="d-flex align-items-center gap-3 ms-auto">
            <span class="badge bg-light text-dark text-uppercase px-2 py-1" style="font-size: 0.7rem;">ENTORNO DEMOSTRATIVO</span>
            <button class="btn btn-link text-white p-1">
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
                        <a href="#" class="nav-link d-flex align-items-center gap-2">
                            <i class="bi bi-grid"></i> Inicio
                        </a>
                    </li>
                    <li class="nav-item">
                        <a href="#" class="nav-link active d-flex align-items-center gap-2">
                            <i class="bi bi-bank-fill"></i> Salas y magistrados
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
                    <small class="text-muted">Inicio / Salas y magistrados</small>
                    <h2 class="fw-bold text-dark mt-1">Salas y magistrados</h2>
                    <span class="text-muted">Administre las adscripciones del personal judicial.</span>
                </div>
                <button class="btn btn-outline-guinda d-flex align-items-center gap-2">
                    <i class="bi bi-person-plus"></i> Registrar magistrado/a
                </button>
            </div>

            <div class="d-flex gap-4 border-bottom mb-4">
                <a href="#" class="text-decoration-none pb-2 tab-custom">Salas y adscripciones</a>
                <a href="#" class="text-decoration-none text-muted pb-2">Directorio de magistrados/as</a>
            </div>

            <div class="card border-0 shadow-sm rounded-3 mb-4">
                <div class="card-body p-4">
                    <h5 class="fw-bold mb-1">Asignar magistrado/a a una sala</h5>
                    <small class="text-muted d-block mb-3">Los campos marcados con * son obligatorios.</small>

                    <div class="row g-3">
                        <div class="col-md-4">
                            <label class="form-label fw-semibold" style="font-size: 0.85rem;">Sala *</label>
                            <select class="form-select">
                                <option selected>Sala 12 · Civil</option>
                                <option>Sala 01 · Civil</option>
                                <option>Sala 02 · Penal</option>
                            </select>
                        </div>
                        <div class="col-md-4">
                            <label class="form-label fw-semibold" style="font-size: 0.85rem;">Magistrado/a *</label>
                            <select class="form-select">
                                <option selected>Ricardo Ávila Cruz</option>
                                <option>Lucía Hernández Ruiz</option>
                            </select>
                        </div>
                        <div class="col-md-4">
                            <label class="form-label fw-semibold" style="font-size: 0.85rem;">Ubicación - Solo lectura</label>
                            <div class="input-group">
                                <input type="text" class="form-select bg-light" value="Mérida, Yucatán" disabled readonly>
                                <span class="input-group-text bg-light text-muted"><i class="bi bi-lock"></i></span>
                            </div>
                        </div>
                    </div>

                    <div class="alert alert-light border d-flex align-items-center gap-2 mt-3 mb-3" style="font-size: 0.82rem; background-color: #f8f9fa;">
                        <i class="bi bi-lock text-muted"></i>
                        <div>
                            La ubicación se llena automáticamente desde el sistema externo al seleccionar la Sala. No es editable. Cada sala puede tener un único magistrado/a; solo se muestran magistrados/as sin adscripción vigente.
                        </div>
                    </div>

                    <div class="d-flex justify-content-between align-items-center pt-2">
                        <small class="text-muted" style="font-size: 0.82rem;">Sala 12 no tiene una asignación vigente.</small>
                        <div class="d-flex gap-2">
                            <button class="btn btn-light border px-4">Cancelar</button>
                            <button class="btn btn-guinda px-4">Guardar asignación</button>
                        </div>
                    </div>
                </div>
            </div>

            <div class="card border-0 shadow-sm rounded-3">
                <div class="card-body p-4">
                    <h5 class="fw-bold mb-0">Salas activas</h5>
                    <small class="text-muted d-block mb-3">12 salas registradas · 11 con magistrado/a asignado</small>

                    <div class="row g-2 mb-3">
                        <div class="col-md-8 position-relative">
                            <input type="text" class="form-control pe-4" placeholder="Sala o nombre de magistrado/a...">
                            <i class="bi bi-search position-absolute top-50 end-0 translate-middle-y me-3 text-muted"></i>
                        </div>
                        <div class="col-md-3">
                            <select class="form-select">
                                <option selected>Todas</option>
                                <option>Activas</option>
                                <option>Pendientes</option>
                            </select>
                        </div>
                        <div class="col-md-1">
                            <button class="btn btn-outline-secondary w-100">Filtrar</button>
                        </div>
                    </div>

                    <div class="table-responsive">
                        <table class="table table-hover align-middle mb-0">
                            <thead class="table-light text-uppercase text-muted" style="font-size: 0.75rem;">
                            <tr>
                                <th>Sala</th>
                                <th>Magistrado/a asignado</th>
                                <th>Ubicación automática</th>
                                <th>Estado</th>
                                <th class="text-end">Acciones</th>
                            </tr>
                            </thead>
                            <tbody style="font-size: 0.88rem;">
                            <tr>
                                <td class="fw-semibold">Sala 01 · Civil</td>
                                <td>Lucía Hernández Ruiz</td>
                                <td>Ciudad de México</td>
                                <td><span class="badge rounded-pill bg-success-subtle text-success border border-success-subtle px-3">• Activa</span></td>
                                <td class="text-end"><a href="#" class="text-decoration-none text-guinda fw-semibold">Editar asignación</a></td>
                            </tr>
                            <tr>
                                <td class="fw-semibold">Sala 02 · Penal</td>
                                <td>Javier Mendoza Ortiz</td>
                                <td>Toluca, Estado de México</td>
                                <td><span class="badge rounded-pill bg-success-subtle text-success border border-success-subtle px-3">• Activa</span></td>
                                <td class="text-end"><a href="#" class="text-decoration-none text-guinda fw-semibold">Editar asignación</a></td>
                            </tr>
                            <tr>
                                <td class="fw-semibold">Sala 03 · Familiar</td>
                                <td>Elena Torres Salgado</td>
                                <td>Puebla, Puebla</td>
                                <td><span class="badge rounded-pill bg-success-subtle text-success border border-success-subtle px-3">• Activa</span></td>
                                <td class="text-end"><a href="#" class="text-decoration-none text-guinda fw-semibold">Editar asignación</a></td>
                            </tr>
                            <tr>
                                <td class="fw-semibold">Sala 04 · Civil</td>
                                <td>Andrés Castillo Vega</td>
                                <td>Guadalajara, Jalisco</td>
                                <td><span class="badge rounded-pill bg-success-subtle text-success border border-success-subtle px-3">• Activa</span></td>
                                <td class="text-end"><a href="#" class="text-decoration-none text-guinda fw-semibold">Editar asignación</a></td>
                            </tr>
                            <tr>
                                <td class="fw-semibold">Sala 12 · Civil</td>
                                <td class="text-muted italic">Sin asignar</td>
                                <td>Mérida, Yucatán</td>
                                <td><span class="badge rounded-pill bg-success-subtle text-success border border-success-subtle px-3">• Activa</span></td>
                                <td class="text-end"><a href="#" class="text-decoration-none text-guinda fw-semibold">Asignar</a></td>
                            </tr>
                            </tbody>
                        </table>
                    </div>

                    <div class="d-flex justify-content-between align-items-center mt-3" style="font-size: 0.82rem;">
                        <span class="text-muted">Mostrando 1–5 de 12 registros</span>
                        <div class="btn-group">
                            <button class="btn btn-outline-secondary btn-sm" disabled>Anterior</button>
                            <button class="btn btn-guinda btn-sm">1</button>
                            <button class="btn btn-outline-secondary btn-sm">2</button>
                            <button class="btn btn-outline-secondary btn-sm">3</button>
                            <button class="btn btn-outline-secondary btn-sm">Siguiente</button>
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