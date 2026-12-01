<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:set var="rol" value="admin" scope="request" />
<c:set var="activo" value="asignaciones" scope="request" />
<c:set var="titulo" value="Editar asignación" scope="request" />
<c:set var="crumb" value="Asignaciones / Editar" scope="request" />

<%@ include file="/includes/inicio.jspf" %>

<div class="page-head">
  <div>
    <div class="eyebrow">GESTIÓN INSTITUCIONAL</div>
    <h1>Editar asignación</h1>
    <p class="sub">Actualiza los datos de la asignación y consulta su información institucional.</p>
  </div>
  <span class="fecha">${fechaHoy}</span>
</div>

<a class="btn light back" href="${pageContext.request.contextPath}/AsignacionServlet?action=listar">
  Volver a asignaciones
</a>

<c:if test="${not empty sessionScope.errorMsg}">
  <div class="banner" style="border-left: 4px solid #c0392b; background: #fdecea; margin-bottom: 16px;">
    <div><b>⚠ ${sessionScope.errorMsg}</b></div>
  </div>
  <c:remove var="errorMsg" scope="session" />
</c:if>

<form class="card" action="${pageContext.request.contextPath}/AsignacionServlet" method="post">
  <input type="hidden" name="action" value="actualizar">
  <input type="hidden" name="idSalaAnterior" value="${salaAsignadaActual.idSala}">

  <div class="card-top">
    <h2>Datos de la asignación</h2>
  </div>

  <div class="grid g2">
    <div>
      <label>Sala activa *</label>
      <select name="idSala" id="selectSala" onchange="actualizarUbicacion()" required>
        <c:forEach var="s" items="${listaSalasActivas}">
          <option value="${s.idSala}"
                  data-ubicacion="${not empty s.ubicacionTexto ? s.ubicacionTexto : 'Sede Judicial · Sincronizada con Oficialía'}"
            ${s.idSala == salaAsignadaActual.idSala ? 'selected' : ''}>
              ${s.nombreSala} · ${s.distrito}
          </option>
        </c:forEach>
      </select>
    </div>

    <div>
      <label>Magistrado activo *</label>
      <select name="idMagistrado" required>
        <c:forEach var="m" items="${listaMagistradosActivos}">
          <option value="${m.idMagistrado}"
            ${m.idMagistrado == salaAsignadaActual.idMagistrado ? 'selected' : ''}>
              ${m.nombreCompleto} · ${m.nombreMateria}
          </option>
        </c:forEach>
      </select>
    </div>
  </div>

  <div style="margin-top: 14px;">
    <label>Ubicación de la sala</label>
    <div class="ro">
      <span id="textoUbicacion">
        ${not empty salaAsignadaActual.ubicacion ? salaAsignadaActual.ubicacion : 'Sede Judicial · Sincronizada con Oficialía'}
      </span>
      <em>Solo lectura</em>
    </div>
  </div>

  <div class="form-foot">
    <span class="hint">* Campos obligatorios</span>
    <div class="actions">
      <a class="btn light" href="${pageContext.request.contextPath}/AsignacionServlet?action=listar">Cancelar</a>
      <button type="submit" class="btn">Guardar cambios</button>
    </div>
  </div>
</form>

<script>
  function actualizarUbicacion() {
    const sel = document.getElementById('selectSala');
    const opt = sel.options[sel.selectedIndex];
    if (opt && opt.dataset.ubicacion) {
      document.getElementById('textoUbicacion').textContent = opt.dataset.ubicacion;
    }
  }
</script>

<%@ include file="/includes/fin.jspf" %>
