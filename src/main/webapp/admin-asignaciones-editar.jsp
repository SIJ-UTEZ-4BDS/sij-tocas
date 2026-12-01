<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<% request.setAttribute("rol","admin"); request.setAttribute("activo","asignaciones"); request.setAttribute("titulo","Editar asignación"); request.setAttribute("crumb","Asignaciones / Editar"); %>
<%@ include file="/includes/inicio.jspf" %>
<div class="page-head">
  <div><div class="eyebrow">Gestión institucional</div><h1>Editar asignación</h1><p class="sub">Actualiza los datos de la asignación y consulta su información institucional.</p></div>
  <span class="fecha">19 nov 2026</span>
</div>
<a class="btn light back" href="admin-asignaciones.jsp">Volver a asignaciones</a>
<form class="card" action="AsignacionServlet" method="post">
  <div class="card-top"><h2>Datos de la asignación</h2></div>
  <div class="grid g2">
    <div><label>Sala activa *</label><select name="sala"><option selected>Segunda Sala Familiar · Distrito Norte</option><option>Primera Sala Civil · Distrito Centro</option></select></div>
    <div><label>Magistrado activo *</label><select name="magistrado"><option selected>Adriana Torres Díaz · Familiar</option><option>Elena Hernández García · Civil</option></select></div>
  </div>
  <div><label>Ubicación de la sala</label><div class="ro">Sede Norte · Edificio A, piso 1<em>Solo lectura</em></div></div>
  <div class="form-foot"><span class="hint">* Campos obligatorios</span>
    <div class="actions"><a class="btn light" href="admin-asignaciones.jsp">Cancelar</a><button class="btn">Guardar cambios</button></div></div>
</form>
<%@ include file="/includes/fin.jspf" %>
