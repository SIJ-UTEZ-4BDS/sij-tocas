<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:set var="rol" value="admin" scope="request" />
<c:set var="activo" value="asignaciones" scope="request" />
<c:set var="titulo" value="Asignaciones" scope="request" />
<c:set var="crumb" value="Asignaciones" scope="request" />

<%@ include file="/includes/inicio.jspf" %>

<div class="page-head">
  <div>
    <div class="eyebrow">Gestión institucional</div>
    <h1>Asignación de magistrado</h1>
    <p class="sub">Vincula una persona magistrada con una sala activa.</p>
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

<form class="card" action="${pageContext.request.contextPath}/SalaServlet" method="post">
  <input type="hidden" name="action" value="asignar">

  <div class="card-top">
    <div>
      <h2>Asignar magistrado a sala</h2>
      <p class="sub">Cada sala admite una sola persona magistrada activa. Selecciona una sala para consultar su sede.</p>
    </div>
  </div>

  <div class="grid g2">
    <div>
      <label>Sala activa *</label>
      <select name="idSala" id="selectSala" required onchange="actualizarUbicacion()">
        <option value="" data-ubicacion="Selecciona una sala para ver su ubicación">Selecciona una sala</option>
        <c:forEach var="s" items="${listaSalas}">
          <c:if test="${s.estado != 'inactiva'}">
            <option value="${s.idSala}" data-ubicacion="${not empty s.ubicacionTexto ? s.ubicacionTexto : 'Sin ubicación registrada'}">
                ${s.nombreSala} · Distrito ${s.nombreDistrito} (${s.nombreMateria})
            </option>
          </c:if>
        </c:forEach>
      </select>
    </div>

    <div>
      <label>Magistrado activo *</label>
      <select name="idMagistrado" required>
        <option value="">Selecciona un magistrado</option>
        <c:forEach var="m" items="${listaMagistrados}">
          <c:if test="${m.estado == 1}">
            <option value="${m.idMag}">
                ${m.nombreCompleto} · ${m.nombreMateria}
            </option>
          </c:if>
        </c:forEach>
      </select>
    </div>
  </div>

  <div style="margin-bottom:12px">
    <label>Ubicación de la sala</label>
    <div class="ro">
      <span id="textoUbicacion">Selecciona una sala para ver su ubicación</span>
      <em>Solo lectura</em>
    </div>
  </div>

  <div class="form-foot">
    <span class="hint">La ubicación se completa automáticamente al seleccionar la sala.</span>
    <div class="actions">
      <button type="submit" class="btn">Guardar asignación</button>
    </div>
  </div>
</form>

<section class="card">
  <div class="card-top">
    <div>
      <h2>Asignaciones</h2>
      <p class="sub">Solo se muestran salas activas.</p>
    </div>
    <form class="search" method="get" action="${pageContext.request.contextPath}/SalaServlet">
      <input type="hidden" name="action" value="asignaciones">
      <input type="search" name="texto" value="${param.texto}" placeholder="Buscar">
    </form>
  </div>

  <table class="tabla">
    <thead>
    <tr>
      <th>Sala</th>
      <th>Magistrado asignado</th>
      <th>Distrito</th>
      <th>Estado</th>
      <th>Acciones</th>
    </tr>
    </thead>
    <tbody>
    <c:if test="${empty listaSalas}">
      <tr>
        <td colspan="5" style="text-align:center; padding: 24px;">
          No se encontraron salas registradas.
        </td>
      </tr>
    </c:if>

    <c:forEach var="s" items="${listaSalas}">
      <c:if test="${s.estado != 'inactiva'}">
        <tr>
          <td>${s.nombreSala}</td>
          <td>${s.nombreMagistrado}</td>
          <td>${not empty s.ubicacionTexto ? s.ubicacionTexto : s.nombreDistrito}</td>
          <td>
            <c:choose>
              <c:when test="${s.estado == 'asignada'}">
                <span class="badge">Asignada</span>
              </c:when>
              <c:otherwise>
                <span class="badge warn">Sin asignar</span>
              </c:otherwise>
            </c:choose>
          </td>
          <td>
            <c:choose>
              <c:when test="${s.estado == 'asignada'}">
                <a class="btn light sm"
                   href="${pageContext.request.contextPath}/SalaServlet?action=desasignar&idSala=${s.idSala}"
                   onclick="return confirm('¿Desasignar al magistrado de esta sala?');">
                  Desasignar
                </a>
              </c:when>
              <c:otherwise>
                <a class="btn light sm" href="${pageContext.request.contextPath}/SalaServlet?action=editar&id=${s.idSala}">
                  Editar
                </a>
              </c:otherwise>
            </c:choose>
          </td>
        </tr>
      </c:if>
    </c:forEach>
    </tbody>
  </table>
</section>

<script>
  function actualizarUbicacion() {
    const sel = document.getElementById('selectSala');
    const opt = sel.options[sel.selectedIndex];
    const texto = opt ? opt.getAttribute('data-ubicacion') : '';
    document.getElementById('textoUbicacion').textContent = texto || 'Sin ubicación registrada';
  }
</script>

<%@ include file="/includes/fin.jspf" %>