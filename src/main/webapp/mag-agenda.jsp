<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:set var="rol" value="mag" scope="request" />
<c:set var="activo" value="agenda" scope="request" />
<c:set var="titulo" value="Agenda de audiencias" scope="request" />
<c:set var="crumb" value="Agenda" scope="request" />

<%@ include file="/includes/inicio.jspf" %>

<div class="page-head">
  <div>
    <div class="eyebrow">
      ${not empty sessionScope.nombreSala ? sessionScope.nombreSala : 'Sala Asignada'}
      <c:if test="${not empty sessionScope.nombreDistrito}"> · ${sessionScope.nombreDistrito}</c:if>
    </div>
    <h1>Agenda de audiencias</h1>
    <p class="sub">Organiza las audiencias y consulta la disponibilidad de tu sala.</p>
  </div>
  <a class="btn" href="${pageContext.request.contextPath}/magistrados?action=tocas&estado=porProgramar">
    Programar audiencia
  </a>
</div>

<section class="card">
  <div class="card-top">
    <h2>${rangoSemanaTexto}</h2>
    <div class="actions">
      <a class="btn light sm" href="${pageContext.request.contextPath}/magistrados?action=agenda&fecha=${semanaAnterior}">‹</a>
      <a class="btn light sm" href="${pageContext.request.contextPath}/magistrados?action=agenda&fecha=${hoyDate}">Hoy</a>
      <a class="btn light sm" href="${pageContext.request.contextPath}/magistrados?action=agenda&fecha=${semanaSiguiente}">›</a>
    </div>
  </div>

  <div class="grid" style="grid-template-columns: repeat(7, 1fr); gap: 10px;">
    <c:forEach var="dia" items="${diasSemana}" varStatus="st">
      <c:set var="esSeleccionado" value="${dia == fechaSeleccionada}" />
      <a href="${pageContext.request.contextPath}/magistrados?action=agenda&fecha=${dia}"
         style="text-decoration:none; text-align:center; padding:14px 8px; border-radius:10px;
                 background:${esSeleccionado ? '#3b5239' : '#f4f2ed'};
                 color:${esSeleccionado ? '#ffffff' : '#2c2c2c'};">
        <small style="display:block; font-size:0.7rem; opacity:0.8; margin-bottom:4px;">
          <c:choose>
            <c:when test="${st.index == 0}">LUN</c:when>
            <c:when test="${st.index == 1}">MAR</c:when>
            <c:when test="${st.index == 2}">MIÉ</c:when>
            <c:when test="${st.index == 3}">JUE</c:when>
            <c:when test="${st.index == 4}">VIE</c:when>
            <c:when test="${st.index == 5}">SÁB</c:when>
            <c:otherwise>DOM</c:otherwise>
          </c:choose>
        </small>
        <strong style="font-size:1.25rem;">${dia.dayOfMonth}</strong>
      </a>
    </c:forEach>
  </div>
</section>

<div class="card-top" style="margin-top: 20px;">
  <h2>Audiencias de tu sala</h2>
  <span class="hint">${not empty sessionScope.nombreSala ? sessionScope.nombreSala : 'Sala'} · Hora del centro de México</span>
</div>

<section class="card">
  <c:if test="${empty listaAudienciasSemana}">
    <p class="sub" style="padding: 18px 0;">No hay audiencias programadas para esta semana.</p>
  </c:if>

  <c:forEach var="a" items="${listaAudienciasSemana}">
    <div class="aud" style="display:flex; justify-content:space-between; align-items:center; padding:14px 0; border-bottom:1px solid #eceae4;">
      <div style="display:flex; gap:24px; align-items:center;">
        <div style="min-width:110px;">
          <small style="display:block; color:#777; font-size:0.75rem;">${a.fechaAudiencia}</small>
          <strong>${a.horario}–${a.horario.plusHours(1)}</strong>
        </div>
        <div>
          <b>Toca ${a.folioToca}</b>
          <div class="sub" style="margin:0;">
              ${not empty a.modalidad ? a.modalidad : 'Presencial'} · ${not empty a.nombreSala ? a.nombreSala : 'Sala asignada'}
          </div>
        </div>
      </div>

      <a class="badge" style="text-decoration:none;"
         href="${pageContext.request.contextPath}/magistrados?action=tocas&idToca=${a.idToca}">
        Programada
      </a>
    </div>
  </c:forEach>
</section>

<div class="card" style="margin-top:14px; padding:14px 18px;">
  <span class="hint">ⓘ La programación considera la sala asignada y los horarios ya reservados. Todas las horas se muestran en horario del centro de México.</span>
</div>

<%@ include file="/includes/fin.jspf" %>