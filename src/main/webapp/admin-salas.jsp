<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:set var="rol" value="admin" scope="request" />
<c:set var="activo" value="salas" scope="request" />
<c:set var="titulo" value="Salas" scope="request" />
<c:set var="crumb" value="Salas" scope="request" />

<%@ include file="/includes/inicio.jspf" %>

<div class="page-head">
  <div>
    <div class="eyebrow">Gestión institucional</div>
    <h1>Registro de salas</h1>
    <p class="sub">Gestiona las salas y consulta su ubicación institucional.</p>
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

<form class="card" action="${pageContext.request.contextPath}/SalaServlet" method="post" onreset="resetearCabecera()">
  <input type="hidden" name="action" value="registrar">

  <div class="card-top">
    <h2>Nueva sala</h2>
  </div>

  <div class="grid g3">
    <div>
      <label>Nombre / número de sala *</label>
      <input name="nombre" placeholder="Ej. Primera Sala Civil" required>
    </div>
    <div>
      <label>Distrito judicial / circuito *</label>
      <select name="idDistrito" id="selectDistrito" required onchange="actualizarCabecera()">
        <option value="">Selecciona un distrito</option>
        <c:forEach var="d" items="${listaDistritos}">
          <option value="${d.id}" data-cabecera="${d.municipioCabecera}">
              ${d.nombreDistrito}
          </option>
        </c:forEach>
      </select>
    </div>
    <div>

      <label>Materia / especialidad *</label>
      <select name="idMateria" required>
        <option value="">Selecciona una materia</option>
        <c:forEach var="mat" items="${listaMaterias}">
          <option value="${mat.id}">${mat.materiaNombre}</option>
        </c:forEach>
      </select>

    </div>
  </div>

  <div style="margin-bottom:12px">
    <label>Ubicación · Cabecera de distrito</label>
    <div class="ro" id="textoCabecera">Selecciona un distrito para ver su cabecera</div>
  </div>
  <p class="hint">↳ La cabecera se asigna automáticamente según el distrito judicial seleccionado.</p>

  <div class="form-foot">
    <span class="hint">* Campos obligatorios</span>
    <div class="actions">
      <button type="reset" class="btn light">Limpiar</button>
      <button type="submit" class="btn">Registrar sala</button>
    </div>
  </div>
</form>

<section class="card">
  <div class="card-top">
    <div>
      <h2>Salas registradas</h2>
      <p class="sub">Las ubicaciones corresponden a la cabecera de cada distrito.</p>
    </div>
    <form class="search" method="get" action="${pageContext.request.contextPath}/SalaServlet">
      <input type="hidden" name="action" value="listar">
      <input type="search" name="texto" value="${param.texto}" placeholder="Buscar">
    </form>
  </div>

  <table class="tabla">
    <thead>
    <tr>
      <th>Sala</th>
      <th>Distrito</th>
      <th>Materia</th>
      <th>Ubicación / Cabecera</th>
      <th>Magistrado asignado</th>
      <th>Estado</th>
      <th>Acciones</th>
    </tr>
    </thead>
    <tbody>
    <c:if test="${empty listaSalas}">
      <tr>
        <td colspan="7" style="text-align:center; padding: 24px;">
          No se encontraron salas registradas.
        </td>
      </tr>
    </c:if>

    <c:forEach var="s" items="${listaSalas}">
      <tr>
        <td>${s.nombreSala}</td>
        <td>${s.nombreDistrito}</td>
        <td>${s.nombreMateria}</td>
        <td>${not empty s.ubicacionTexto ? s.ubicacionTexto : 'Sin cabecera definida'}</td>
        <td>
          <c:choose>
            <c:when test="${not empty s.nombreMagistrado}">
              ${s.nombreMagistrado}
            </c:when>
            <c:otherwise>
              Sin magistratura asignada
            </c:otherwise>
          </c:choose>
        </td>
        <td>
          <c:choose>
            <c:when test="${s.estado == 'asignada'}">
              <span class="badge">Asignada</span>
            </c:when>
            <c:when test="${s.estado == 'sinAsignar'}">
              <span class="badge warn">Sin asignar</span>
            </c:when>
            <c:otherwise>
              <span class="badge off">Inactiva</span>
            </c:otherwise>
          </c:choose>
        </td>
        <td>
          <a class="btn light sm" href="${pageContext.request.contextPath}/SalaServlet?action=editar&idSala=${s.idSala}">
            Editar sala
          </a>
        </td>
      </tr>
    </c:forEach>
    </tbody>
  </table>
</section>

<script>
  function actualizarCabecera() {
    const select = document.getElementById("selectDistrito");
    const opcion = select.options[select.selectedIndex];
    const cabecera = opcion ? opcion.getAttribute("data-cabecera") : "";
    document.getElementById("textoCabecera").textContent =
            cabecera || "Selecciona un distrito para ver su cabecera";
  }

  function resetearCabecera() {
    setTimeout(() => {
      document.getElementById("textoCabecera").textContent = "Selecciona un distrito para ver su cabecera";
    }, 0);
  }
</script>

<%@ include file="/includes/fin.jspf" %>