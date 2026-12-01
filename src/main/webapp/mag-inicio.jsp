<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:set var="rol" value="mag" scope="request" />
<c:set var="activo" value="inicio" scope="request" />
<c:set var="titulo" value="Inicio" scope="request" />
<c:set var="crumb" value="Inicio" scope="request" />

<%@ include file="/includes/inicio.jspf" %>

<div class="page-head">
  <div>
    <div class="eyebrow">
      ${not empty sessionScope.nombreSala ? sessionScope.nombreSala : 'Sala Asignada'}
      <c:if test="${not empty sessionScope.nombreDistrito}"> · ${sessionScope.nombreDistrito}</c:if>
    </div>
    <h1>Buen día, ${not empty saludoMagistrado ? saludoMagistrado : 'Magistratura'}</h1>
    <p class="sub">Consulta tus asuntos pendientes y las próximas audiencias de tu sala.</p>
  </div>
  <a class="btn" href="${pageContext.request.contextPath}/magistrados?action=tocas">Ver tocas recibidos</a>
</div>

<section class="kpis">
  <div class="kpi">
    <span>Tocas recibidos</span>
    <strong><fmt:formatNumber value="${recibidosMes}" minIntegerDigits="2" /></strong>
    <small>Durante ${mesActualTexto}</small>
  </div>

  <div class="kpi">
    <span>Próximas audiencias</span>
    <strong><fmt:formatNumber value="${proximasAudienciasCount}" minIntegerDigits="2" /></strong>
    <small>Hoy y mañana</small>
  </div>

  <div class="kpi">
    <span>Tocas concluidos</span>
    <strong><fmt:formatNumber value="${resueltosAnio}" minIntegerDigits="2" /></strong>
    <small>Acumulado del año</small>
  </div>
</section>

<section class="split">
  <div class="card">
    <div class="card-top">
      <h2>Próximas audiencias</h2>
      <span class="hint">${rangoFechasAudiencias}</span>
    </div>

    <c:if test="${empty listaProximasAudiencias}">
      <p class="sub" style="padding: 16px 0;">No hay audiencias programadas para hoy ni mañana.</p>
    </c:if>

    <c:forEach var="a" items="${listaProximasAudiencias}">
      <div class="aud">
        <time>${a.horario}<small>${a.fechaAudiencia == hoyDate ? 'HOY' : 'MAÑANA'}</small></time>
        <div>
          <b>Toca ${a.folioToca}</b>
            ${not empty a.nombreSala ? a.nombreSala : 'Sala'} · ${not empty a.modalidad ? a.modalidad : 'Presencial'}
        </div>
        <a href="${pageContext.request.contextPath}/magistrados?action=agenda&idToca=${a.idToca}">→</a>
      </div>
    </c:forEach>
  </div>

  <div class="card">
    <h2>Pendientes de programación</h2>
    <div class="big"><fmt:formatNumber value="${pendientesFecha}" minIntegerDigits="2" /></div>
    <p class="sub">Revisa los tocas recibidos y asigna una fecha de audiencia para dar continuidad al proceso.</p>
    <a class="btn" href="${pageContext.request.contextPath}/magistrados?action=tocas">
      Revisar tocas pendientes →
    </a>
  </div>
</section>

<%@ include file="/includes/fin.jspf" %>