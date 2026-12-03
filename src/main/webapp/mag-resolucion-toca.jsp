<%--
  Created by IntelliJ IDEA.
  User: jaca8
  Date: 12/2/2026
  Time: 10:11 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:set var="rol" value="magistrado" scope="request" />
<c:set var="activo" value="tocas" scope="request" />
<c:set var="titulo" value="Resolución del toca" scope="request" />
<c:set var="crumb" value="Resolución del toca" scope="request" />

<%@ include file="/includes/inicio.jspf" %>

<div class="page-head">
    <div>
        <div class="eyebrow">Sistema de gestión judicial / Tocas concluidos</div>
        <h1>Resolución del toca</h1>
        <p class="sub">Expediente resuelto en modo de consulta. El documento y las ponencias son inmutables.</p>
    </div>
    <div class="actions">
        <a class="btn light" href="${pageContext.request.contextPath}/magistrados?action=tocas">
            ← Volver a tocas
        </a>
        <c:if test="${not empty documentoResolucion or not empty listaPonencias}">
            <button type="button" class="btn" onclick="generarPdfResolucionToca()">
                Generar PDF
            </button>
        </c:if>
    </div>
</div>

<c:if test="${not empty sessionScope.okMsg}">
    <div class="banner">
        <div><b>✓ ${sessionScope.okMsg}</b></div>
    </div>
    <c:remove var="okMsg" scope="session" />
</c:if>

<c:if test="${not empty sessionScope.errorMsg}">
    <div class="banner" style="border-left: 4px solid #c0392b; background: #fdecea;">
        <div><b>⚠ ${sessionScope.errorMsg}</b></div>
    </div>
    <c:remove var="errorMsg" scope="session" />
</c:if>

