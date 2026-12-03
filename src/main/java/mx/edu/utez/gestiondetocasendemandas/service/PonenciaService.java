package mx.edu.utez.gestiondetocasendemandas.service;

import mx.edu.utez.gestiondetocasendemandas.dao.PonenciaDao;
import mx.edu.utez.gestiondetocasendemandas.dao.TocaDao;
import mx.edu.utez.gestiondetocasendemandas.model.dto.DetalleTocaDto;
import mx.edu.utez.gestiondetocasendemandas.model.dto.ListaPonenciaDto;
import mx.edu.utez.gestiondetocasendemandas.model.sistemaTocas.PonenciaBean;

import java.util.Arrays;
import java.util.List;
public class PonenciaService {

    private final PonenciaDao ponenciaDao = new PonenciaDao();
    private final TocaDao tocaDao = new TocaDao();

    private static final List<String> ESTADOS_VALIDOS = Arrays.asList(
            "enProceso", "finalizada"
    );

    public List<ListaPonenciaDto> listarPonencias(Long idMagistrado, Long idToca) {
        if (idMagistrado == null || idMagistrado <= 0 || idToca == null || idToca <= 0) {
            return List.of();
        }
        return ponenciaDao.listarPonencias(idMagistrado, idToca);
    }

    public ListaPonenciaDto obtenerPonencia(Long idMagistrado, Long idPonencia) {
        if (idMagistrado == null || idMagistrado <= 0 || idPonencia == null || idPonencia <= 0) {
            return null;
        }
        return ponenciaDao.obtenerInfoPonencia(idMagistrado, idPonencia);
    }

    public String crearPonencia(PonenciaBean ponencia, Long idMagistrado) {
        if (idMagistrado == null || idMagistrado <= 0) {
            return "Sesión no válida. Inicia sesión nuevamente.";
        }
        if (ponencia == null || ponencia.getIdToca() == null || ponencia.getIdToca() <= 0) {
            return "Debes seleccionar un toca válido.";
        }

        DetalleTocaDto toca = tocaDao.obtenerDetalleToca(ponencia.getIdToca());
        if (toca == null) {
            return "El toca seleccionado no existe.";
        }

        String nombreLimpio = (ponencia.getNombrePonencia() != null) ? ponencia.getNombrePonencia().trim() : "";
        if (nombreLimpio.isEmpty()) {
            int siguienteNumero = ponenciaDao.contarPonenciasPorToca(ponencia.getIdToca()) + 1;
            nombreLimpio = "Ponencia " + siguienteNumero;
        }

        String textoLimpio = (ponencia.getTexto() != null) ? ponencia.getTexto().trim() : "";
        if (textoLimpio.isEmpty()) {
            return "Debes escribir el contenido de la ponencia para guardarla como finalizada.";
        }

        ponencia.setNombrePonencia(nombreLimpio);
        ponencia.setTexto(textoLimpio);
        ponencia.setEstado("finalizada");

        boolean creada = ponenciaDao.crearPonencia(ponencia);
        if (!creada) {
            return "No se pudo guardar la ponencia en la base de datos.";
        }

        return null;
    }

    public String editarPonencia(PonenciaBean ponencia, Long idMagistrado) {
        if (idMagistrado == null || idMagistrado <= 0) {
            return "Sesión no válida. Inicia sesión nuevamente.";
        }
        if (ponencia == null || ponencia.getId() == null || ponencia.getId() <= 0) {
            return "La ponencia seleccionada no es válida.";
        }
        if (ponencia.getNombrePonencia() == null || ponencia.getNombrePonencia().trim().isEmpty()) {
            return "El título de la ponencia es obligatorio.";
        }

        String estadoNorm = (ponencia.getEstado() == null || ponencia.getEstado().trim().isEmpty())
                ? "enProceso"
                : ponencia.getEstado().trim();

        if (!ESTADOS_VALIDOS.contains(estadoNorm)) {
            return "El estado '" + ponencia.getEstado() + "' no está permitido.";
        }

        if ("finalizada".equals(estadoNorm) && (ponencia.getTexto() == null || ponencia.getTexto().trim().isEmpty())) {
            return "No puedes finalizar una ponencia con el contenido vacío.";
        }

        ListaPonenciaDto actual = ponenciaDao.obtenerInfoPonencia(idMagistrado, ponencia.getId());
        if (actual == null) {
            return "No se encontró la ponencia o no tienes permisos para editarla.";
        }
        if ("finalizada".equalsIgnoreCase(actual.getEstado())) {
            return "Esta ponencia ya está finalizada y no puede modificarse.";
        }

        ponencia.setNombrePonencia(ponencia.getNombrePonencia().trim());
        ponencia.setTexto(ponencia.getTexto() != null ? ponencia.getTexto().trim() : null);
        ponencia.setEstado(estadoNorm);

        boolean actualizada = ponenciaDao.editarPonencia(ponencia, idMagistrado);
        if (!actualizada) {
            return "No se pudieron guardar los cambios de la ponencia.";
        }

        return null;
    }
}