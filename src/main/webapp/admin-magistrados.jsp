<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<% request.setAttribute("rol","admin"); request.setAttribute("activo","magistrados"); request.setAttribute("titulo","Magistrados"); request.setAttribute("crumb","Magistrados"); %>
<%@ include file="/includes/inicio.jspf" %>
<div class="page-head">
  <div><div class="eyebrow">Gestión institucional</div><h1>Registro de magistrados</h1><p class="sub">Registra y administra a las personas magistradas del sistema.</p></div>
  <span class="fecha">19 nov 2026</span>
</div>
<form class="card" action="MagistradoServlet" method="post">
  <div class="card-top"><h2>Nuevo magistrado</h2><span class="hint">* Campos obligatorios</span></div>
  <div class="grid g3">
    <div><label>Nombre completo *</label><input name="nombre" placeholder="Ej. Ana Sofía Ramírez" required></div>
    <div><label>Número de empleado / ID judicial *</label><input name="idJudicial" placeholder="Ej. PJ-00184" required></div>
    <div><label>Correo institucional *</label><input type="email" name="correo" placeholder="nombre@poderjudicial.gob.mx" required></div>
  </div>
  <div class="grid g3">
    <div><label>Materia / especialidad *</label>
      <select name="materia" required><option value="">Selecciona una materia</option><option>Civil</option><option>Penal</option><option>Familiar</option></select></div>
    <div class="hint" style="align-self:center">Solo los magistrados activos pueden asignarse a una sala.</div>
  </div>
  <div class="form-foot"><span class="hint">Los datos deben coincidir con el registro institucional.</span>
    <div class="actions"><button type="reset" class="btn light">Limpiar</button><button class="btn">Registrar magistrado</button></div></div>
</form>
<section class="card">
  <div class="card-top"><div><h2>Magistrados registrados</h2><p class="sub">Directorio de personas magistradas</p></div>
    <div class="search"><input type="search" placeholder="Buscar"></div></div>
  <table class="tabla">
    <tr><th>Nombre / correo</th><th>ID judicial</th><th>Materia</th><th>Estado</th><th>Acciones</th></tr>
    <tr><td>Elena Hernández García<small>elena.hernandez@poderjudicial.gob.mx</small></td><td>PJ-00124</td><td>Civil</td><td><span class="badge">Activo</span></td><td><a href="admin-magistrados-editar.jsp">Editar</a> · <a href="#">Desactivar</a></td></tr>
    <tr><td>Carlos Mendoza Ruiz<small>carlos.mendoza@poderjudicial.gob.mx</small></td><td>PJ-00131</td><td>Penal</td><td><span class="badge">Activo</span></td><td><a href="admin-magistrados-editar.jsp">Editar</a> · <a href="#">Desactivar</a></td></tr>
    <tr><td>Adriana Torres Díaz<small>adriana.torres@poderjudicial.gob.mx</small></td><td>PJ-00147</td><td>Familiar</td><td><span class="badge">Activo</span></td><td><a href="admin-magistrados-editar.jsp">Editar</a> · <a href="#">Desactivar</a></td></tr>
  </table>
</section>
<%@ include file="/includes/fin.jspf" %>
