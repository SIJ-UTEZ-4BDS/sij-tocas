<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:set var="rol" value="mag" scope="request" />
<c:set var="activo" value="tocas" scope="request" />
<c:set var="titulo" value="Tocas" scope="request" />
<c:set var="crumb" value="Tocas" scope="request" />

<%@ include file="/includes/inicio.jspf" %>

<style>
  .toolbar {
    align-items: stretch;
  }
  .toolbar button[type="submit"] {
    height: auto;
    padding: 0 18px;
    border-radius: 10px;
    display: inline-flex;
    align-items: center;
    justify-content: center;
    white-space: nowrap;
  }
</style>

<div class="page-head">
  <div>
    <div class="eyebrow">${not empty sessionScope.nombreSala ? sessionScope.nombreSala : 'Sala Asignada'}</div>
    <h1>Tocas recibidos</h1>
    <p class="sub">Consulta el expediente de cada toca y programa sus audiencias.</p>
  </div>
  <span class="fecha">${fechaHoy}</span>
</div>

<c:if test="${not empty sessionScope.okMsg}">
  <div class="banner">
    <div><b>✓ ${sessionScope.okMsg}</b></div>
  </div>
  <c:remove var="okMsg" scope="session" />
</c:if>

<c:if test="${not empty sessionScope.errorMsg}">
  <div class="banner" style="border-left: 4px solid #c0392b; background: #fdecea;">
    <div><b>⚠ ${sessionScope.errorMsg}</b></div>
  </div>
  <c:remove var="errorMsg" scope="session" />
</c:if>

<section class="kpis">
  <div class="kpi row"><span>Recibidos este mes</span><strong>${recibidosMes}</strong></div>
  <div class="kpi row"><span>Pendientes de fecha</span><strong>${pendientesFecha}</strong></div>
  <div class="kpi row"><span>Resueltos este mes</span><strong>${resueltosMes}</strong></div>
</section>

<form class="toolbar" method="get" action="${pageContext.request.contextPath}/magistrados">
  <input type="hidden" name="action" value="tocas">

  <input type="search"
         name="texto"
         value="${param.texto}"
         placeholder="Buscar por número de toca u órgano de origen">

  <button type="submit" class="btn light">Buscar</button>

  <select name="estado" onchange="this.form.submit()">
    <option value="todos" ${estadoActual == 'todos' ? 'selected' : ''}>Estado: todos</option>
    <option value="porProgramar" ${estadoActual == 'porProgramar' ? 'selected' : ''}>Por programar</option>
    <option value="programada" ${estadoActual == 'programada' ? 'selected' : ''}>Programada</option>
    <option value="enProceso" ${estadoActual == 'enProceso' ? 'selected' : ''}>En proceso</option>
    <option value="resuelto" ${estadoActual == 'resuelto' ? 'selected' : ''}>Resuelto</option>
  </select>

  <select name="materia" onchange="this.form.submit()">
    <option value="todas" ${empty param.materia or param.materia == 'todas' ? 'selected' : ''}>
      Materia: ${not empty sessionScope.nombreMateria ? sessionScope.nombreMateria : 'todas'}
    </option>
  </select>

  <select name="periodo" onchange="this.form.submit()">
    <option value="todos" ${periodoActual == 'todos' ? 'selected' : ''}>Periodo: todos</option>
    <c:forEach var="p" items="${periodosDisponibles}">
      <option value="${p.key}" ${periodoActual == p.key ? 'selected' : ''}>${p.value}</option>
    </c:forEach>
  </select>
</form>

<section class="card">
  <div class="card-top">
    <h2>Listado de tocas</h2>
    <div style="display: flex; align-items: center; gap: 12px;">
      <span class="hint">${listaTocas.size()} tocas encontrados</span>
      <c:if test="${not empty param.texto or estadoActual != 'todos' or periodoActual != 'todos'}">
        <a class="btn light sm" href="${pageContext.request.contextPath}/magistrados?action=tocas">
          Limpiar filtros
        </a>
      </c:if>
    </div>
  </div>

  <table class="tabla">
    <thead>
    <tr>
      <th>Toca</th>
      <th>Asunto</th>
      <th>Órgano de origen</th>
      <th>Recibido</th>
      <th>Estado</th>
      <th>Audiencia</th>
      <th>Acción</th>
    </tr>
    </thead>
    <tbody>
    <c:if test="${empty listaTocas}">
      <tr>
        <td colspan="7" style="text-align:center; padding: 24px;">
          No se encontraron tocas con los filtros seleccionados.
        </td>
      </tr>
    </c:if>

    <c:forEach var="t" items="${listaTocas}">
      <tr>
        <td class="id">${t.folioToca}</td>
        <td>${not empty t.materia ? t.materia : 'Sin asunto'}</td>
        <td>${not empty t.organoDeOrigen ? t.organoDeOrigen : 'Sin órgano'}</td>
        <td>${not empty t.fechaRecibido ? t.fechaRecibido : '—'}</td>

        <td>
          <c:choose>
            <c:when test="${t.estado == 'porProgramar'}">
              <span class="badge warn">Por programar</span>
            </c:when>
            <c:when test="${t.estado == 'programada'}">
              <span class="badge">Programada</span>
            </c:when>
            <c:when test="${t.estado == 'enProceso'}">
              <span class="badge off">En proceso</span>
            </c:when>
            <c:when test="${t.estado == 'resuelto'}">
              <span class="badge off">Resuelto</span>
            </c:when>
            <c:otherwise>
              <span class="badge">${t.estado}</span>
            </c:otherwise>
          </c:choose>
        </td>

        <td>
          <c:choose>
            <c:when test="${t.estado == 'resuelto'}">Concluido</c:when>
            <c:when test="${not empty t.fechaAudiencia and not empty t.horario}">
              ${t.fechaAudiencia} · ${t.horario} h
            </c:when>
            <c:otherwise>Sin programar</c:otherwise>
          </c:choose>
        </td>

        <td>
          <a href="${pageContext.request.contextPath}/magistrados?action=tocas&idToca=${t.idToca}">Ver →</a>
        </td>
      </tr>
    </c:forEach>
    </tbody>
  </table>
</section>

<p class="hint">La información de los expedientes es confidencial. Uso exclusivo de personal autorizado.</p>

<%@ include file="/includes/modales-toca.jspf" %>

<c:if test="${not empty detalleToca}">
  <script>
    window.addEventListener('DOMContentLoaded', function() {
      if (typeof abrir === 'function') {
        abrir('m-detalle');
      }
    });
  </script>
</c:if>

<%@ include file="/includes/fin.jspf" %>