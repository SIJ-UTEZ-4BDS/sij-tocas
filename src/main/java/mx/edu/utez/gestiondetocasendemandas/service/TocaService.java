package mx.edu.utez.gestiondetocasendemandas.service;

import mx.edu.utez.gestiondetocasendemandas.dao.TocaDao;
import mx.edu.utez.gestiondetocasendemandas.model.dto.DetalleTocaDto;
import mx.edu.utez.gestiondetocasendemandas.model.dto.ListaTocasDto;
import mx.edu.utez.gestiondetocasendemandas.model.dto.ListarTocasPorHorarioDto;
import mx.edu.utez.gestiondetocasendemandas.model.sistemaTocas.TocaBean;

import java.time.DayOfWeek;
import java.time.LocalDate;
import java.time.LocalTime;
import java.util.Arrays;
import java.util.List;public class TocaService {

    private final TocaDao tocaDao = new TocaDao();

    private static final List<String> ESTADOS_VALIDOS = Arrays.asList(
            "porProgramar", "programada", "enProceso", "resuelto"
    );

    public List<ListaTocasDto> obtenerTocasDashboard(Long idMagistrado, String texto, String estado, int mes, int anio) {
        if (idMagistrado == null || idMagistrado <= 0) {
            return List.of();
        }

        tocaDao.liberarAudienciasVencidas(idMagistrado);

        boolean sinTexto = (texto == null || texto.trim().isEmpty());
        boolean sinEstado = (estado == null || estado.trim().isEmpty() || "todos".equalsIgnoreCase(estado.trim()));
        boolean sinFecha = (mes <= 0 && anio <= 0);

        if (sinTexto && sinEstado && sinFecha) {
            return tocaDao.listarTocas(idMagistrado);
        }

        return tocaDao.buscarYFiltrar(idMagistrado, texto, estado, mes, anio);
    }

    public int contarPendientesPorMagistrado(Long idMagistrado, String estado) {
        if (idMagistrado == null || idMagistrado <= 0 || estado == null || estado.isBlank()) {
            return 0;
        }
        return tocaDao.contarPorEstadoYMagistrado(idMagistrado, estado);
    }

    public List<ListarTocasPorHorarioDto> obtenerProximasAudiencias(Long idMagistrado) {
        if (idMagistrado == null || idMagistrado <= 0) {
            return List.of();
        }
        return tocaDao.listarAudienciasHoyManana(idMagistrado);
    }

    public int contarProximasAudiencias(Long idMagistrado) {
        if (idMagistrado == null || idMagistrado <= 0) return 0;
        return tocaDao.contarProximasFechas(idMagistrado);
    }

    public int contarRecibidasMes(Long idMagistrado) {
        if (idMagistrado == null || idMagistrado <= 0) return 0;
        return tocaDao.contarRecibidasPorMes(idMagistrado);
    }

    public int contarResueltosMes(Long idMagistrado) {
        if (idMagistrado == null || idMagistrado <= 0) return 0;
        return tocaDao.contarResueltosPorMes(idMagistrado);
    }

    public DetalleTocaDto obtenerDetalleToca(Long idToca) {
        if (idToca == null || idToca <= 0) {
            return null;
        }
        return tocaDao.obtenerDetalleToca(idToca);
    }

    public String programarAudiencia(TocaBean toca) {
        if (toca == null || toca.getIdToca() == null || toca.getIdToca() <= 0) {
            return "El toca seleccionado no es válido.";
        }

        if (toca.getFechaAudiencia() == null) {
            return "Debes seleccionar una fecha para la audiencia.";
        }

        if (toca.getHorario() == null) {
            return "Debes seleccionar un horario para la audiencia.";
        }

        if (toca.getFechaAudiencia().isBefore(LocalDate.now())) {
            return "La fecha de audiencia no puede ser anterior al día de hoy.";
        }

        DayOfWeek dia = toca.getFechaAudiencia().getDayOfWeek();
        if (dia == DayOfWeek.SATURDAY || dia == DayOfWeek.SUNDAY) {
            return "No se pueden programar audiencias en fines de semana.";
        }

        LocalTime apertura = LocalTime.of(8, 0);
        LocalTime cierre = LocalTime.of(16, 0);
        if (toca.getHorario().isBefore(apertura) || toca.getHorario().isAfter(cierre)) {
            return "El horario debe estar dentro de la jornada laboral (08:00 a 16:00 h).";
        }

        if (toca.getModalidad() == null || toca.getModalidad().trim().isEmpty()) {
            return "Debes seleccionar la modalidad de la audiencia.";
        }

        String mod = toca.getModalidad().trim().toLowerCase();
        if (!mod.equals("presencial") && !mod.equals("virtual") && !mod.equals("en linea")) {
            return "La modalidad seleccionada no es válida.";
        }

        DetalleTocaDto actual = tocaDao.obtenerDetalleToca(toca.getIdToca());
        if (actual == null) {
            return "El toca seleccionado no existe.";
        }
        if ("resuelto".equals(actual.getEstado())) {
            return "No se puede programar audiencia a un toca que ya está resuelto.";
        }

        if (actual.getFechaRecibido() != null && toca.getFechaAudiencia().isBefore(actual.getFechaRecibido())) {
            return "La fecha de audiencia no puede ser anterior a la fecha de recepción del toca (" + actual.getFechaRecibido() + ").";
        }

        toca.setModalidad(mod);
        boolean guardado = tocaDao.asignarHorario(toca);
        if (!guardado) {
            return "No se pudo guardar la audiencia en la base de datos.";
        }

        return null;
    }

    public String cambiarEstado(Long idToca, String nuevoEstado) {
        if (idToca == null || idToca <= 0) {
            return "El toca seleccionado no es válido.";
        }

        if (nuevoEstado == null || nuevoEstado.trim().isEmpty()) {
            return "Debes indicar un estado.";
        }

        String estadoNormalizado = nuevoEstado.trim();
        if (!ESTADOS_VALIDOS.contains(estadoNormalizado)) {
            return "El estado '" + nuevoEstado + "' no está permitido.";
        }

        DetalleTocaDto actual = tocaDao.obtenerDetalleToca(idToca);
        if (actual == null) {
            return "No se encontró el toca especificado.";
        }

        if ("resuelto".equals(estadoNormalizado) && actual.getFechaAudiencia() == null) {
            return "No puedes marcar como resuelto un toca sin audiencia programada.";
        }

        TocaBean bean = new TocaBean();
        bean.setIdToca(idToca);
        bean.setEstado(estadoNormalizado);

        boolean actualizado = tocaDao.actualizarEstado(bean);
        if (!actualizado) {
            return "No se pudo actualizar el estado del toca.";
        }

        return null;
    }

    public List<ListarTocasPorHorarioDto> obtenerAudienciasSemana(Long idMagistrado, LocalDate inicio, LocalDate fin) {
        if (idMagistrado == null || idMagistrado <= 0 || inicio == null || fin == null) {
            return List.of();
        }
        return tocaDao.listarAudienciasPorSemana(idMagistrado, inicio, fin);
    }
}