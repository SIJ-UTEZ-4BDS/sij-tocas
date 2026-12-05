<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:set var="rol" value="magistrado" scope="request" />
<c:set var="activo" value="agenda" scope="request" />
<c:set var="titulo" value="Subir resultado de audiencia" scope="request" />
<c:set var="crumb" value="Subir resultado de audiencia" scope="request" />

<%@ include file="/includes/inicio.jspf" %>

<div class="page-head">
    <div>
        <div class="eyebrow">Sistema de gestión judicial / Agenda</div>
        <h1>Subir resultado de audiencia</h1>
        <p class="sub">Registre la resolución, administre ponencias y actualice el estado del toca.</p>
    </div>
    <div class="actions">
        <a class="btn light" href="${pageContext.request.contextPath}/magistrados?action=agenda">
            ← Volver a la agenda
        </a>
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
        <%-- FORMULARIO PRINCIPAL DE RESOLUCIÓN Y ESTADO DEL TOCA --%>
        <section class="card" style="margin-bottom: 20px;">
            <div class="card-top" style="display:flex; justify-content:space-between; align-items:flex-start; gap:12px;">
                <div>
                    <h2>Resultado de la audiencia</h2>
                    <p class="sub">
                        ${not empty detalleToca.folioToca ? detalleToca.folioToca : 'Toca'}
                        <c:if test="${not empty detalleToca.numeroExpediente}">
                            · Expediente ${detalleToca.numeroExpediente}
                        </c:if>
                    </p>
                </div>
                <button type="button" class="btn light sm" onclick="toggleNuevaPonencia()">+ Nueva ponencia</button>
            </div>

            <%-- FORMULARIO PARA CREAR PONENCIA CON NOMBRE AUTOGENERADO --%>
            <div id="boxNuevaPonencia" style="display:none; background:#faf9f6; border:1px solid #d8d4c8; border-radius:10px; padding:14px; margin-bottom:16px;">
                <h3 style="margin:0 0 8px 0; font-size:0.95rem;">Agregar ponencia</h3>
                <form id="formNuevaPonencia" action="${pageContext.request.contextPath}/magistrados" method="post">
                    <input type="hidden" name="action" value="crearPonencia">
                    <input type="hidden" name="idToca" value="${detalleToca.idToca}">
                    <input type="hidden" name="nombrePonencia" value="">

                    <div style="margin-bottom:10px;">
                        <label for="txtNuevaPonencia">Contenido inicial de la ponencia</label>
                        <textarea id="txtNuevaPonencia"
                                  name="textoPonencia"
                                  rows="3"
                                  placeholder="Escribe el contenido de la ponencia..."
                                  style="width:100%; padding:10px; border-radius:8px; border:1px solid #d8d4c8; background:#fff;"></textarea>
                    </div>
                    <small class="hint" style="display:block; margin-bottom:10px;">
                        La ponencia se guardará directamente con estado <b>Finalizada</b>.
                    </small>
                    <div style="display:flex; justify-content:flex-end; gap:8px;">
                        <button type="button" class="btn light sm" onclick="toggleNuevaPonencia()">Cancelar</button>
                        <button type="button" class="btn sm" onclick="solicitarConfirmacionForm(document.getElementById('formNuevaPonencia'), 'Guardar ponencia', '¿Estás seguro de guardar esta ponencia? Quedará registrada como Finalizada.')">
                            Guardar ponencia
                        </button>
                    </div>
                </form>
            </div>

            <form action="${pageContext.request.contextPath}/magistrados" method="post">
                <input type="hidden" name="action" value="guardarResultadoAudiencia">
                <input type="hidden" name="idToca" value="${detalleToca.idToca}">


                <div style="margin-bottom: 14px;">
                    <label for="selEstado">Actualizar estado del toca</label>
                    <select id="selEstado" name="estado">
                        <option value="resuelto" ${detalleToca.estado == 'resuelto' ? 'selected' : ''}>Concluido</option>
                        <option value="enProceso" ${detalleToca.estado == 'enProceso' ? 'selected' : ''}>En proceso</option>
                        <option value="programada" ${detalleToca.estado == 'programada' ? 'selected' : ''}>Programada</option>
                    </select>
                    <small class="hint" style="display:block; margin-top:6px;">
                        Al guardar, el expediente se moverá a Casos concluidos cuando el estado sea Concluido.
                    </small>
                </div>

                <div class="banner" style="background:#f6f4ef; border-left: 4px solid #8a6d3b; margin-bottom: 16px;">
                    <div>
                        ⚠ Verifique que la resolución corresponda a
                        <b>${not empty detalleToca.folioToca ? detalleToca.folioToca : 'este toca'}</b>.
                    </div>
                </div>

                <div class="form-foot" style="display:flex; justify-content:space-between; align-items:center;">
                    <span class="hint">Puedes guardar el avance o actualizar el estado del toca.</span>
                    <div class="actions">
                        <a class="btn light" href="${pageContext.request.contextPath}/magistrados?action=agenda">Cancelar</a>
                        <button type="submit" class="btn">Guardar resultado</button>
                    </div>
                </div>
            </form>
        </section>
            <%-- LISTA Y EDICIÓN DE PONENCIAS REGISTRADAS (SOLO APARECE SI EXISTEN PONENCIAS) --%>
            <c:if test="${not empty listaPonencias}">
                <section class="card" id="seccionPonencias">
                    <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:12px;">
                        <h2 style="margin:0;">Ponencias del toca</h2>
                        <span class="hint">${listaPonencias.size()} registradas</span>
                    </div>

                    <div style="display:flex; flex-direction:column; gap:12px;">
                        <c:forEach var="p" items="${listaPonencias}" varStatus="st">
                            <c:set var="esFinalizada" value="${p.estado == 'finalizada'}" />
                            <form id="formEditarPonencia_${st.index}"
                                  action="${pageContext.request.contextPath}/magistrados"
                                  method="post"
                                  style="background:#faf9f6; border:1px solid #e2dfd5; border-radius:10px; padding:14px;">
                                <input type="hidden" name="action" value="editarPonencia">
                                <input type="hidden" name="idToca" value="${detalleToca.idToca}">
                                <input type="hidden" name="idPonencia" value="${p.id}">
                                <input type="hidden" name="estadoPonencia" value="finalizada">

                                <div style="display:flex; justify-content:space-between; align-items:flex-end; gap:12px; margin-bottom:10px; flex-wrap:wrap;">
                                    <div style="flex:1; min-width:200px;">
                                        <label style="display:block; margin-bottom:4px;">Ponencia</label>
                                        <input type="text"
                                               name="nombrePonencia"
                                               value="${p.nombrePonencia}"
                                            ${esFinalizada ? 'readonly tabindex="-1"' : ''}
                                               style="width:100%; font-weight:700; padding:8px 10px; border-radius:8px; border:1px solid #d8d4c8; background:${esFinalizada ? '#f1efe9' : '#fff'}; ${esFinalizada ? 'pointer-events:none; user-select:none;' : ''}">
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
                                    <textarea name="textoPonencia"
                                              rows="3"
                                        ${esFinalizada ? 'readonly tabindex="-1"' : ''}
                                              style="width:100%; padding:10px; border-radius:8px; border:1px solid #d8d4c8; background:${esFinalizada ? '#f1efe9' : '#fff'}; ${esFinalizada ? 'pointer-events:none; user-select:none;' : ''}">${p.texto}</textarea>
                                </div>

                                <div style="display:flex; justify-content:space-between; align-items:center; gap:12px; flex-wrap:wrap;">
                                    <div style="display:flex; gap:14px; flex-wrap:wrap;">
                                        <small class="hint">
                                            <b>Creación:</b> ${not empty p.fechaCreacion ? p.fechaCreacion : '—'}
                                        </small>
                                        <small class="hint">
                                            <b>Última edición:</b> ${not empty p.fechaMod ? p.fechaMod : '—'}
                                        </small>
                                    </div>
                                    <c:if test="${not esFinalizada}">
                                        <button type="button"
                                                class="btn light sm"
                                                onclick="solicitarConfirmacionForm(document.getElementById('formEditarPonencia_${st.index}'), 'Guardar ponencia', '¿Estás seguro de guardar esta ponencia? Se marcará como Finalizada y no podrá modificarse después.')">
                                            Guardar ponencia
                                        </button>
                                    </c:if>
                                </div>
                            </form>
                        </c:forEach>
                    </div>
                </section>
            </c:if>
    </div>

    <%-- AUDIENCIA DE REFERENCIA + UN SOLO BOTÓN REPROGRAMAR --%>
    <aside class="card">
        <div style="display:flex; justify-content:space-between; align-items:center; gap:8px; margin-bottom:14px; flex-wrap:wrap;">
            <h2 style="margin:0;">Audiencia de referencia</h2>
            <div style="display:flex; align-items:center; gap:8px;">
                <c:choose>
                    <c:when test="${detalleToca.estado == 'resuelto'}">
                        <span class="badge off">Concluido</span>
                    </c:when>
                    <c:when test="${detalleToca.estado == 'enProceso'}">
                        <span class="badge">En proceso</span>
                    </c:when>
                    <c:otherwise>
                        <span class="badge">Programado</span>
                    </c:otherwise>
                </c:choose>
                <button type="button" class="btn light sm" onclick="abrirReprogramar()">Reprogramar</button>
            </div>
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
    <h3 style="margin-top:0;">Antes de guardar</h3>
    <ul style="margin:0; padding-left:18px; line-height:1.7;">
        <li>Adjunte la resolución completa y legible.</li>
        <li>No incluya información ajena al expediente.</li>
        <li>Confirme el estado final del toca.</li>
    </ul>
