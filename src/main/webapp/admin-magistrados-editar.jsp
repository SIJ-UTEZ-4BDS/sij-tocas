<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<% request.setAttribute("rol","admin"); request.setAttribute("activo","magistrados"); request.setAttribute("titulo","Editar magistrados"); request.setAttribute("crumb","Magistrados / Editar"); %>
<%@ include file="/includes/inicio.jspf" %>
<div class="page-head">
  <div><div class="eyebrow">Gestión institucional</div><h1>Editar magistrados</h1><p class="sub">Actualiza los datos del magistrado y consulta su asignación actual.</p></div>
  <span class="fecha">19 nov 2026</span>
</div>
<a class="btn light back" href="admin-magistrados.jsp">Volver a magistrados</a>
<form class="card" action="MagistradoServlet" method="post">
  <div class="card-top"><h2>Datos del magistrado</h2></div>
  <div class="grid g3">
    <div><label>Nombre completo *</label><input name="nombre" value="Elena Hernández García" required></div>
    <div><label>Número de empleado / ID judicial *</label><input name="idJudicial" value="PJ-00124" required></div>
    <div><label>Correo institucional *</label><input type="email" name="correo" value="elena.hernandez@poderjudicial.gob.mx" required></div>
  </div>
  <div class="grid g3">
    <div><label>Materia / especialidad *</label><select name="materia"><option selected>Civil</option><option>Penal</option><option>Familiar</option></select></div>
    <div><label>Estado *</label><select name="estado"><option selected>Activo</option><option>Inactivo</option></select></div>
    <div><label>Sala asignada</label><div class="ro">Primera Sala Civil<em>Solo lectura</em></div></div>
  </div>
  <p class="hint">Solo los magistrados activos pueden asignarse a una sala.</p>
  <p class="hint" style="margin-top:6px">↳ La asignación de sala se administra desde Asignaciones.</p>
  <div class="form-foot"><span class="hint">* Campos obligatorios</span>
    <div class="actions"><a class="btn light" href="admin-magistrados.jsp">Cancelar</a><button class="btn">Guardar cambios</button></div></div>
</form>
<%@ include file="/includes/fin.jspf" %>
