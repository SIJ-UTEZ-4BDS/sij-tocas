<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<% request.setAttribute("rol","admin"); request.setAttribute("activo","salas"); request.setAttribute("titulo","Editar salas"); request.setAttribute("crumb","Salas / Editar"); %>
<%@ include file="/includes/inicio.jspf" %>
<div class="page-head">
  <div><div class="eyebrow">Gestión institucional</div><h1>Editar salas</h1><p class="sub">Actualiza los datos de la sala y consulta su información institucional.</p></div>
  <span class="fecha">19 nov 2026</span>
</div>
<a class="btn light back" href="admin-salas.jsp">Volver a salas</a>
<form class="card" action="SalaServlet" method="post">
  <div class="card-top"><h2>Datos de la sala</h2></div>
  <div class="grid g3">
    <div><label>Nombre / número de sala *</label><input name="nombre" value="Primera Sala Civil" required></div>
    <div><label>Distrito judicial / circuito *</label><select name="distrito"><option selected>Centro</option><option>Norte</option></select></div>
    <div><label>Materia / especialidad *</label><select name="materia"><option selected>Civil</option><option>Penal</option><option>Familiar</option></select></div>
  </div>
  <div class="grid g3">
    <div><label>Estado *</label><select name="estado"><option selected>Activo</option><option>Inactivo</option></select></div>
    <div style="grid-column:span 2"><label>Magistrado asignado</label><div class="ro">Elena Hernández García<em>Solo lectura</em></div>
      <p class="hint" style="margin-top:6px">↳ La asignación del magistrado se administra desde Asignaciones. No es editable en esta plataforma.</p></div>
  </div>
  <div style="margin-bottom:12px"><label>Ubicación · Sistema externo</label><div class="ro">Sede Centro · Av. Juárez 100, Edificio A, piso 2<em>Solo lectura</em></div></div>
  <p class="hint">↳ Ubicación proporcionada por el Sistema de Inmuebles. No es editable en esta plataforma.</p>
  <div class="form-foot"><span class="hint">* Campos obligatorios</span>
    <div class="actions"><a class="btn light" href="admin-salas.jsp">Cancelar</a><button class="btn">Guardar cambios</button></div></div>
</form>
<%@ include file="/includes/fin.jspf" %>
