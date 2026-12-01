<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<% request.setAttribute("rol","mag"); request.setAttribute("activo","agenda"); request.setAttribute("titulo","Subir resultado de audiencia"); request.setAttribute("crumb","Agenda"); %>
<%@ include file="/includes/inicio.jspf" %>
<p class="hint" style="margin-bottom:12px">Inicio / Subir resultado de audiencia</p>
<div class="page-head">
  <div><h1>Subir resultado de audiencia</h1><p class="sub">Registre la resolución y actualice el estado del toca.</p></div>
  <a class="btn light" href="mag-agenda.jsp">← Volver a la agenda</a>
</div>
<div class="split2">
  <div>
    <form class="card" action="ResultadoServlet" method="post">
      <h2>Resultado de la audiencia</h2><p class="hint">TOC-140/2026 · Expediente EXP-409/2026</p>
      <div style="text-align:right;margin:8px 0"><button type="button" class="btn sm">Agregar ponencia</button></div>
      <label><b>Resolución escrita</b></label>
      <textarea name="resolucion" placeholder="Escriba aquí la resolución" required></textarea>
      <div style="margin-top:16px"><label><b>Actualizar estado del toca *</b></label>
        <select name="estado"><option selected>Concluido</option><option>En revisión</option><option>Programado</option></select>
        <p class="hint" style="margin-top:6px">Al guardar, el expediente se moverá a Casos concluidos.</p></div>
      <div class="warn-box">ⓘ Verifique que la resolución corresponda a TOC-140/2026.</div>
      <div class="form-foot" style="margin-top:0"><span class="hint">* Campos obligatorios</span>
        <div class="actions"><a class="btn light" href="mag-agenda.jsp">Cancelar</a><button class="btn">Guardar resultado</button></div></div>
    </form>
  </div>
  <div>
    <section class="card">
      <div class="card-top"><h2>Audiencia de referencia</h2></div>
      <p><b>TOC-140/2026</b> <span class="badge">Programado</span></p>
      <dl class="dl one">
        <div><dt>Asunto</dt><dd>Apelación civil</dd></div><div><dt>Fecha y hora</dt><dd>23 oct 2026 · 09:00 a 10:00 h</dd></div>
        <div><dt>Zona horaria</dt><dd>Centro de México · UTC-6</dd></div><div><dt>Sala</dt><dd>Sala 01 · Civil</dd></div>
        <div><dt>Magistrado/a</dt><dd>Lucía Hernández Ruiz</dd></div><div><dt>Ubicación</dt><dd>Ciudad de México</dd></div>
      </dl>
    </section>
    <section class="card" style="background:#F7EFE4">
      <h2 style="font-size:15px;margin-bottom:8px">Antes de guardar</h2>
      <ul class="lista"><li>Adjunte la resolución completa y legible.</li><li>No incluya información ajena al expediente.</li><li>Confirme el estado final del toca.</li></ul>
    </section>
  </div>
</div>
<%@ include file="/includes/fin.jspf" %>
