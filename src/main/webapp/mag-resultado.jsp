<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:if test="${not empty detalleToca}">

  <%-- 09 Detalle del toca --%>
  <div class="overlay" id="m-detalle">
    <div class="modal">
      <div class="modal-head">
        <div>
          <div class="eyebrow">Expediente jurisdiccional</div>
          <h2>${not empty detalleToca.folioToca ? detalleToca.folioToca : 'Toca'}</h2>
        </div>
        <button type="button" class="x" onclick="cerrar('m-detalle')">&#10005;</button>
      </div>

      <p>
        <c:choose>
          <c:when test="${detalleToca.estado == 'resuelto'}">
            <span class="badge off">Concluido</span>
          </c:when>
          <c:when test="${detalleToca.estado == 'programada'}">
            <span class="badge">Programada</span>
          </c:when>
          <c:when test="${detalleToca.estado == 'enProceso'}">
            <span class="badge">En proceso</span>
          </c:when>
          <c:otherwise>
            <span class="badge warn">Por programar</span>
          </c:otherwise>
        </c:choose>
        <c:if test="${not empty detalleToca.fechaRecibido}">
          <span class="hint">&nbsp;Recibido el ${detalleToca.fechaRecibido}</span>
        </c:if>
      </p>

      <dl class="dl" style="border-top:1px solid var(--line);padding-top:16px">
        <div>
          <dt>Tipo de asunto</dt>
          <dd>${not empty detalleToca.materia ? detalleToca.materia : 'Sin especificar'}</dd>
        </div>
        <div>
          <dt>Órgano de origen</dt>
          <dd>${not empty detalleToca.organoDeOrigen ? detalleToca.organoDeOrigen : 'Sin especificar'}</dd>
        </div>
        <div>
          <dt>Expediente de origen</dt>
          <dd>${not empty detalleToca.numeroExpediente ? detalleToca.numeroExpediente : '—'}</dd>
        </div>
        <div>
          <dt>Fecha de radicación</dt>
          <dd>${not empty detalleToca.fechaApertura ? detalleToca.fechaApertura : '—'}</dd>
        </div>
        <div>
          <dt>Sala asignada</dt>
          <dd>
              ${not empty detalleToca.nombreSala ? detalleToca.nombreSala : 'Sin sala'}
            <c:if test="${not empty detalleToca.distrito}"> · ${detalleToca.distrito}</c:if>
          </dd>
        </div>
        <div>
          <dt>Magistrada/o responsable</dt>
          <dd>${not empty detalleToca.nombreMagistrado ? detalleToca.nombreMagistrado : '—'}</dd>
        </div>
        <div>
          <dt>Partes del proceso</dt>
          <dd>Datos personales reservados</dd>
        </div>
        <div>
          <dt>Fecha de audiencia</dt>
          <dd>
            <c:choose>
              <c:when test="${not empty detalleToca.fechaAudiencia}">
                ${detalleToca.fechaAudiencia}
                <c:if test="${not empty detalleToca.horario}"> · ${detalleToca.horario} h</c:if>
              </c:when>
              <c:otherwise>Sin programar</c:otherwise>
            </c:choose>
          </dd>
        </div>
      </dl>

      <h3 style="font-size:15px;border-top:1px solid var(--line);padding-top:16px">Síntesis del asunto</h3>
      <p class="sub" style="margin:6px 0 14px">
          ${not empty detalleToca.sintesis ? detalleToca.sintesis : 'Expediente recibido para su revisión y programación de audiencia.'}
      </p>

      <div class="modal-foot">
        <div>
          <button type="button" class="btn light" onclick="cerrar('m-detalle')">Cerrar</button>
          <span class="hint">&nbsp;Horario del centro de México</span>
        </div>
        <div class="actions">
          <c:if test="${detalleToca.estado == 'resuelto'}">
            <a class="btn" href="${pageContext.request.contextPath}/magistrados?action=tocas&idToca=${detalleToca.idToca}">
              Ver resolución
            </a>
          </c:if>
          <c:if test="${detalleToca.estado != 'resuelto'}">
            <button type="button" class="btn" onclick="cambiar('m-detalle','m-programar')">Programar audiencia</button>
          </c:if>
        </div>
      </div>
    </div>
  </div>

  <%-- 10 Programar audiencia (solo si no está resuelto) --%>
  <c:if test="${detalleToca.estado != 'resuelto'}">
    <div class="overlay" id="m-programar">
      <form class="modal" action="${pageContext.request.contextPath}/magistrados" method="post">
        <input type="hidden" name="action" value="programarAudiencia">
        <input type="hidden" name="idToca" value="${detalleToca.idToca}">

        <div class="modal-head">
          <div>
            <div class="eyebrow">Programación de audiencia</div>
            <h2>Programar fecha de audiencia</h2>
          </div>
          <button type="button" class="x" onclick="cerrar('m-programar')">&#10005;</button>
        </div>

        <div class="resumen">
          <b>Toca ${not empty detalleToca.folioToca ? detalleToca.folioToca : '—'} · ${not empty detalleToca.materia ? detalleToca.materia : 'Asunto'}</b>
          <small>
              ${not empty detalleToca.nombreSala ? detalleToca.nombreSala : 'Sala asignada'} · Magistratura ${not empty detalleToca.nombreMagistrado ? detalleToca.nombreMagistrado : '—'}
          </small>
        </div>

        <div class="grid g3">
          <div>
            <label for="fechaAudiencia">Fecha de audiencia *</label>
            <input type="date"
                   id="fechaAudiencia"
                   name="fechaAudiencia"
                   min="${fechaHoy}"
                   value="${not empty detalleToca.fechaAudiencia ? detalleToca.fechaAudiencia : fechaHoy}"
                   required>
          </div>
          <div>
            <label for="horario">Hora de inicio *</label>
            <input type="time"
                   id="horario"
                   name="horario"
                   min="08:00"
                   max="16:00"
                   value="${not empty detalleToca.horario ? detalleToca.horario : '10:00'}"
                   required>
          </div>
          <div>
            <label>Duración *</label>
            <input type="text" value="60 minutos" readonly style="background:#f6f4ef;">
          </div>
        </div>

        <div class="ok-box">&#10003; Horario disponible · Sin conflicto en la sala.</div>

        <div class="grid g2">
          <div>
            <label for="modalidad">Modalidad *</label>
            <select id="modalidad" name="modalidad" required>
              <option value="presencial" ${detalleToca.modalidad == 'presencial' ? 'selected' : ''}>Presencial</option>
              <option value="virtual" ${detalleToca.modalidad == 'virtual' ? 'selected' : ''}>Virtual</option>
            </select>
          </div>
          <div>
            <label>Sala asignada · Solo lectura</label>
            <div class="ro">${not empty detalleToca.nombreSala ? detalleToca.nombreSala : 'Sala asignada'}</div>
          </div>
        </div>

        <div>
          <label>Ubicación · Distrito</label>
          <div class="ro">${not empty detalleToca.distrito ? detalleToca.distrito : 'Sede Judicial'}</div>
        </div>

        <p class="hint" style="margin-top:12px">
          La fecha quedará asociada al toca y podrá consultarse en la agenda de la sala. Todos los horarios corresponden al centro de México.
        </p>

        <div class="modal-foot">
          <span class="hint">* Campos obligatorios</span>
          <div class="actions">
            <button type="button" class="btn light" onclick="cerrar('m-programar')">Cancelar</button>
            <button type="submit" class="btn">Confirmar audiencia</button>
          </div>
        </div>
      </form>
    </div>
  </c:if>

  <%-- 11 Vista previa de documento --%>
  <div class="overlay" id="m-previa">
    <div class="modal">
      <div class="modal-head">
        <div>
          <h2 style="font-size:18px;margin-bottom:4px">Escrito de apelación.pdf</h2>
          <p class="hint">Vista previa · Documento de ejemplo · Sin validez oficial</p>
        </div>
        <button type="button" class="x" onclick="cerrar('m-previa')">&#10005;</button>
      </div>
      <div class="paper">
        <b style="color:var(--primary);font-size:16px">PODER JUDICIAL</b>
        <p class="eyebrow" style="margin:14px 0">
            ${not empty detalleToca.nombreSala ? detalleToca.nombreSala : 'Sala asignada'}
          <c:if test="${not empty detalleToca.distrito}"> · ${detalleToca.distrito}</c:if>
        </p>
        <p class="hint">
          Toca ${not empty detalleToca.folioToca ? detalleToca.folioToca : '—'}<br>
          Expediente de origen: ${not empty detalleToca.numeroExpediente ? detalleToca.numeroExpediente : '—'}<br>
          Fecha: ${not empty detalleToca.fechaRecibido ? detalleToca.fechaRecibido : '—'}
        </p>
        <h3 style="font-size:20px;margin:18px 0 10px">Extracto de consulta</h3>
        <p class="sub">Se interpone recurso de apelación en contra de la resolución dictada en el expediente de origen ${not empty detalleToca.numeroExpediente ? detalleToca.numeroExpediente : '—'}. Se solicita la revisión del asunto por la sala competente conforme al trámite procesal aplicable.</p>
        <p class="hint" style="margin-top:14px">Los datos personales de las partes se omiten en esta representación. Este documento es contenido ilustrativo del prototipo.</p>
      </div>
      <div class="modal-foot">
        <span class="hint">Representación de muestra · Página 1 de 1</span>
        <button type="button" class="btn light" onclick="cambiar('m-previa','m-detalle')">Volver al expediente</button>
      </div>
    </div>
  </div>

</c:if>