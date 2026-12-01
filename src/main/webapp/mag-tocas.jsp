<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<% request.setAttribute("rol","mag"); request.setAttribute("activo","tocas"); request.setAttribute("titulo","Tocas"); request.setAttribute("crumb","Tocas"); %>
<% boolean prog = request.getParameter("programada") != null; %>
<%@ include file="/includes/inicio.jspf" %>
<div class="page-head">
  <div><div class="eyebrow">Primera Sala Civil · Distrito Centro</div><h1>Tocas recibidos</h1><p class="sub">Consulta el expediente de cada toca y programa sus audiencias.</p></div>
  <span class="fecha">19 nov 2026</span>
</div>
<% if (prog) { %>
<div class="banner"><div><b>✓ Audiencia programada correctamente</b>Toca 00482/2026 · Viernes 20 de noviembre · 11:30–12:30 h · Primera Sala Civil</div>
  <a class="btn light sm" href="mag-agenda.jsp">Ver en agenda →</a></div>
<% } %>
<section class="kpis">
  <div class="kpi row"><span>Recibidos este mes</span><strong>24</strong></div>
  <div class="kpi row"><span>Pendientes de fecha</span><strong><%= prog ? "07" : "08" %></strong></div>
  <div class="kpi row"><span>Resueltos este mes</span><strong>06</strong></div>
</section>
<div class="toolbar">
  <input type="search" placeholder="Buscar por número de toca u órgano de origen">
  <select><option>Estado: todos</option><option>Por programar</option><option>Programado</option><option>En revisión</option><option>Resuelto</option></select>
  <select><option>Materia: civil</option></select>
  <select><option>Noviembre 2026</option></select>
</div>
<section class="card">
  <div class="card-top"><h2>Listado de tocas</h2><span class="hint">24 tocas en noviembre</span></div>
  <table class="tabla">
    <tr><th>Toca</th><th>Asunto</th><th>Órgano de origen</th><th>Recibido</th><th>Estado</th><th>Audiencia</th><th>Acción</th></tr>
    <tr><td class="id">00482/2026</td><td>Apelación civil</td><td>Juzgado 3.º Civil</td><td>19 nov 2026</td>
      <td><% if (prog) { %><span class="badge">Programado</span><% } else { %><span class="badge warn">Por programar</span><% } %></td>
      <td><%= prog ? "20 nov · 11:30 h" : "Sin programar" %></td><td><a href="#" onclick="abrir('m-detalle');return false">Ver →</a></td></tr>
    <tr><td class="id">00479/2026</td><td>Apelación civil</td><td>Juzgado 1.º Civil</td><td>18 nov 2026</td><td><span class="badge">Programado</span></td><td>20 nov · 09:00 h</td><td><a href="#" onclick="abrir('m-detalle');return false">Ver →</a></td></tr>
    <tr><td class="id">00473/2026</td><td>Queja</td><td>Juzgado 5.º Civil</td><td>18 nov 2026</td><td><span class="badge off">En revisión</span></td><td>Sin programar</td><td><a href="#" onclick="abrir('m-detalle');return false">Ver →</a></td></tr>
    <tr><td class="id">00465/2026</td><td>Apelación civil</td><td>Juzgado 2.º Civil</td><td>17 nov 2026</td><td><span class="badge">Programado</span></td><td>19 nov · 12:00 h</td><td><a href="#" onclick="abrir('m-detalle');return false">Ver →</a></td></tr>
    <tr><td class="id">00458/2026</td><td>Apelación civil</td><td>Juzgado 4.º Civil</td><td>16 nov 2026</td><td><span class="badge off">Resuelto</span></td><td>Concluido</td><td><a href="#" onclick="abrir('m-detalle');return false">Ver →</a></td></tr>
    <tr><td class="id">00451/2026</td><td>Queja</td><td>Juzgado 3.º Civil</td><td>16 nov 2026</td><td><span class="badge">Programado</span></td><td>19 nov · 10:00 h</td><td><a href="#" onclick="abrir('m-detalle');return false">Ver →</a></td></tr>
  </table>
</section>
<p class="hint">La información de los expedientes es confidencial. Uso exclusivo de personal autorizado.</p>
<%@ include file="/includes/modales-toca.jspf" %>
<%@ include file="/includes/fin.jspf" %>
