<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<% request.setAttribute("rol","admin"); request.setAttribute("activo","salas"); request.setAttribute("titulo","Salas"); request.setAttribute("crumb","Salas"); %>
<%@ include file="/includes/inicio.jspf" %>
<div class="page-head">
  <div><div class="eyebrow">Gestión institucional</div><h1>Registro de salas</h1><p class="sub">Gestiona las salas y consulta su ubicación institucional.</p></div>
  <span class="fecha">19 nov 2026</span>
</div>
<form class="card" action="SalaServlet" method="post">
  <div class="card-top"><h2>Nueva sala</h2></div>
  <div class="grid g3">
    <div><label>Nombre / número de sala *</label><input name="nombre" placeholder="Ej. Primera Sala Civil" required></div>
    <div><label>Distrito judicial / circuito *</label><select name="distrito" required><option value="">Selecciona un distrito</option><option>Centro</option><option>Norte</option></select></div>
    <div><label>Materia / especialidad *</label><select name="materia" required><option value="">Selecciona una materia</option><option>Civil</option><option>Penal</option><option>Familiar</option></select></div>
  </div>
  <div style="margin-bottom:12px"><label>Ubicación · Sistema externo</label><div class="ro">Sede Centro · Av. Juárez 100, Edificio A, piso 2<em>Solo lectura</em></div></div>
  <p class="hint">↳ Ubicación proporcionada por el Sistema de Inmuebles. No es editable en esta plataforma.</p>
  <div class="form-foot"><span class="hint">* Campos obligatorios</span>
    <div class="actions"><button type="reset" class="btn light">Limpiar</button><button class="btn">Registrar sala</button></div></div>
</form>
<section class="card">
  <div class="card-top"><div><h2>Salas registradas</h2><p class="sub">Las ubicaciones se sincronizan desde el sistema externo.</p></div>
    <div class="search"><input type="search" placeholder="Buscar"></div></div>
  <table class="tabla">
    <tr><th>Sala</th><th>Distrito</th><th>Materia</th><th>Ubicación externa</th><th>Magistrado asignado</th><th>Estado</th><th>Acciones</th></tr>
    <tr><td>Primera Sala Civil</td><td>Centro</td><td>Civil</td><td>Sede Centro · Edificio A, piso 2</td><td>Elena Hernández García</td><td><span class="badge">Activo</span></td><td><a class="btn light sm" href="admin-salas-editar.jsp">Editar sala</a></td></tr>
    <tr><td>Segunda Sala Penal</td><td>Centro</td><td>Penal</td><td>Sede Centro · Edificio B, piso 1</td><td>Carlos Mendoza Ruiz</td><td><span class="badge">Activo</span></td><td><a class="btn light sm" href="admin-salas-editar.jsp">Editar sala</a></td></tr>
    <tr><td>Segunda Sala Familiar</td><td>Norte</td><td>Familiar</td><td>Sede Norte · Edificio A, piso 1</td><td>Sin magistratura asignada</td><td><span class="badge warn">Inactivo</span></td><td><a class="btn light sm" href="admin-salas-editar.jsp">Editar sala</a></td></tr>
    <tr><td>Tercera Sala Civil</td><td>Norte</td><td>Civil</td><td>Sede Norte · Edificio C, piso 2</td><td>Sin magistratura asignada</td><td><span class="badge warn">Inactivo</span></td><td><a class="btn light sm" href="admin-salas-editar.jsp">Editar sala</a></td></tr>
  </table>
</section>
<%@ include file="/includes/fin.jspf" %>