</div>

<%-- VENTANA MODAL FLOTANTE: REPROGRAMAR FECHA DE AUDIENCIA --%>
<div class="modal" id="m-reprogramar" style="display:none;">
    <div class="box" style="background:#ffffff; color:#1f2421; border:1px solid #eceae4; border-radius:16px; padding:24px; box-shadow:0 20px 50px rgba(0,0,0,0.22); max-width: 620px; max-height: 90vh; overflow-y: auto;">
        <div style="display:flex; justify-content:space-between; align-items:flex-start;">
            <div>
                <div class="eyebrow">PROGRAMACIÓN DE AUDIENCIA</div>
                <h2 style="margin:4px 0 0 0;">Programar fecha de audiencia</h2>
            </div>
            <button type="button" class="btn light sm" onclick="cerrarReprogramar()">✕</button>
        </div>

        <div style="background:#f6f4ef; padding:12px 16px; border-radius:10px; margin:14px 0;">
            <b>Toca ${detalleToca.folioToca} · ${not empty detalleToca.materia ? detalleToca.materia : 'Asunto'}</b>
            <small class="hint" style="display:block;">
                ${not empty detalleToca.nombreSala ? detalleToca.nombreSala : 'Sala asignada'} · Magistratura ${detalleToca.nombreMagistrado}
            </small>
        </div>

        <form action="${pageContext.request.contextPath}/magistrados" method="post">
            <input type="hidden" name="action" value="programarAudiencia">
            <input type="hidden" name="origen" value="resultadoAudiencia">
            <input type="hidden" name="idToca" value="${detalleToca.idToca}">

            <div class="grid g3" style="gap:12px;">
                <div>
                    <label for="reprogFecha">Fecha de audiencia</label>
                    <input type="date"
                           id="reprogFecha"
                           name="fechaAudiencia"
                           min="${fechaHoy}"
                           value="${not empty detalleToca.fechaAudiencia ? detalleToca.fechaAudiencia : fechaHoy}">
                </div>
                <div>
                    <label for="reprogHora">Hora de inicio</label>
                    <input type="time"
                           id="reprogHora"
                           name="horario"
                           min="08:00"
                           max="16:00"
                           value="${not empty detalleToca.horario ? detalleToca.horario : '10:00'}"
                           onchange="actualizarFinReprog()">
                </div>
                <div>
                    <label>Duración</label>
                    <input type="text" value="60 minutos" readonly style="background:#f6f4ef;">
                </div>
            </div>

            <div id="avisoReprog" style="background:#e9f3ea; color:#2b542c; padding:10px 14px; border-radius:8px; margin:12px 0; font-size:0.88rem;">
                ✓ Horario disponible · Finaliza a las <span id="horaFinReprog">11:00</span> h sin conflicto en la sala.
            </div>

            <div class="grid g2" style="gap:12px;">
                <div>
                    <label for="reprogModalidad">Modalidad</label>
                    <select id="reprogModalidad" name="modalidad">
                        <option value="presencial" ${detalleToca.modalidad == 'presencial' ? 'selected' : ''}>Presencial</option>
                        <option value="virtual" ${detalleToca.modalidad == 'virtual' ? 'selected' : ''}>Virtual</option>
                    </select>
                </div>
                <div>
                    <label>Sala asignada · Solo lectura</label>
                    <input type="text"
                           value="${not empty detalleToca.nombreSala ? detalleToca.nombreSala : 'Sala asignada'}"
                           readonly
                           style="background:#f6f4ef;">
                </div>
            </div>

            <div style="margin-top:12px;">
                <label>Ubicación · Distrito</label>
                <input type="text"
                       value="${not empty detalleToca.distrito ? detalleToca.distrito : 'Sede Judicial'}"
                       readonly
                       style="background:#f6f4ef;">
            </div>

            <p class="hint" style="margin-top:10px;">
                La fecha quedará asociada al toca y podrá consultarse en la agenda de la sala. Todos los horarios corresponden al centro de México.
            </p>

            <hr style="border:none; border-top:1px solid #eceae4; margin:14px 0;">

            <div style="display:flex; justify-content:space-between; align-items:center;">
                <span class="hint">Centro de México · UTC-6</span>
                <div class="actions">
                    <button type="button" class="btn light" onclick="cerrarReprogramar()">Cancelar</button>
                    <button type="submit" class="btn">Confirmar audiencia</button>
                </div>
            </div>
        </form>
    </div>
