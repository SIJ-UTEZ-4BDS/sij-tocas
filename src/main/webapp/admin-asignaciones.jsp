<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<% request.setAttribute("rol","admin"); request.setAttribute("activo","asignaciones"); request.setAttribute("titulo","Asignaciones"); request.setAttribute("crumb","Asignaciones"); %>
<%@ include file="/includes/inicio.jspf" %>
<div class="page-head">
  <div><div class="eyebrow">Gestión institucional</div><h1>Asignación de magistrado</h1><p class="sub">Vincula una persona magistrada con una sala activa.</p></div>
  <span class="fecha">19 nov 2026</span>
</div>
<form class="card" action="AsignacionServlet" method="post">
  <div class="card-top"><h2>Asignar magistrado a sala</h2></div>
  <p class="sub" style="margin-bottom:12px">Cada sala admite una sola persona magistrada activa. Selecciona una sala para consultar su sede.</p>
  <div class="grid g2">
    <div><label>Sala activa *</label><select name="sala" required><option>Segunda Sala Familiar · Distrito Norte</option><option>Primera Sala Civil · Distrito Centro</option></select></div>
    <div><label>Magistrado activo *</label><select name="magistrado" required><option>Adriana Torres Díaz · Familiar</option><option>Elena Hernández García · Civil</option></select></div>
  </div>
  <div><label>Ubicación de la sala</label><div class="ro">Sede Norte · Edificio A, piso 1<em>Solo lectura</em></div></div>
  <div class="form-foot"><span class="hint">La ubicación se completa automáticamente al seleccionar la sala.</span><button class="btn">Guardar asignación</button></div>
</form>
<section class="card">
  <div class="card-top"><div><h2>Asignaciones</h2><p class="sub">Solo se muestran salas activas.</p></div>
    <div class="search"><input type="search" placeholder="Buscar"></div></div>
  <table class="tabla">
    <tr><th>Sala</th><th>Magistrado asignado</th><th>Distrito</th><th>Estado</th><th>Acciones</th></tr>
    <tr><td>Primera Sala Civil</td><td>Elena Hernández García</td><td>Sede Centro · Edificio A, piso 2</td><td><span class="badge">Asignada</span></td><td><a class="btn light sm" href="admin-asignaciones-editar.jsp">Editar</a></td></tr>
    <tr><td>Segunda Sala Penal</td><td>Carlos Mendoza Ruiz</td><td>Sede Centro · Edificio B, piso 1</td><td><span class="badge">Asignada</span></td><td><a class="btn light sm" href="admin-asignaciones-editar.jsp">Editar</a></td></tr>
    <tr><td>Segunda Sala Familiar</td><td>Sin magistratura asignada</td><td>Sede Norte · Edificio A, piso 1</td><td><span class="badge warn">Sin asignar</span></td><td><a class="btn light sm" href="admin-asignaciones-editar.jsp">Editar</a></td></tr>
  </table>
</section>
<%@ include file="/includes/fin.jspf" %>