<div class="grid g2" style="gap: 20px; align-items: start;">
    <div>
        <%-- ESTADO Y DOCUMENTO DE RESOLUCIÓN (SOLO LECTURA) --%>
        <section class="card" style="margin-bottom: 20px;">
            <div class="card-top" style="display:flex; justify-content:space-between; align-items:flex-start; gap:12px;">
                <div>
                    <h2>Resultado y resolución</h2>
                    <p class="sub">
                        ${not empty detalleToca.folioToca ? detalleToca.folioToca : 'Toca'}
                        <c:if test="${not empty detalleToca.numeroExpediente}">
                            · Expediente ${detalleToca.numeroExpediente}
                        </c:if>
                    </p>
                </div>
                <span class="badge off">Concluido</span>
            </div>

            <div style="margin-bottom: 14px;">
                <label for="selEstadoResuelto">Estado del toca</label>
                <select id="selEstadoResuelto" disabled style="background:#f1efe9; cursor:not-allowed;">
                    <option value="resuelto" selected>Concluido</option>
                </select>
                <small class="hint" style="display:block; margin-top:6px;">
                    Este toca ya se encuentra resuelto; el estado, las ponencias y el documento no pueden modificarse.
                </small>
            </div>

            <div style="margin-bottom: 14px;">
                <label>Documento de resolución consolidado</label>
                <c:choose>
                    <c:when test="${not empty documentoResolucion}">
                        <div style="background:#faf9f6; border:1px solid #d8d4c8; border-radius:10px; padding:14px;">
                            <div style="display:flex; justify-content:space-between; align-items:center; gap:10px; margin-bottom:10px; flex-wrap:wrap;">
                                <b>${not empty documentoResolucion.nombreDoc ? documentoResolucion.nombreDoc : 'Resolución oficial del toca'}</b>
                                <small class="hint">
                                    Emitida el ${not empty documentoResolucion.fechaCierre ? documentoResolucion.fechaCierre : '—'}
                                </small>
                            </div>
                            <textarea rows="10"
                                      readonly
                                      disabled
                                      style="width:100%; padding:10px; border-radius:8px; border:1px solid #d8d4c8; background:#f1efe9; color:#1f2421; line-height:1.5;"><c:out value="${documentoResolucion.documentoUnido}" /></textarea>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div style="background:#f6f4ef; padding:12px 14px; border-radius:10px; color:#666; font-size:0.9rem;">
                            No hay un documento consolidado registrado para este toca.
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>

            <div class="banner" style="background:#f6f4ef; border-left: 4px solid #8a6d3b; margin-bottom: 0;">
                <div>
                    Documento de carácter definitivo para <b>${not empty detalleToca.folioToca ? detalleToca.folioToca : 'este toca'}</b>.
                </div>
            </div>
        </section>

        <%-- PONENCIAS REGISTRADAS (SOLO LECTURA) --%>
        <c:if test="${not empty listaPonencias}">
            <section class="card" id="seccionPonencias">
                <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:12px;">
                    <h2 style="margin:0;">Ponencias del toca</h2>
                    <span class="hint">${listaPonencias.size()} registradas</span>
                </div>

                <div style="display:flex; flex-direction:column; gap:12px;">
                    <c:forEach var="p" items="${listaPonencias}">
                        <div style="background:#faf9f6; border:1px solid #e2dfd5; border-radius:10px; padding:14px;">
                            <div style="display:flex; justify-content:space-between; align-items:flex-end; gap:12px; margin-bottom:10px; flex-wrap:wrap;">
                                <div style="flex:1; min-width:200px;">
                                    <label style="display:block; margin-bottom:4px;">Ponencia</label>
                                    <input type="text"
                                           value="${p.nombrePonencia}"
                                           disabled
                                           readonly
                                           style="width:100%; font-weight:700; padding:8px 10px; border-radius:8px; border:1px solid #d8d4c8; background:#f1efe9;">
                                </div>

                                <div style="min-width:150px;">
                                    <label style="display:block; margin-bottom:4px;">Estado</label>
                                    <div style="padding:8px 12px; border-radius:8px; border:1px solid #d8d4c8; background:#f1efe9; display:flex; align-items:center; justify-content:center;">
                                        <span class="badge off">Finalizada</span>
                                    </div>
                                </div>
                            </div>

                            <div style="margin-bottom:10px;">
                                <label style="display:block; margin-bottom:4px;">Contenido de la ponencia</label>
                                <textarea rows="4"
                                          disabled
                                          readonly
                                          style="width:100%; padding:10px; border-radius:8px; border:1px solid #d8d4c8; background:#f1efe9;">${p.texto}</textarea>
                            </div>

                            <div style="display:flex; gap:14px; flex-wrap:wrap;">
                                <small class="hint">
                                    <b>Creación:</b> ${not empty p.fechaCreacion ? p.fechaCreacion : '—'}
                                </small>
                                <small class="hint">
                                    <b>Última edición:</b> ${not empty p.fechaMod ? p.fechaMod : '—'}
                                </small>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </section>
        </c:if>
    </div>

    <%-- AUDIENCIA DE REFERENCIA (SOLO LECTURA, SIN BOTÓN REPROGRAMAR) --%>
    <aside class="card">
        <div style="display:flex; justify-content:space-between; align-items:center; gap:8px; margin-bottom:14px; flex-wrap:wrap;">
            <h2 style="margin:0;">Audiencia de referencia</h2>
            <span class="badge off">Concluido</span>
        </div>

        <div style="font-weight:700; font-size:1.05rem; margin-bottom:14px;">
            ${not empty detalleToca.folioToca ? detalleToca.folioToca : '—'}
        </div>

        <div style="margin-bottom:12px;">
            <small class="hint">Asunto</small>
            <div><b>${not empty detalleToca.materia ? detalleToca.materia : 'Sin especificar'}</b></div>
        </div>

        <div style="margin-bottom:12px;">
            <small class="hint">Fecha y hora</small>
            <div>
                <b>
                    <c:choose>
                        <c:when test="${not empty detalleToca.fechaAudiencia}">
                            ${detalleToca.fechaAudiencia}
                            <c:if test="${not empty detalleToca.horario}"> · ${detalleToca.horario} h</c:if>
                        </c:when>
                        <c:otherwise>Sin programar</c:otherwise>
                    </c:choose>
                </b>
            </div>
        </div>

        <div style="margin-bottom:12px;">
            <small class="hint">Zona horaria</small>
            <div><b>Centro de México · UTC-6</b></div>
        </div>

        <hr style="border:none; border-top:1px solid #eceae4; margin:12px 0;">

        <div style="margin-bottom:12px;">
            <small class="hint">Sala</small>
            <div><b>${not empty detalleToca.nombreSala ? detalleToca.nombreSala : 'Sin sala asignada'}</b></div>
        </div>

        <div style="margin-bottom:12px;">
            <small class="hint">Magistrada/o</small>
            <div><b>${not empty detalleToca.nombreMagistrado ? detalleToca.nombreMagistrado : '—'}</b></div>
        </div>

        <div>
            <small class="hint">Ubicación</small>
            <div><b>${not empty detalleToca.distrito ? detalleToca.distrito : 'Sin ubicación asignada'}</b></div>
        </div>
    </aside>