</div>
<div id="modalConfirmarAccion"
     style="display:none; position:fixed; inset:0; width:100vw; height:100vh; z-index:10000; background:rgba(20, 24, 22, 0.48); align-items:center; justify-content:center; padding:16px;">
    <div style="background:#ffffff; color:#1f2421; border:1px solid #e2dfd5; border-radius:16px; padding:22px 24px; max-width:440px; width:100%; box-shadow:0 22px 55px rgba(0,0,0,0.24);">
        <div class="eyebrow" style="margin-bottom:4px;">CONFIRMACIÓN</div>
        <h3 id="tituloConfirmModal" style="margin:0 0 8px 0; font-size:1.1rem;">¿Estás seguro de guardar?</h3>
        <div style="background:#faf9f6; border-left:4px solid #8a6d3b; padding:10px 12px; border-radius:8px; margin-bottom:18px; font-size:0.92rem; line-height:1.45;">
            <span id="mensajeConfirmModal">Verifica la información antes de continuar.</span>
        </div>
        <div style="display:flex; justify-content:flex-end; gap:8px;">
            <button type="button" class="btn light sm" onclick="cerrarConfirmModal()">Cancelar</button>
            <button type="button" id="btnConfirmarModal" class="btn sm">Sí, guardar</button>
        </div>
    </div>
