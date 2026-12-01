<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:if test="${not empty detalleToca}">

  <%-- =====================================================================
       MODAL 1: EXPEDIENTE JURISDICCIONAL (m-detalle)
       ===================================================================== --%>
  <div class="modal" id="m-detalle">
    <div class="box" style="max-width: 720px; max-height: 90vh; overflow-y: auto;">

        <%-- ENCABEZADO Y ACCIONES --%>
      <div class="modal-head" style="display:flex; justify-content:space-between; align-items:flex-start; gap:12px;">
        <div>
          <div class="eyebrow">EXPEDIENTE JURISDICCIONAL</div>
          <h2 style="margin:4px 0 8px 0;">Toca ${detalleToca.folioToca}</h2>
          <div style="display:flex; align-items:center; gap:10px; flex-wrap:wrap;">
            <c:choose>
              <c:when test="${detalleToca.estado == 'porProgramar'}">
                <span class="badge warn">Por programar</span>
              </c:when>
              <c:when test="${detalleToca.estado == 'programada'}">
                <span class="badge">Programada</span>
              </c:when>
              <c:when test="${detalleToca.estado == 'enProceso'}">
                <span class="badge" style="background:#e8f0fe; color:#1a56db; border-color:#c3dafe;">En proceso</span>
              </c:when>
              <c:when test="${detalleToca.estado == 'resuelto'}">
                <span class="badge off">Resuelto</span>
              </c:when>
            </c:choose>
            <small class="hint">Recibido el ${detalleToca.fechaRecibido}</small>
          </div>
        </div>

        <div style="display:flex; align-items:center; gap:8px; flex-wrap:wrap;">
          <c:if test="${detalleToca.estado == 'programada' or detalleToca.estado == 'enProceso'}">
            <a class="btn sm"
               href="${pageContext.request.contextPath}/magistrados?action=resultadoAudiencia&idToca=${detalleToca.idToca}">
              Subir resultado
            </a>
          </c:if>

          <c:if test="${detalleToca.estado == 'programada'}">
            <form action="${pageContext.request.contextPath}/magistrados" method="post" style="margin:0;">
              <input type="hidden" name="action" value="cambiarEstadoToca">
              <input type="hidden" name="idToca" value="${detalleToca.idToca}">
              <input type="hidden" name="estado" value="enProceso">
              <button type="submit" class="btn light sm">Iniciar proceso</button>
            </form>
          </c:if>

          <c:if test="${detalleToca.estado == 'programada' or detalleToca.estado == 'enProceso'}">
            <form action="${pageContext.request.contextPath}/magistrados" method="post" style="margin:0;"
                  onsubmit="return confirm('¿Confirmas finalizar y marcar como resuelto este toca?');">
              <input type="hidden" name="action" value="cambiarEstadoToca">
              <input type="hidden" name="idToca" value="${detalleToca.idToca}">
              <input type="hidden" name="estado" value="resuelto">
              <button type="submit" class="btn light sm">Finalizar toca</button>
            </form>
          </c:if>

          <button type="button" class="btn light sm" onclick="cerrar('m-detalle')">✕</button>
        </div>
      </div>

      <hr style="border:none; border-top:1px solid #eceae4; margin:16px 0;">

        <%-- CARD 1: DATOS GENERALES DEL TOCA --%>
      <div style="background:#faf9f6; border:1px solid #eceae4; border-radius:12px; padding:16px; margin-bottom:16px;">
        <div class="grid g2" style="gap:14px 24px;">
          <div>
            <small class="hint">Tipo de asunto</small>
            <div><b>${not empty detalleToca.materia ? detalleToca.materia : 'Sin especificar'}</b></div>
          </div>
          <div>
            <small class="hint">Órgano de origen</small>
            <div><b>${not empty detalleToca.organoDeOrigen ? detalleToca.organoDeOrigen : 'Sin especificar'}</b></div>
          </div>

          <div>
            <small class="hint">Expediente de origen</small>
            <div><b>${not empty detalleToca.numeroExpediente ? detalleToca.numeroExpediente : '—'}</b></div>
          </div>
          <div>
            <small class="hint">Fecha de radicación</small>
            <div><b>${not empty detalleToca.fechaApertura ? detalleToca.fechaApertura : '—'}</b></div>
          </div>

          <div>
            <small class="hint">Sala asignada</small>
            <div>
              <b>
                  ${not empty detalleToca.nombreSala ? detalleToca.nombreSala : 'Sin sala'}
                <c:if test="${not empty detalleToca.distrito}"> · ${detalleToca.distrito}</c:if>
              </b>
            </div>
          </div>
          <div>
            <small class="hint">Magistrado responsable</small>
            <div><b>${not empty detalleToca.nombreMagistrado ? detalleToca.nombreMagistrado : '—'}</b></div>
          </div>

          <div>
            <small class="hint">Partes del proceso</small>
            <div><b>Datos personales reservados</b></div>
          </div>
          <div>
            <small class="hint">Fecha de audiencia</small>
            <div>
              <b>
                <c:choose>
                  <c:when test="${not empty detalleToca.fechaAudiencia}">
                    ${detalleToca.fechaAudiencia} · ${detalleToca.horario} h (${detalleToca.modalidad})
                  </c:when>
                  <c:otherwise>Sin programar</c:otherwise>
                </c:choose>
              </b>
            </div>
          </div>
        </div>

        <div style="margin-top:14px; padding-top:12px; border-top:1px solid #eceae4;">
          <small class="hint">Síntesis del asunto</small>
          <p class="sub" style="margin:4px 0 0 0; line-height:1.5;">
              ${not empty detalleToca.sintesis ? detalleToca.sintesis : 'Expediente recibido para su revisión y programación de audiencia.'}
          </p>
        </div>
      </div>

        <%-- ESCRITOS ADJUNTOS --%>
      <div style="margin-bottom:16px;">
        <h3 style="font-size:0.95rem; margin-bottom:8px;">Escritos adjuntos</h3>

        <div style="display:flex; justify-content:space-between; align-items:center; background:#f6f4ef; padding:10px 14px; border-radius:10px; margin-bottom:8px;">
          <div>
            <b>Escrito de apelación</b>
            <small class="hint" style="display:block;">Recibido el ${detalleToca.fechaRecibido}</small>
          </div>
          <button type="button" class="btn light sm"
                  onclick="verDocumento('Escrito de apelación.pdf', 'Recurso de apelación interpuesto contra la resolución dictada en el expediente de origen ${detalleToca.numeroExpediente}. Se solicita la revisión del asunto por la sala competente conforme al trámite procesal aplicable.')">
            Ver
          </button>
        </div>

        <div style="display:flex; justify-content:space-between; align-items:center; background:#f6f4ef; padding:10px 14px; border-radius:10px;">
          <div>
            <b>Acuerdo de radicación</b>
            <small class="hint" style="display:block;">Emitido el ${not empty detalleToca.fechaApertura ? detalleToca.fechaApertura : detalleToca.fechaRecibido}</small>
          </div>
          <button type="button" class="btn light sm"
                  onclick="verDocumento('Acuerdo de radicación.pdf', 'Acuerdo de radicación del toca ${detalleToca.folioToca} correspondiente al expediente ${detalleToca.numeroExpediente}.')">
            Ver
          </button>
        </div>
      </div>

      <div style="display:flex; justify-content:space-between; align-items:center; gap:10px; flex-wrap:wrap;">
        <button type="button" class="btn light" onclick="cerrar('m-detalle')">Cerrar</button>
        <div class="actions">
          <c:if test="${detalleToca.estado == 'porProgramar'}">
            <button type="button" class="btn" onclick="cerrar('m-detalle'); abrir('m-programar');">
              Programar audiencia
            </button>
          </c:if>
          <c:if test="${detalleToca.estado == 'programada' or detalleToca.estado == 'enProceso'}">
            <a class="btn"
               href="${pageContext.request.contextPath}/magistrados?action=resultadoAudiencia&idToca=${detalleToca.idToca}">
              Subir resultado de audiencia
            </a>
          </c:if>
        </div>
      </div>

    </div>
  </div>

  <%-- =====================================================================
       MODAL 2: PROGRAMAR FECHA DE AUDIENCIA (m-programar)
       ===================================================================== --%>
  <div class="modal" id="m-programar">
    <div class="box" style="max-width: 620px;">
      <div style="display:flex; justify-content:space-between; align-items:flex-start;">
        <div>
          <div class="eyebrow">PROGRAMACIÓN DE AUDIENCIA</div>
          <h2 style="margin:4px 0 0 0;">Programar fecha de audiencia</h2>
        </div>
        <button type="button" class="btn light sm" onclick="cerrar('m-programar')">✕</button>
      </div>

      <div style="background:#f6f4ef; padding:12px 16px; border-radius:10px; margin:14px 0;">
        <b>Toca ${detalleToca.folioToca} · ${not empty detalleToca.materia ? detalleToca.materia : 'Asunto'}</b>
        <small class="hint" style="display:block;">
            ${not empty detalleToca.nombreSala ? detalleToca.nombreSala : 'Sala asignada'} · Magistratura ${detalleToca.nombreMagistrado}
        </small>
      </div>

      <form action="${pageContext.request.contextPath}/magistrados" method="post">
        <input type="hidden" name="action" value="programarAudiencia">
        <input type="hidden" name="idToca" value="${detalleToca.idToca}">

        <div class="grid g3" style="gap:12px;">
          <div>
            <label>Fecha de audiencia *</label>
            <input type="date"
                   id="inputFechaAud"
                   name="fechaAudiencia"
                   min="${fechaHoy}"
                   value="${not empty detalleToca.fechaAudiencia ? detalleToca.fechaAudiencia : fechaHoy}"
                   required>
          </div>
          <div>
            <label>Hora de inicio *</label>
            <input type="time"
                   id="inputHoraAud"
                   name="horario"
                   min="08:00"
                   max="16:00"
                   value="${not empty detalleToca.horario ? detalleToca.horario : '10:00'}"
                   onchange="actualizarFinAudiencia()"
                   required>
          </div>
          <div>
            <label>Duración *</label>
            <input type="text" value="60 minutos" readonly style="background:#f6f4ef;">
          </div>
        </div>

        <div id="avisoHorario" style="background:#e9f3ea; color:#2b542c; padding:10px 14px; border-radius:8px; margin:12px 0; font-size:0.88rem;">
          ✓ Horario disponible · Finaliza a las <span id="horaFinText">11:00</span> h sin conflicto en la sala.
        </div>

        <div class="grid g2" style="gap:12px;">
          <div>
            <label>Modalidad *</label>
            <select name="modalidad" required>
              <option value="presencial" ${detalleToca.modalidad == 'presencial' ? 'selected' : ''}>Presencial</option>
              <option value="virtual" ${detalleToca.modalidad == 'virtual' ? 'selected' : ''}>Virtual</option>
            </select>
          </div>
          <div>
            <label>Sala asignada · Solo lectura</label>
            <input type="text" value="${not empty detalleToca.nombreSala ? detalleToca.nombreSala : 'Sala asignada'}" readonly style="background:#f6f4ef;">
          </div>
        </div>

        <div style="margin-top:12px;">
          <label>Ubicación · Distrito</label>
          <input type="text"
                 value="${not empty detalleToca.distrito ? detalleToca.distrito : 'Sin ubicación asignada'}"
                 readonly
                 style="background:#f6f4ef;">
        </div>

        <p class="hint" style="margin-top:10px;">
          La fecha quedará asociada al toca y podrá consultarse en la agenda de la sala. Todos los horarios corresponden al centro de México.
        </p>

        <hr style="border:none; border-top:1px solid #eceae4; margin:14px 0;">

        <div style="display:flex; justify-content:space-between; align-items:center;">
          <span class="hint">* Campos obligatorios</span>
          <div class="actions">
            <button type="button" class="btn light" onclick="cerrar('m-programar'); abrir('m-detalle');">Cancelar</button>
            <button type="submit" class="btn">Confirmar audiencia</button>
          </div>
        </div>
      </form>
    </div>
  </div>

  <%-- =====================================================================
       MODAL 3: VISTA PREVIA DE DOCUMENTO (m-doc)
       ===================================================================== --%>
  <div class="modal" id="m-doc">
    <div class="box" style="max-width: 620px;">
      <div style="display:flex; justify-content:space-between; align-items:flex-start;">
        <div>
          <h2 id="docTitulo" style="margin:0 0 4px 0;">Documento.pdf</h2>
          <small class="hint">Vista previa · Documento oficial del toca</small>
        </div>
        <button type="button" class="btn light sm" onclick="cerrar('m-doc'); abrir('m-detalle');">✕</button>
      </div>

      <div style="background:#f6f4ef; padding:24px; border-radius:10px; margin:16px 0; line-height:1.6;">
        <div style="font-weight:700; letter-spacing:0.04em; margin-bottom:4px;">PODER JUDICIAL</div>
        <div style="font-size:0.78rem; color:#666; margin-bottom:16px;">
            ${not empty detalleToca.nombreSala ? detalleToca.nombreSala : 'SALA ASIGNADA'}
          <c:if test="${not empty detalleToca.distrito}"> · ${detalleToca.distrito}</c:if>
        </div>

        <div style="font-size:0.88rem; margin-bottom:16px;">
          <div>Toca: <b>${detalleToca.folioToca}</b></div>
          <div>Expediente de origen: <b>${not empty detalleToca.numeroExpediente ? detalleToca.numeroExpediente : '—'}</b></div>
          <div>Fecha: <b>${detalleToca.fechaRecibido}</b></div>
        </div>

        <h3 style="font-size:1rem; margin-bottom:8px;">Extracto de consulta</h3>
        <p id="docExtracto" style="margin:0 0 14px 0; font-size:0.9rem;"></p>

        <small class="hint">
          Los datos personales de las partes se omiten en esta representación. Este documento es contenido ilustrativo del prototipo.
        </small>
      </div>

      <div style="display:flex; justify-content:space-between; align-items:center;">
        <small class="hint">Representación de lectura · Página 1 de 1</small>
        <button type="button" class="btn light" onclick="cerrar('m-doc'); abrir('m-detalle');">Volver al expediente</button>
      </div>
    </div>
  </div>

  <script>
    function verDocumento(titulo, extracto) {
      document.getElementById('docTitulo').textContent = titulo;
      document.getElementById('docExtracto').textContent = extracto;
      cerrar('m-detalle');
      abrir('m-doc');
    }

    function actualizarFinAudiencia() {
      const val = document.getElementById('inputHoraAud').value;
      if (!val) return;
      const [h, m] = val.split(':').map(Number);
      const finH = String(h + 1).padStart(2, '0');
      const finM = String(m).padStart(2, '0');
      document.getElementById('horaFinText').textContent = finH + ':' + finM;
    }
    actualizarFinAudiencia();
  </script>

</c:if>