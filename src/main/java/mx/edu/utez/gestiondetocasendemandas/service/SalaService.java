package mx.edu.utez.gestiondetocasendemandas.service;

import mx.edu.utez.gestiondetocasendemandas.dao.MagistradoDao;
import mx.edu.utez.gestiondetocasendemandas.dao.SalaDao;
import mx.edu.utez.gestiondetocasendemandas.model.dto.ListaSalasDto;
import mx.edu.utez.gestiondetocasendemandas.model.sistemaTocas.MagistradoBean;
import mx.edu.utez.gestiondetocasendemandas.model.sistemaTocas.SalaBean;

import java.util.List;

public class SalaService {
    private SalaDao dao = new SalaDao();

    public boolean guardar(SalaBean sala) {
        if (sala == null) {
            throw new IllegalArgumentException("Los datos de la sala son obligatorios.");
        }
        validarDatosObligatorios(sala);
        if (sala.getEstado() == null || sala.getEstado().trim().isEmpty()) {
            sala.setEstado("Activo");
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

        SalaBean actual = dao.buscarPorId(nueva.getIdSala());
        if (actual == null) {
            throw new IllegalArgumentException("La sala seleccionada no existe.");
        }


        if (!nueva.getEstado().equals(actual.getEstado()) && dao.tieneMagistradoAsignado(nueva.getIdSala())) {
            throw new IllegalArgumentException("No puedes editar el estado de la sala si no desasignas al magistrado primero.");
        }

        return dao.actualizar(nueva);
    }

    public boolean cambiarEstado(Long idSala, String nuevoEstado) {
        if (idSala == null || idSala <= 0) {
            throw new IllegalArgumentException("El ID de la sala es inválido.");
        }
        if (!"Activo".equals(nuevoEstado) && !"Inactivo".equals(nuevoEstado)) {
            throw new IllegalArgumentException("Estado inválido.");
        }

        if (dao.tieneMagistradoAsignado(idSala)) {
            throw new IllegalArgumentException("No puedes editar el estado de la sala si no desasignas al magistrado primero.");
        }

        return dao.cambiarEstadoSala(idSala, nuevoEstado);
    }

    public SalaBean buscarPorId(Long id) {
        if (id == null || id <= 0) {
            throw new IllegalArgumentException("No se encontró la sala.");
        }
        return dao.buscarPorId(id);
    }

    public int contarSalasPorEstado(String estado) {
        if (estado == null || estado.trim().isEmpty()) {
            throw new IllegalArgumentException("No existe ninguna sala con estado: " + estado);
        }
        return dao.contarPorEstado(estado);
    }

    public int contarSalas() {
        return dao.contarSalas();
    }

    private void validarDatosObligatorios(SalaBean sala) {
        if (sala.getNombre() == null || sala.getNombre().trim().isEmpty()) {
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
        MagistradoDao magistradoDao = new MagistradoDao();
        if (idSala == null || idSala <= 0) {
            throw new IllegalArgumentException("Debe seleccionar una sala válida.");
        }
        if (idMagistrado == null || idMagistrado <= 0) {
            throw new IllegalArgumentException("Debe seleccionar un magistrado válido.");
        }

        SalaBean sala = dao.buscarPorId(idSala);
        if (sala == null || !"Activo".equals(sala.getEstado())) {
            throw new IllegalArgumentException("La sala seleccionada no existe o está inactiva.");
        }

        MagistradoBean mag = magistradoDao.buscarPorId(idMagistrado);
        if (mag == null || mag.getUsuario() == null || !"Activo".equals(mag.getUsuario().getEstado())) {
            throw new IllegalArgumentException("El magistrado no existe o está inactivo.");
        }

        if (!sala.getIdMateria().equals(mag.getIdMateria())) {
            throw new IllegalArgumentException("La materia del magistrado no coincide con la de la sala.");
        }
        if (magistradoDao.estaAsignadoASala(idMagistrado) && !idMagistrado.equals(sala.getIdMagistrado())) {
            throw new IllegalArgumentException("Este magistrado ya está asignado a otra sala. Desasígnalo primero.");
        }

        return dao.asignacion(sala, idMagistrado);
    }
    public boolean desasignar(Long idSala) {
        if (idSala == null || idSala <= 0) {
            throw new IllegalArgumentException("Debe seleccionar una sala válida.");
        }
        return dao.desasignar(idSala);
    }
    public List<ListaSalasDto> listarSalasConDetalle() {
        return dao.listarSalasConDetalle(null);
    }

    public List<ListaSalasDto> listarSalasConDetalle(String filtro) {
        return dao.listarSalasConDetalle(filtro);
    }
}
