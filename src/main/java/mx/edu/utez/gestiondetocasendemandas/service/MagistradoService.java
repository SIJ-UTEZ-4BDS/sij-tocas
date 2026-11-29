package mx.edu.utez.gestiondetocasendemandas.service;

import mx.edu.utez.gestiondetocasendemandas.dao.MagistradoDao;
import mx.edu.utez.gestiondetocasendemandas.dao.UsuarioDao;
import mx.edu.utez.gestiondetocasendemandas.model.UsuarioBean;
import mx.edu.utez.gestiondetocasendemandas.model.dto.ListasMagistradosDto;
import mx.edu.utez.gestiondetocasendemandas.model.sistemaTocas.MagistradoBean;
import mx.edu.utez.gestiondetocasendemandas.util.PasswordUtil;

import java.util.List;
public class MagistradoService {
    private final MagistradoDao magistradoDao = new MagistradoDao();
    private final UsuarioDao usuarioDao = new UsuarioDao();

    public List<ListasMagistradosDto> listarTodos() {
        return magistradoDao.listarTodos(null);
    }

    public List<ListasMagistradosDto> listarTodos(String filtro) {
        return magistradoDao.listarTodos(filtro);
    }

    public MagistradoBean buscarPorId(Long id) {
        if (id == null || id <= 0) {
            throw new IllegalArgumentException("El ID del magistrado es inválido.");
        }
        return magistradoDao.buscarPorId(id);
    }

    public boolean guardar(MagistradoBean magistrado) {
        if (magistrado == null || magistrado.getUsuario() == null) {
            throw new IllegalArgumentException("Los datos del magistrado y su usuario son obligatorios.");
        }
        validarDatosObligatorios(magistrado);

        UsuarioBean usr = magistrado.getUsuario();

        String contraPlana;
        if (usr.getContra() == null || usr.getContra().trim().isEmpty()) {
            contraPlana = PasswordUtil.generarPasswordInicial(
                    magistrado.getNombre(),
                    magistrado.getApellido(),
                    magistrado.getCedula()
            );
        } else {
            contraPlana = usr.getContra();
        }

        usr.setContra(PasswordUtil.hashPassword(contraPlana));
        if (usr.getEstado() == null || usr.getEstado().trim().isEmpty()) {
            usr.setEstado("Activo");
        }
        long idUsuario = usuarioDao.guardar(usr);
        if (idUsuario <= 0) {
            return false;
        }

        usr.setId(idUsuario);
        return magistradoDao.guardar(magistrado);
    }

    public boolean actualizar(MagistradoBean magistrado) {
        if (magistrado == null || magistrado.getId() == null || magistrado.getId() <= 0) {
            throw new IllegalArgumentException("El ID del magistrado es inválido.");
        }
        validarDatosObligatorios(magistrado);

        MagistradoBean actual = magistradoDao.buscarPorId(magistrado.getId());
        if (actual == null) {
            throw new IllegalArgumentException("El magistrado no existe.");
        }

        UsuarioBean usr = magistrado.getUsuario();
        if (usr != null && usr.getId() != null) {
            usuarioDao.actualizarCorreo(usr.getId(), usr.getCorreo());

            if (usr.getEstado() != null && !usr.getEstado().trim().isEmpty()) {
                String estadoActual = (actual.getUsuario() != null) ? actual.getUsuario().getEstado() : "";


                if (!usr.getEstado().equals(estadoActual) && magistradoDao.estaAsignadoASala(magistrado.getId())) {
                    throw new IllegalArgumentException("Este magistrado está asignado a una sala. Primero desasígnalo de la sala para poder cambiar su estado.");
                }
                usuarioDao.cambiarEstado(usr.getId(), usr.getEstado());
            }
        }

        return magistradoDao.actualizar(magistrado);
    }

    public boolean cambiarEstado(Long idUsuario, String nuevoEstado) {
        if (idUsuario == null || idUsuario <= 0) {
            throw new IllegalArgumentException("ID de usuario inválido.");
        }
        if (!"Activo".equals(nuevoEstado) && !"Inactivo".equals(nuevoEstado)) {
            throw new IllegalArgumentException("Estado inválido.");
        }

        if (magistradoDao.estaAsignadoASalaPorUsuario(idUsuario)) {
            throw new IllegalArgumentException("Este magistrado está asignado a una sala. Primero desasígnalo de la sala para poder cambiar su estado.");
        }

        return usuarioDao.cambiarEstado(idUsuario, nuevoEstado);
    }

    private void validarDatosObligatorios(MagistradoBean m) {
        if (m.getNombre() == null || m.getNombre().trim().isEmpty()) {
            throw new IllegalArgumentException("El nombre del magistrado es obligatorio.");
        }
        if (m.getApellido() == null || m.getApellido().trim().isEmpty()) {
            throw new IllegalArgumentException("El apellido del magistrado es obligatorio.");
        }
        if (m.getCedula() == null || m.getCedula().trim().isEmpty()) {
            throw new IllegalArgumentException("La cédula profesional es obligatoria.");
        }
        if (m.getIdMateria() == null || m.getIdMateria() <= 0) {
            throw new IllegalArgumentException("Debe seleccionar una materia.");
        }
        if (m.getUsuario().getCorreo() == null || m.getUsuario().getCorreo().trim().isEmpty()) {
            throw new IllegalArgumentException("El correo institucional es obligatorio.");
        }
    }
}