</div>

<script>
    function toggleNuevaPonencia() {
        const box = document.getElementById('boxNuevaPonencia');
        if (!box) return;
        const estaOculto = (box.style.display === 'none' || box.style.display === '');
        box.style.display = estaOculto ? 'block' : 'none';
        if (estaOculto) {
            const txt = document.getElementById('txtNuevaPonencia');
            if (txt) txt.focus();
        }
    }
    function actualizarFinReprog() {
        const inputHora = document.getElementById('reprogHora');
        const spanFin = document.getElementById('horaFinReprog');
        if (!inputHora || !spanFin || !inputHora.value) return;


        const [h, m] = inputHora.value.split(':').map(Number);
        const finH = String((h + 1) % 24).padStart(2, '0');
        const finM = String(m).padStart(2, '0');
        spanFin.textContent = finH + ':' + finM;
    }


    function abrirReprogramar() {
        const modal = document.getElementById('m-reprogramar');
        if (!modal) return;
        modal.style.position = 'fixed';
        modal.style.inset = '0';
        modal.style.top = '0';
        modal.style.left = '0';
        modal.style.width = '100vw';
        modal.style.height = '100vh';
        modal.style.zIndex = '9999';
        modal.style.background = 'rgba(0, 0, 0, 0.45)';
        modal.style.display = 'flex';
        modal.style.alignItems = 'center';
        modal.style.justifyContent = 'center';
        modal.style.overflowY = 'auto';
        modal.classList.add('open');
        actualizarFinReprog();
    }
    let formPendienteConfirmacion = null;


    function solicitarConfirmacionForm(form, titulo, mensaje) {
        if (!form) return;
        formPendienteConfirmacion = form;


        const modal = document.getElementById('modalConfirmarAccion');
        const elTitulo = document.getElementById('tituloConfirmModal');
        const elMensaje = document.getElementById('mensajeConfirmModal');


        if (elTitulo && titulo) {
            elTitulo.textContent = titulo;
        }
        if (elMensaje && mensaje) {
            elMensaje.textContent = mensaje;
        }
        if (modal) {
            modal.style.display = 'flex';
        }
    }


    function cerrarConfirmModal() {
        const modal = document.getElementById('modalConfirmarAccion');
        if (modal) {
            modal.style.display = 'none';
        }
        formPendienteConfirmacion = null;
    }


    document.addEventListener('DOMContentLoaded', function () {
        const btnConfirmar = document.getElementById('btnConfirmarModal');
        if (btnConfirmar) {
            btnConfirmar.addEventListener('click', function () {
                if (formPendienteConfirmacion) {
                    const formAEnviar = formPendienteConfirmacion;
                    cerrarConfirmModal();
                    formAEnviar.submit();
                }
            });
        }
    });


    function cerrarReprogramar() {
        const modal = document.getElementById('m-reprogramar');
        if (!modal) return;
        modal.classList.remove('open');
        modal.style.display = 'none';
    }
    function confirmarEdicionPonencia(form) {
        const sel = form.querySelector('select[name="estadoPonencia"]');
        const vaAFinalizar = sel && sel.value === 'finalizada';
        const mensaje = vaAFinalizar
            ? '¿Estás seguro de guardar? Al marcar esta ponencia como Finalizada ya no podrá editarse.'
            : '¿Estás seguro de guardar los cambios de esta ponencia?';
        return confirm(mensaje);
    }
    actualizarFinReprog();
</script>


<%@ include file="/includes/fin.jspf" %>