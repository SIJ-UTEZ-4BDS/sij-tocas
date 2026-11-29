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
            "activa", "borrador", "cerrada"
    );

    public List<ListaPonenciaDto> listarPonencias(Long idMagistrado,Long idToca) {
        if (idMagistrado == null || idMagistrado <= 0) {
            return List.of();
        }
        return ponenciaDao.listarPonencias(idMagistrado,idToca);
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
        if (ponencia.getNombrePonencia() == null || ponencia.getNombrePonencia().trim().isEmpty()) {
            return "El título o nombre de la ponencia es obligatorio.";
        }
        if (ponencia.getTexto() == null || ponencia.getTexto().trim().isEmpty()) {
            return "El contenido de la ponencia no puede estar vacío.";
        }

        DetalleTocaDto toca = tocaDao.obtenerDetalleToca(ponencia.getIdToca());
        if (toca == null) {
            return "El toca seleccionado no existe.";
        }

        if (ponenciaDao.existePonenciaParaToca(ponencia.getIdToca())) {
            return "Este toca ya tiene una ponencia registrada.";
        }

        ponencia.setNombrePonencia(ponencia.getNombrePonencia().trim());
        ponencia.setTexto(ponencia.getTexto().trim());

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
        if (ponencia.getTexto() == null || ponencia.getTexto().trim().isEmpty()) {
            return "El texto de la ponencia no puede quedar vacío.";
        }

        String estadoNorm = (ponencia.getEstado() == null || ponencia.getEstado().trim().isEmpty())
                ? "activa"
                : ponencia.getEstado().trim().toLowerCase();

        if (!ESTADOS_VALIDOS.contains(estadoNorm)) {
            return "El estado '" + ponencia.getEstado() + "' no está permitido.";
        }

        ListaPonenciaDto actual = ponenciaDao.obtenerInfoPonencia(idMagistrado, ponencia.getId());
        if (actual == null) {
            return "No se encontró la ponencia o no tienes permisos para editarla.";
        }
        if ("cerrada".equalsIgnoreCase(actual.getEstado())) {
            return "Esta ponencia ya está cerrada y no puede modificarse.";
        }

        ponencia.setNombrePonencia(ponencia.getNombrePonencia().trim());
        ponencia.setTexto(ponencia.getTexto().trim());
        ponencia.setEstado(estadoNorm);

        boolean actualizada = ponenciaDao.editarPonencia(ponencia, idMagistrado);
        if (!actualizada) {
            return "No se pudieron guardar los cambios de la ponencia.";
        }

        return null;
    }
}
