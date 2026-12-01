package mx.edu.utez.gestiondetocasendemandas.service;

import mx.edu.utez.gestiondetocasendemandas.dao.MagistradoDao;
import mx.edu.utez.gestiondetocasendemandas.dao.SalaDao;
import mx.edu.utez.gestiondetocasendemandas.model.DistritoBean;
import mx.edu.utez.gestiondetocasendemandas.model.MateriaBean;
import mx.edu.utez.gestiondetocasendemandas.model.dto.ListaSalasDto;
import mx.edu.utez.gestiondetocasendemandas.model.sistemaTocas.MagistradoBean;
import mx.edu.utez.gestiondetocasendemandas.model.sistemaTocas.SalaBean;

import java.util.Arrays;
import java.util.List;
public class SalaService {

    private final SalaDao dao = new SalaDao();
    private final MagistradoDao magistradoDao = new MagistradoDao();

    private static final List<String> ESTADOS_VALIDOS = Arrays.asList(
            "sinAsignar", "asignada", "inactiva"
    );

    public List<DistritoBean> listarDistritos() {
        return dao.listarDistritos();
    }

    public List<MateriaBean> listarMaterias() {
        return dao.listarMaterias();
    }

    public boolean guardar(SalaBean sala) {
        if (sala == null) {
            throw new IllegalArgumentException("Los datos de la sala son obligatorios.");
        }
        validarDatosObligatorios(sala);

        sala.setNombreSala(sala.getNombreSala().trim());
        if (sala.getEstado() == null || sala.getEstado().trim().isEmpty()) {
            sala.setEstado("sinAsignar");
        } else {
            String estadoNorm = sala.getEstado().trim();
            if (!"sinAsignar".equals(estadoNorm) && !"inactiva".equals(estadoNorm)) {
                throw new IllegalArgumentException("Una sala nueva solo puede crearse como 'sinAsignar' o 'inactiva'.");
            }
            sala.setEstado(estadoNorm);
        }
        return dao.guardar(sala);
    }

    public boolean actualizar(SalaBean nueva) {
        if (nueva == null || nueva.getIdSala() == null || nueva.getIdSala() <= 0) {
            throw new IllegalArgumentException("El ID de la sala es inválido para actualizar.");
        }
        validarDatosObligatorios(nueva);

        if (nueva.getEstado() == null || nueva.getEstado().trim().isEmpty()) {
            throw new IllegalArgumentException("Se debe asignar un estado a la sala.");
        }

        String estadoNorm = nueva.getEstado().trim();
        if (!ESTADOS_VALIDOS.contains(estadoNorm)) {
            throw new IllegalArgumentException("Estado de sala no válido: " + estadoNorm);
        }

        SalaBean actual = dao.buscarPorId(nueva.getIdSala());
        if (actual == null) {
            throw new IllegalArgumentException("La sala seleccionada no existe.");
        }

        boolean tieneMagistrado = dao.tieneMagistradoAsignado(nueva.getIdSala());
        if (!estadoNorm.equals(actual.getEstado()) && tieneMagistrado) {
            throw new IllegalArgumentException("No puedes editar el estado de la sala si no desasignas al magistrado primero.");
        }
        if ("asignada".equals(estadoNorm) && !tieneMagistrado) {
            throw new IllegalArgumentException("No puedes marcar la sala como 'asignada' sin un magistrado asignado.");
        }

        nueva.setNombreSala(nueva.getNombreSala().trim());
        nueva.setEstado(estadoNorm);
        return dao.actualizar(nueva);
    }

    public boolean cambiarEstado(Long idSala, String nuevoEstado) {
        if (idSala == null || idSala <= 0) {
            throw new IllegalArgumentException("El ID de la sala es inválido.");
        }
        if (nuevoEstado == null || (!"sinAsignar".equals(nuevoEstado.trim()) && !"inactiva".equals(nuevoEstado.trim()))) {
            throw new IllegalArgumentException("Estado inválido. Solo se permite cambiar entre 'sinAsignar' e 'inactiva'.");
        }

        if (dao.tieneMagistradoAsignado(idSala)) {
            throw new IllegalArgumentException("No puedes editar el estado de la sala si no desasignas al magistrado primero.");
        }

        return dao.cambiarEstadoSala(idSala, nuevoEstado.trim());
    }

    public SalaBean buscarPorId(Long id) {
        if (id == null || id <= 0) {
            throw new IllegalArgumentException("No se encontró la sala.");
        }
        return dao.buscarPorId(id);
    }

    public int contarSalasPorEstado(String estado) {
        if (estado == null || estado.trim().isEmpty()) {
            throw new IllegalArgumentException("Debe indicar un estado válido.");
        }
        return dao.contarPorEstado(estado.trim());
    }

    public int contarSalas() {
        return dao.contarSalas();
    }

    private void validarDatosObligatorios(SalaBean sala) {
        if (sala.getNombreSala() == null || sala.getNombreSala().trim().isEmpty()) {
            throw new IllegalArgumentException("Se debe asignar un nombre a la sala.");
        }
        if (sala.getIdDistrito() == null || sala.getIdDistrito() <= 0) {
            throw new IllegalArgumentException("Se debe asignar un distrito a la sala.");
        }
        if (sala.getIdMateria() == null || sala.getIdMateria() <= 0) {
            throw new IllegalArgumentException("Se debe asignar una materia a la sala.");
        }
    }

    public boolean asignacion(Long idSala, Long idMagistrado) {
        if (idSala == null || idSala <= 0) {
            throw new IllegalArgumentException("Debe seleccionar una sala válida.");
        }
        if (idMagistrado == null || idMagistrado <= 0) {
            throw new IllegalArgumentException("Debe seleccionar un magistrado válido.");
        }

        SalaBean sala = dao.buscarPorId(idSala);
        if (sala == null || "inactiva".equalsIgnoreCase(sala.getEstado())) {
            throw new IllegalArgumentException("La sala seleccionada no existe o está inactiva.");
        }

        MagistradoBean mag = magistradoDao.buscarPorId(idMagistrado);
        if (mag == null || mag.getUsuario() == null || mag.getUsuario().getActivo() != 1) {
            throw new IllegalArgumentException("El magistrado no existe o está inactivo.");
        }

        if (!sala.getIdMateria().equals(mag.getIdMateria())) {
            throw new IllegalArgumentException("La materia del magistrado no coincide con la de la sala.");
        }
        if (magistradoDao.estaAsignadoASala(idMagistrado) && !idMagistrado.equals(sala.getIdMagistrado())) {
            throw new IllegalArgumentException("Este magistrado ya está asignado a otra sala. Desasígnalo primero.");
        }

        boolean asignado = dao.asignacion(sala, idMagistrado);
        if (asignado) {
            dao.cambiarEstadoSala(idSala, "asignada");
        }
        return asignado;
    }

    public boolean desasignar(Long idSala) {
        if (idSala == null || idSala <= 0) {
            throw new IllegalArgumentException("Debe seleccionar una sala válida.");
        }
        boolean desasignado = dao.desasignar(idSala);
        if (desasignado) {
            dao.cambiarEstadoSala(idSala, "sinAsignar");
        }
        return desasignado;
    }

    public List<ListaSalasDto> listarSalasConDetalle() {
        return dao.listarSalasConDetalle(null);
    }

    public List<ListaSalasDto> listarSalasConDetalle(String filtro) {
        return dao.listarSalasConDetalle(filtro);
    }
}