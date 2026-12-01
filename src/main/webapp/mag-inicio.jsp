<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<% request.setAttribute("rol","mag"); request.setAttribute("activo","inicio"); request.setAttribute("titulo","Inicio"); request.setAttribute("crumb","Inicio"); %>
<%@ include file="/includes/inicio.jspf" %>
<div class="page-head">
  <div><div class="eyebrow">Primera Sala Civil · Distrito Centro</div><h1>Buen día, magistrada Hernández</h1><p class="sub">Consulta tus asuntos pendientes y las próximas audiencias de tu sala.</p></div>
  <a class="btn" href="mag-tocas.jsp">Ver tocas recibidos</a>
</div>
<section class="kpis">
  <div class="kpi"><span>Tocas recibidos</span><strong>24</strong><small>Durante noviembre de 2026</small></div>
  <div class="kpi"><span>Próximas audiencias</span><strong>03</strong><small>Hoy y mañana</small></div>
  <div class="kpi"><span>Tocas concluidos</span><strong>148</strong><small>Acumulado del año</small></div>
</section>
<section class="split">
  <div class="card">
    <div class="card-top"><h2>Próximas audiencias</h2><span class="hint">19–20 NOV</span></div>
    <div class="aud"><time>10:00<small>HOY</small></time><div><b>Toca 00451/2026</b>Primera Sala Civil · Presencial</div><a href="mag-agenda.jsp">→</a></div>
    <div class="aud"><time>12:00<small>HOY</small></time><div><b>Toca 00465/2026</b>Primera Sala Civil · Presencial</div><a href="mag-agenda.jsp">→</a></div>
    <div class="aud"><time>09:00<small>MAÑANA</small></time><div><b>Toca 00479/2026</b>Primera Sala Civil · Presencial</div><a href="mag-agenda.jsp">→</a></div>
  </div>
  <div class="card">
    <h2>Pendientes de programación</h2>
    <div class="big">08</div>
    <p class="sub">Revisa los tocas recibidos y asigna una fecha de audiencia para dar continuidad al proceso.</p>
    <a class="btn" href="mag-tocas.jsp">Revisar tocas pendientes →</a>
  </div>
</section>
<%@ include file="/includes/fin.jspf" %>
