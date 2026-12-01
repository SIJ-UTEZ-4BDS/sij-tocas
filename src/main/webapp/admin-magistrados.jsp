<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:set var="rol" value="admin" scope="request" />
<c:set var="activo" value="magistrados" scope="request" />
<c:set var="titulo" value="Magistrados" scope="request" />
<c:set var="crumb" value="Magistrados" scope="request" />

<%@ include file="/includes/inicio.jspf" %>

<div class="page-head">
  <div>
    <div class="eyebrow">Gestión institucional</div>
    <h1>Registro de magistrados</h1>
    <p class="sub">Registra y administra a las personas magistradas del sistema.</p>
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

<form class="card" action="${pageContext.request.contextPath}/admin-magistrados" method="post">
  <input type="hidden" name="action" value="registrar">

  <div class="card-top">
    <h2>Nuevo magistrado</h2>
    <span class="hint">* Campos obligatorios</span>
  </div>

  <div class="grid g3">
    <div>
      <label>Nombre completo *</label>
      <input name="nombre" placeholder="Ej. Ana Sofía Ramírez" required>
    </div>
    <div>
      <label>Cédula profesional / ID judicial *</label>
      <input name="cedula" placeholder="Ej. 12345678" required>
    </div>
    <div>
      <label>Correo institucional *</label>
      <input type="email" name="correo" placeholder="nombre@poderjudicial.gob.mx" required>
    </div>
  </div>

  <div class="grid g3">
    <div>
      <label>Materia / especialidad *</label>
      <select name="idMateria" required>
        <option value="">Selecciona una materia</option>
        <c:forEach var="mat" items="${listaMaterias}">
          <option value="${mat.id}">${mat.materiaNombre}</option>
        </c:forEach>
      </select>
    </div>
    <div class="hint" style="align-self:center">
      Solo los magistrados activos pueden asignarse a una sala.
    </div>
  </div>

  <div class="form-foot">
    <span class="hint">Los datos deben coincidir con el registro institucional.</span>
    <div class="actions">
      <button type="reset" class="btn light">Limpiar</button>
      <button type="submit" class="btn">Registrar magistrado</button>
    </div>
  </div>
</form>

<section class="card">
  <div class="card-top">
    <div>
      <h2>Magistrados registrados</h2>
      <p class="sub">Directorio de personas magistradas</p>
    </div>
    <form class="search" method="get" action="${pageContext.request.contextPath}/admin-magistrados">
      <input type="hidden" name="action" value="listar">
      <input type="search" name="texto" value="${param.texto}" placeholder="Buscar">
    </form>
  </div>

  <table class="tabla">
    <thead>
    <tr>
      <th>Nombre / correo</th>
      <th>Cédula / ID judicial</th>
      <th>Materia</th>
      <th>Estado</th>
      <th>Acciones</th>
    </tr>
    </thead>
    <tbody>
    <c:if test="${empty listaMagistrados}">
      <tr>
        <td colspan="5" style="text-align:center; padding: 24px;">
          No se encontraron magistrados registrados.
        </td>
      </tr>
    </c:if>

    <c:forEach var="m" items="${listaMagistrados}">
      <tr>
        <td>
            ${m.nombreCompleto}
          <small>${m.correo}</small>
        </td>
        <td>${m.cedula}</td>
        <td>${m.nombreMateria}</td>
        <td>
          <c:choose>
            <c:when test="${m.estado == 1}">
              <span class="badge">Activo</span>
            </c:when>
            <c:otherwise>
              <span class="badge off">Inactivo</span>
            </c:otherwise>
          </c:choose>
        </td>
        <td>
          <a href="${pageContext.request.contextPath}/admin-magistrados?action=editar&id=${m.idMag}">Editar</a> ·
          <a href="${pageContext.request.contextPath}/admin-magistrados?action=cambiarEstado&idUsuario=${m.idUsuario}&estado=${m.estado == 1 ? 0 : 1}">
              ${m.estado == 1 ? 'Desactivar' : 'Activar'}
          </a>
        </td>
      </tr>
    </c:forEach>
    </tbody>
  </table>
</section>

<%@ include file="/includes/fin.jspf" %>