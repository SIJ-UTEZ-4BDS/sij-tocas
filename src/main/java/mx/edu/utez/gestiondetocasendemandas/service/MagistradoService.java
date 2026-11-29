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
            // Separa primer nombre y resto de apellidos desde nombreCompleto para tu PasswordUtil
            String[] partes = usr.getNombreCompleto().trim().split("\\s+", 2);
            String nombre = partes[0];
            String apellido = partes.length > 1 ? partes[1] : "";

            contraPlana = PasswordUtil.generarPasswordInicial(
                    nombre,
                    apellido,
                    magistrado.getCedula()
            );
        } else {
            contraPlana = usr.getContra();
        }

        usr.setContra(PasswordUtil.hashPassword(contraPlana));
        usr.setActivo(1); // Por defecto activo al crear

        long idUsuario = usuarioDao.guardar(usr);
        if (idUsuario <= 0) {
            return false;
        }

        usr.setIdUsuario(idUsuario);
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
        if (usr != null && usr.getIdUsuario() != null) {
            // Actualiza nombre completo y correo en USUARIOS
            usuarioDao.actualizarDatosUsuario(usr.getIdUsuario(), usr.getNombreCompleto(), usr.getCorreo());

            int estadoActual = (actual.getUsuario() != null) ? actual.getUsuario().getActivo() : 1;
            if (usr.getActivo() != estadoActual) {
                if (magistradoDao.estaAsignadoASala(magistrado.getId())) {
                    throw new IllegalArgumentException("Este magistrado está asignado a una sala. Primero desasígnalo de la sala para poder cambiar su estado.");
                }
                usuarioDao.cambiarEstado(usr.getIdUsuario(), usr.getActivo());
            }
        }

        return magistradoDao.actualizar(magistrado);
    }

    public boolean cambiarEstado(Long idUsuario, int nuevoEstado) {
        if (idUsuario == null || idUsuario <= 0) {
            throw new IllegalArgumentException("ID de usuario inválido.");
        }
        if (nuevoEstado != 0 && nuevoEstado != 1) {
            throw new IllegalArgumentException("Estado inválido (debe ser 1 o 0).");
        }

        if (nuevoEstado == 0 && magistradoDao.estaAsignadoASalaPorUsuario(idUsuario)) {
            throw new IllegalArgumentException("Este magistrado está asignado a una sala. Primero desasígnalo de la sala para poder desactivarlo.");
        }

        return usuarioDao.cambiarEstado(idUsuario, nuevoEstado);
    }

    private void validarDatosObligatorios(MagistradoBean m) {
        if (m.getUsuario() == null || m.getUsuario().getNombreCompleto() == null || m.getUsuario().getNombreCompleto().trim().isEmpty()) {
            throw new IllegalArgumentException("El nombre completo del magistrado es obligatorio.");
        }
        if (m.getCedula() == null || m.getCedula().trim().isEmpty()) {
            throw new IllegalArgumentException("La cédula profesional es obligatoria.");
        }
        if (m.getIdMateria() == null || m.getIdMateria() <= 0) {
            throw new IllegalArgumentException("La materia de especialidad es obligatoria.");
        }
        if (m.getUsuario().getCorreo() == null || m.getUsuario().getCorreo().trim().isEmpty()) {
            throw new IllegalArgumentException("El correo institucional es obligatorio.");
        }
    }
}