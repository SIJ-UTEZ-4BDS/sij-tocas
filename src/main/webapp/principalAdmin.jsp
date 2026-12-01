<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:set var="rol" value="admin" scope="request" />
<c:set var="activo" value="inicio" scope="request" />
<c:set var="titulo" value="Inicio" scope="request" />
<c:set var="crumb" value="Administración" scope="request" />

<%@ include file="/includes/inicio.jspf" %>

<div class="page-head">
    <div>
        <div class="eyebrow">Gestión institucional</div>
        <h1>Panel de administración</h1>
        <p class="sub">Administra las salas, magistraturas y asignaciones del órgano jurisdiccional.</p>
    </div>
</div>

<section class="kpis">
    <div class="kpi">
        <span>Salas registradas</span>
        <strong><fmt:formatNumber value="${totalSalas}" minIntegerDigits="2" /></strong>
        <small>${salasActivas} activas · ${salasInactivas} inactivas</small>
    </div>

    <div class="kpi">
        <span>Magistraturas</span>
        <strong><fmt:formatNumber value="${totalMagistrados}" minIntegerDigits="2" /></strong>
        <small>${magActivos} activas · ${magInactivos} inactivas</small>
    </div>

    <div class="kpi">
        <span>Salas con asignación</span>
        <strong><fmt:formatNumber value="${salasAsignadas}" minIntegerDigits="2" /></strong>
        <small>de ${salasActivas} salas activas</small>
    </div>

    <div class="kpi">
        <span>Por asignar</span>
        <strong><fmt:formatNumber value="${salasSinAsignar}" minIntegerDigits="2" /></strong>
        <small>${salasSinAsignar == 1 ? 'Sala pendiente de vinculación' : 'Salas pendientes de vinculación'}</small>
    </div>
</section>

<section class="card">
    <div class="card-top">
        <h2>Cobertura de asignación</h2>
    </div>

    <div style="display: flex; align-items: baseline; gap: 10px; margin-bottom: 14px;">
        <strong style="font-size: 2rem; line-height: 1;">${porcentajeCobertura}%</strong>
        <span class="sub">de salas activas con magistrado</span>
    </div>

    <div style="width: 100%; height: 8px; background: #eceae4; border-radius: 99px; overflow: hidden; margin-bottom: 14px;">
        <div style="width: ${porcentajeCobertura}%; height: 100%; background: #3b5239; border-radius: 99px;"></div>
    </div>

    <c:if test="${salasSinAsignar > 0}">
        <p class="hint" style="margin-bottom: 16px;">
            ● Faltan magistrados por asignar (${salasSinAsignar} ${salasSinAsignar == 1 ? 'sala disponible' : 'salas disponibles'})
        </p>
    </c:if>

    <div class="actions">
        <a class="btn light" href="${pageContext.request.contextPath}/SalaServlet?action=asignaciones">
            Gestionar asignaciones →
        </a>
    </div>
</section>

<p class="hint">Información institucional · Actualización al ${fechaActualizacion}</p>

<%@ include file="/includes/fin.jspf" %>