</div>

<div class="card" style="margin-top: 20px;">
    <h3 style="margin-top:0;">Constancia de cierre</h3>
    <ul style="margin:0; padding-left:18px; line-height:1.7;">
        <li>El toca ha concluido y su resolución se encuentra resguardada.</li>
        <li>No es posible agregar, editar o reprogramar actuaciones sobre este expediente.</li>
        <li>Utilice el botón <b>Generar PDF</b> para descargar el documento consolidado.</li>
    </ul>
</div>

<%-- Contenedores ocultos para generar PDF de forma segura --%>
<textarea id="datosPdfResolucionUnida" style="display:none;"><c:out value="${documentoResolucion.documentoUnido}" /></textarea>
<div id="datosPdfListaPonenciasToca" style="display:none;">
    <c:forEach var="p" items="${listaPonencias}" varStatus="st">
        <textarea class="item-ponencia-toca-pdf">${st.count}. <c:out value="${p.nombrePonencia}" />
<c:out value="${p.texto}" /></textarea>
    </c:forEach>
</div>

<script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js"></script>
<script>
    function generarPdfResolucionToca() {
        if (!window.jspdf || !window.jspdf.jsPDF) return;
        const { jsPDF } = window.jspdf;
        const doc = new jsPDF({ unit: "mm", format: "letter" });

        const folioToca = "<c:out value='${detalleToca.folioToca}' default='Toca'/>";
        const expediente = "<c:out value='${detalleToca.numeroExpediente}' default='Sin expediente'/>";
        const materia = "<c:out value='${detalleToca.materia}' default='Sin especificar'/>";
        const nombreDoc = "<c:out value='${documentoResolucion.nombreDoc}' default=''/>";

        const margenIzq = 18;
        const anchoUtil = 180;
        let y = 20;

        doc.setFont("helvetica", "bold");
        doc.setFontSize(14);
        doc.text("SISTEMA DE GESTIÓN JUDICIAL", margenIzq, y);
        y += 7;

        doc.setFontSize(12);
        doc.text("Resolución del Toca", margenIzq, y);
        y += 8;

        doc.setFont("helvetica", "normal");
        doc.setFontSize(10);
        doc.text("Folio del Toca: " + folioToca + "   |   Expediente: " + expediente, margenIzq, y);
        y += 5;
        doc.text("Asunto: " + materia + "   |   Estado: Resuelto", margenIzq, y);
        y += 6;

        doc.setDrawColor(180);
        doc.line(margenIzq, y, margenIzq + anchoUtil, y);
        y += 10;

        const elUnido = document.getElementById("datosPdfResolucionUnida");
        let cuerpo = elUnido ? elUnido.value.trim() : "";

        if (!cuerpo) {
            const items = Array.from(document.querySelectorAll(".item-ponencia-toca-pdf"))
                .map(el => el.value.trim())
                .filter(Boolean);
            cuerpo = items.join("\n\n--------------------------------------------------\n\n");
        }

        if (!cuerpo) {
            cuerpo = "Sin contenido de resolución registrado.";
        }

        doc.setFont("helvetica", "normal");
        doc.setFontSize(10);
        const lineas = doc.splitTextToSize(cuerpo, anchoUtil);

        lineas.forEach(linea => {
            if (y > 260) {
                doc.addPage();
                y = 20;
            }
            doc.text(linea, margenIzq, y);
            y += 5;
        });

        const archivoSalida = (nombreDoc || ("Resolucion_" + folioToca)).replace(/[^a-zA-Z0-9_-]/g, "_") + ".pdf";
        doc.save(archivoSalida);
    }
</script>

<%@ include file="/includes/fin.jspf" %>
