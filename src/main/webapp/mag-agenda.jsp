<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<% request.setAttribute("rol","mag"); request.setAttribute("activo","agenda"); request.setAttribute("titulo","Agenda"); request.setAttribute("crumb","Agenda"); %>
<%@ include file="/includes/inicio.jspf" %>
<div class="page-head">
  <div><div class="eyebrow">Primera Sala Civil · Distrito Centro</div><h1>Agenda de audiencias</h1><p class="sub">Organiza las audiencias y consulta la disponibilidad de tu sala.</p></div>
  <a class="btn" href="mag-tocas.jsp">Programar audiencia</a>
</div>
<section class="card">
  <div class="card-top"><h2>16–22 de noviembre de 2026</h2>
    <div class="actions"><button class="btn light sm">‹</button><button class="btn light sm">Hoy</button><button class="btn light sm">›</button></div></div>
  <div class="week" style="margin-bottom:0">
    <div class="day"><small>LUN</small>16</div><div class="day"><small>MAR</small>17</div><div class="day"><small>MIÉ</small>18</div>
    <div class="day sel"><small>JUE</small>19</div><div class="day hl"><small>VIE</small>20</div><div class="day"><small>SÁB</small>21</div><div class="day"><small>DOM</small>22</div>
  </div>
</section>
<div class="card-top"><h2 style="font-size:16px">Audiencias de tu sala</h2><span class="hint">Primera Sala Civil · Hora del centro de México</span></div>
<section class="card">
  <div class="aud"><time style="width:120px"><small>JUE 19 NOV</small>10:00–11:00</time><div><b>Toca 00451/2026 · Queja</b>Presencial · Sede Centro, Edificio A, piso 2</div><span class="badge">Programada</span></div>
  <div class="aud"><time style="width:120px"><small>JUE 19 NOV</small>12:00–13:00</time><div><b>Toca 00465/2026 · Apelación civil</b>Presencial · Sede Centro, Edificio A, piso 2</div><span class="badge">Programada</span></div>
  <div class="aud" style="border:0"><time style="width:120px"><small>VIE 20 NOV</small>09:00–10:00</time><div><b>Toca 00479/2026 · Apelación civil</b>Presencial · Sede Centro, Edificio A, piso 2</div><span class="badge">Programada</span></div>
</section>
<div class="card note">ⓘ La programación considera la sala asignada y los horarios ya reservados. Todas las horas se muestran en horario del centro de México.</div>
<%@ include file="/includes/fin.jspf" %>
