<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:set var="rol" value="admin" scope="request" />
<c:set var="activo" value="salas" scope="request" />
<c:set var="titulo" value="Editar Sala" scope="request" />
<c:set var="crumb" value="Salas / Editar" scope="request" />

<%@ include file="/includes/inicio.jspf" %>

<div class="page-head">
  <div>
    <div class="eyebrow">Gestión institucional</div>
    <h1>Editar sala</h1>
    <p class="sub">Modifica el nombre, distrito, materia o estado de la sala.</p>
  </div>
  <span class="fecha">${fechaHoy}</span>
</div>

<c:if test="${not empty sessionScope.errorMsg}">
  <div class="banner" style="border-left: 4px solid #c0392b; background: #fdecea;">
    <div><b>⚠ ${sessionScope.errorMsg}</b></div>
  </div>
  <c:remove var="errorMsg" scope="session" />
</c:if>

<form class="card" action="${pageContext.request.contextPath}/SalaServlet" method="post">
  <input type="hidden" name="action" value="actualizar">
  <input type="hidden" name="idSala" value="${salaEditar.idSala}">

  <div class="card-top">
    <h2>Datos de la sala</h2>
  </div>

  <div class="grid g3">
    <div>
      <label>Nombre / número de sala *</label>
      <input type="text" name="nombre" value="${salaEditar.nombreSala}" required>
    </div>

    <div>
      <label>Distrito judicial / circuito *</label>
      <select name="idDistrito" id="selectDistrito" required onchange="actualizarCabecera()">
        <c:forEach var="d" items="${listaDistritos}">
          <option value="${d.id}"
                  data-cabecera="${d.municipioCabecera}"
            ${d.id == salaEditar.idDistrito ? 'selected' : ''}>
              ${d.nombreDistrito}
          </option>
        </c:forEach>
      </select>
    </div>

    <div>
      <label>Materia / especialidad *</label>
      <select name="idMateria" required>
        <c:forEach var="mat" items="${listaMaterias}">
          <option value="${mat.id}" ${mat.id == magistradoEditar.idMateria ? 'selected' : ''}>
              ${mat.materiaNombre}
          </option>
        </c:forEach>
      </select>
    </div>
  </div>

  <div class="grid g3" style="margin-top: 12px;">
    <div>
      <label>Estado de la sala *</label>
      <c:choose>
        <c:when test="${salaEditar.estado == 'asignada'}">
          <input type="hidden" name="estado" value="asignada">
          <div class="ro">Asignada <em>(Desasigna al magistrado para cambiar estado)</em></div>
        </c:when>
        <c:otherwise>
          <select name="estado" required>
            <option value="sinAsignar" ${salaEditar.estado == 'sinAsignar' ? 'selected' : ''}>Sin asignar (Activa)</option>
            <option value="inactiva" ${salaEditar.estado == 'inactiva' ? 'selected' : ''}>Inactiva</option>
          </select>
        </c:otherwise>
      </c:choose>
    </div>

    <div>
      <label>Magistrado asignado</label>
      <div class="ro">${nombreMagistradoAsignado}</div>
    </div>

    <div>
      <label>Ubicación · Cabecera de distrito</label>
      <div class="ro" id="textoCabecera">${ubicacionSala}</div>
    </div>
  </div>

  <div class="form-foot" style="margin-top: 16px;">
    <span class="hint">* Campos obligatorios</span>
    <div class="actions">
      <a href="${pageContext.request.contextPath}/SalaServlet?action=listar" class="btn light">Cancelar</a>
      <button type="submit" class="btn">Guardar cambios</button>
    </div>
  </div>
</form>

<script>
  function actualizarCabecera() {
    const select = document.getElementById("selectDistrito");
    const opcion = select.options[select.selectedIndex];
    const cabecera = opcion ? opcion.getAttribute("data-cabecera") : "";
    document.getElementById("textoCabecera").textContent =
            cabecera || "Selecciona un distrito para ver su cabecera";
  }
</script>

<%@ include file="/includes/fin.jspf" %>