<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:set var="rol" value="admin" scope="request" />
<c:set var="activo" value="magistrados" scope="request" />
<c:set var="titulo" value="Editar magistrados" scope="request" />
<c:set var="crumb" value="Magistrados / Editar" scope="request" />

<%@ include file="/includes/inicio.jspf" %>

<div class="page-head">
  <div>
    <div class="eyebrow">GESTIÓN INSTITUCIONAL</div>
    <h1>Editar magistrados</h1>
    <p class="sub">Actualiza los datos del magistrado y consulta su asignación actual.</p>
  </div>
  <span class="fecha">${fechaHoy}</span>
</div>

<a class="btn light back" href="${pageContext.request.contextPath}/admin-magistrados?action=listar">
  Volver a magistrados
</a>

<c:if test="${not empty sessionScope.errorMsg}">
  <div class="banner" style="border-left: 4px solid #c0392b; background: #fdecea; margin-bottom: 16px;">
    <div><b>⚠ ${sessionScope.errorMsg}</b></div>
  </div>
  <c:remove var="errorMsg" scope="session" />
</c:if>

<form class="card" action="${pageContext.request.contextPath}/admin-magistrados" method="post">
  <input type="hidden" name="action" value="actualizar">
  <input type="hidden" name="idMagistrado" value="${magistradoEditar.id}">
  <input type="hidden" name="idUsuario" value="${magistradoEditar.usuario.idUsuario}">

  <div class="card-top">
    <h2>Datos del magistrado</h2>
  </div>

  <div class="grid g3">
    <div>
      <label>Nombre completo *</label>
      <input type="text"
             name="nombre"
             value="${magistradoEditar.usuario.nombreCompleto}"
             required>
    </div>

    <div>
      <label>Número de empleado / ID judicial *</label>
      <input type="text"
             name="cedula"
             value="${magistradoEditar.cedula}"
             required>
    </div>

    <div>
      <label>Correo institucional *</label>
      <input type="email"
             name="correo"
             value="${magistradoEditar.usuario.correo}"
             required>
    </div>
  </div>

  <div class="grid g3" style="margin-top: 14px;">
    <div>
      <label>Materia / especialidad *</label>
      <select name="idMateria" required>
        <option value="">Selecciona una materia</option>
        <c:forEach var="mat" items="${listaMaterias}">
          <option value="${mat.id}" ${mat.id == magistradoEditar.idMateria ? 'selected' : ''}>
              ${mat.materiaNombre}
          </option>
        </c:forEach>
      </select>
    </div>

    <div>
      <label>Estado *</label>
      <select name="activo" required>
        <option value="1" ${magistradoEditar.usuario.activo == 1 ? 'selected' : ''}>Activo</option>
        <option value="0" ${magistradoEditar.usuario.activo == 0 ? 'selected' : ''}>Inactivo</option>
      </select>
    </div>

    <div>
      <label>Sala asignada</label>
      <div class="ro">
        ${not empty salaAsignada ? salaAsignada : 'Sin sala asignada'}
        <em>Solo lectura</em>
      </div>
    </div>
  </div>

  <div style="margin-top: 12px;">
    <small class="hint" style="display:block;">Solo los magistrados activos pueden asignarse a una sala.</small>
    <small class="hint" style="display:block; margin-top:4px;">
      ⓘ La asignación de sala se administra desde Asignaciones.
    </small>
  </div>

  <div class="form-foot">
    <span class="hint">* Campos obligatorios</span>
    <div class="actions">
      <a class="btn light" href="${pageContext.request.contextPath}/admin-magistrados?action=listar">Cancelar</a>
      <button type="submit" class="btn">Guardar cambios</button>
    </div>
  </div>
</form>

<%@ include file="/includes/fin.jspf" %>