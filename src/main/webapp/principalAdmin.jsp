<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<% request.setAttribute("rol","admin"); request.setAttribute("activo","inicio"); request.setAttribute("titulo","Inicio"); request.setAttribute("crumb","Panel Principal"); %>
<%@ include file="/includes/inicio.jspf" %>
<style>
    /* Estilos propios del contenido de esta vista (sidebar y topbar vienen de estilos.css) */
    .page-header{display:flex;align-items:center;justify-content:space-between;gap:20px;margin-bottom:31px}
    .page-eyebrow{font-size:12px;font-weight:600;text-transform:uppercase;letter-spacing:.06em;color:var(--primary);margin-bottom:4px}
    .page-title{font-size:28px;font-weight:700;color:var(--text);margin-bottom:6px}
    .page-subtitle{font-size:14px;color:var(--muted)}

    .btn-primary{min-width:172px;height:43px;padding:0 20px;background:var(--primary);color:#fff;border:none;border-radius:7px;font-size:14px;font-weight:600;cursor:pointer;display:inline-flex;align-items:center;justify-content:center;gap:8px;transition:background-color .2s ease}
    .btn-primary:hover{background:var(--primary-h)}
    .btn-icon{width:16px;height:16px;flex-shrink:0}

    .kpi-grid{display:grid;grid-template-columns:repeat(4,1fr);gap:16px;margin-bottom:31px}
    .kpi-card{background:#fff;border:1px solid var(--line);border-radius:10px;padding:21px;min-height:139px;box-shadow:var(--shadow);display:flex;flex-direction:column;justify-content:space-between}
    .kpi-header{display:flex;align-items:center;justify-content:space-between;gap:8px}
    .kpi-label{font-size:13px;font-weight:500;color:var(--muted)}
    .kpi-accent{width:10px;height:10px;border-radius:50%;background:#B89758;flex-shrink:0}
    .kpi-value{font-size:32px;font-weight:700;color:var(--primary);line-height:1.1;margin:10px 0 6px}
    .kpi-meta{font-size:12px;color:var(--muted)}

    .detail-card{background:#fff;border:1px solid var(--line);border-radius:10px;padding:25px;min-height:323px;box-shadow:var(--shadow);display:flex;flex-direction:column;justify-content:space-between}
    .detail-title{font-size:20px;font-weight:700;color:var(--text);margin-bottom:14px}
    .detail-highlight{font-size:28px;font-weight:700;color:var(--primary);margin-bottom:10px}
    .detail-description{font-size:14px;color:var(--muted);margin-bottom:18px}
    .progress-track{width:100%;height:8px;background:var(--bg);border-radius:4px;overflow:hidden;margin-bottom:20px}
    .progress-fill{width:81.4%;height:100%;background:var(--primary);border-radius:4px}
    .detail-note{display:flex;align-items:center;gap:10px;font-size:13px;color:var(--muted);margin-bottom:24px}
    .detail-note-dot{width:9px;height:9px;border-radius:50%;background:#B89758;flex-shrink:0}
    .btn-outline{width:175px;height:42px;background:#fff;color:var(--primary);border:1px solid var(--line);border-radius:6px;font-size:14px;font-weight:600;cursor:pointer;display:inline-flex;align-items:center;justify-content:center;transition:background-color .2s ease,border-color .2s ease}
    .btn-outline:hover{background:var(--soft);border-color:var(--btn)}
    .footer-caption{margin-top:24px;font-size:12px;color:var(--muted)}

    @media(max-width:1100px){.kpi-grid{grid-template-columns:repeat(2,1fr)}}
    @media(max-width:900px){.page-header{flex-direction:column;align-items:flex-start}.kpi-grid{grid-template-columns:1fr}}
</style>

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
        <div class="kpi-header"><span class="kpi-label">Indicador 1</span><span class="kpi-accent"></span></div>
        <div class="kpi-value">128</div>
        <div class="kpi-meta">Actualizado hoy</div>
    </article>
    <article class="kpi-card">
        <div class="kpi-header"><span class="kpi-label">Indicador 2</span><span class="kpi-accent"></span></div>
        <div class="kpi-value">45</div>
        <div class="kpi-meta">En proceso</div>
    </article>
    <article class="kpi-card">
        <div class="kpi-header"><span class="kpi-label">Indicador 3</span><span class="kpi-accent"></span></div>
        <div class="kpi-value">81%</div>
        <div class="kpi-meta">Meta alcanzada</div>
    </article>
    <article class="kpi-card">
        <div class="kpi-header"><span class="kpi-label">Indicador 4</span><span class="kpi-accent"></span></div>
        <div class="kpi-value">12</div>
        <div class="kpi-meta">Pendientes de revisión</div>
    </article>
</section>

<!-- Tarjeta principal con barra de progreso -->
<section class="detail-card">
    <div>
        <h2 class="detail-title">Avance Global del Programa</h2>
        <div class="detail-highlight">81.4%</div>
        <p class="detail-description">Progreso acumulado respecto a los objetivos programados para el periodo actual.</p>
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

<p class="footer-caption">Gobierno del Estado de Morelos - Información de uso institucional.</p>
<%@ include file="/includes/fin.jspf" %>
