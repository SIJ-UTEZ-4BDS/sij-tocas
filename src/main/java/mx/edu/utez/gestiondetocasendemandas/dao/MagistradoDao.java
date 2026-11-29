package mx.edu.utez.gestiondetocasendemandas.dao;

import mx.edu.utez.gestiondetocasendemandas.model.UsuarioBean;
import mx.edu.utez.gestiondetocasendemandas.model.dto.ListasMagistradosDto;
import mx.edu.utez.gestiondetocasendemandas.model.sistemaTocas.MagistradoBean;
import mx.edu.utez.gestiondetocasendemandas.util.Conexion;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class MagistradoDao implements CrudBase<MagistradoBean> {

    private static final String SQL_LISTAR_O_BUSCAR =
            "SELECT m.ID_MAGISTRADO, " +
                    "       (m.NOMBRE || ' ' || m.APELLIDO) AS NOMBRE_COMPLETO, " +
                    "       m.CEDULA, " +
                    "       u.CORREO, " +
                    "       u.ACTIVO, " +
                    "       m.ID_USUARIO, " +
                    "       'General' AS NOMBRE_MATERIA " +
                    "FROM MAGISTRADOS m " +
                    "INNER JOIN USUARIOS u ON m.ID_USUARIO = u.ID_USUARIO " +
                    "WHERE LOWER(m.NOMBRE || ' ' || m.APELLIDO) LIKE ? " +
                    "   OR LOWER(u.CORREO) LIKE ? " +
                    "   OR LOWER(m.CEDULA) LIKE ?";

    private static final String SQL_BUSCAR_ID =
            "SELECT m.ID_MAGISTRADO, m.NOMBRE, m.APELLIDO, m.CEDULA, m.ID_USUARIO, " +
                    "       u.CORREO, u.ACTIVO " +
                    "FROM MAGISTRADOS m " +
                    "INNER JOIN USUARIOS u ON m.ID_USUARIO = u.ID_USUARIO " +
                    "WHERE m.ID_MAGISTRADO = ?";

    private static final String SQL_INSERT =
            "INSERT INTO MAGISTRADOS (NOMBRE, APELLIDO, CEDULA, ID_USUARIO) VALUES (?, ?, ?, ?)";

    private static final String SQL_ACTUALIZAR =
            "UPDATE MAGISTRADOS SET NOMBRE = ?, APELLIDO = ?, CEDULA = ? WHERE ID_MAGISTRADO = ?";

    private static final String SQL_CONTAR_MAGISTRADOS =
            "SELECT COUNT(*) FROM MAGISTRADOS";

    private static final String SQL_ESTA_ASIGNADO_A_SALA =
            "SELECT ID_TOCA FROM TOCAS WHERE ID_MAGISTRADO = ?";

    private static final String SQL_ESTA_ASIGNADO_A_SALA_POR_USUARIO =
            "SELECT t.ID_TOCA FROM TOCAS t " +
                    "INNER JOIN MAGISTRADOS m ON t.ID_MAGISTRADO = m.ID_MAGISTRADO " +
                    "WHERE m.ID_USUARIO = ?";

    private static final String SQL_ACTUALIZAR_ESTADO_MAGISTRADO =
            "UPDATE USUARIOS SET ACTIVO = ? " +
                    "WHERE ID_USUARIO = (SELECT ID_USUARIO FROM MAGISTRADOS WHERE ID_MAGISTRADO = ?)";

    public boolean estaAsignadoASala(Long idMagistrado) {
        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(SQL_ESTA_ASIGNADO_A_SALA)) {

            prs.setLong(1, idMagistrado);
            try (ResultSet rs = prs.executeQuery()) {
                return rs.next();
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean estaAsignadoASalaPorUsuario(Long idUsuario) {
        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(SQL_ESTA_ASIGNADO_A_SALA_POR_USUARIO)) {

            prs.setLong(1, idUsuario);
            try (ResultSet rs = prs.executeQuery()) {
                return rs.next();
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean cambiarEstadoMagistrado(Long idMagistrado, String nuevoEstado) {
        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(SQL_ACTUALIZAR_ESTADO_MAGISTRADO)) {

            int activo = ("activo".equalsIgnoreCase(nuevoEstado.trim()) || "1".equals(nuevoEstado.trim())) ? 1 : 0;
            prs.setInt(1, activo);
            prs.setLong(2, idMagistrado);
            return prs.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<ListasMagistradosDto> listarTodos(String texto) {
        List<ListasMagistradosDto> lista = new ArrayList<>();
        String filtro = "%" + (texto != null ? texto.trim().toLowerCase() : "") + "%";

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(SQL_LISTAR_O_BUSCAR)) {

            prs.setString(1, filtro);
            prs.setString(2, filtro);
            prs.setString(3, filtro);

            try (ResultSet rs = prs.executeQuery()) {
                while (rs.next()) {
                    ListasMagistradosDto dto = new ListasMagistradosDto();
                    dto.setIdMag(rs.getLong("ID_MAGISTRADO"));
                    dto.setIdUsuario(rs.getLong("ID_USUARIO"));
                    dto.setNombreCompleto(rs.getString("NOMBRE_COMPLETO"));
                    dto.setCorreo(rs.getString("CORREO"));
                    dto.setCedula(rs.getString("CEDULA"));
                    dto.setNombreMateria(rs.getString("NOMBRE_MATERIA"));
                    dto.setEstado(rs.getInt("ACTIVO") == 1 ? "Activo" : "Inactivo");
                    lista.add(dto);
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
        return lista;
    }

    @Override
    public MagistradoBean buscarPorId(Long id) {
        MagistradoBean magistrado = null;
        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(SQL_BUSCAR_ID)) {

            prs.setLong(1, id);
            try (ResultSet rs = prs.executeQuery()) {
                if (rs.next()) {
                    magistrado = new MagistradoBean();
                    magistrado.setId(rs.getLong("ID_MAGISTRADO"));
                    magistrado.setNombre(rs.getString("NOMBRE"));
                    magistrado.setApellido(rs.getString("APELLIDO"));
                    magistrado.setCedula(rs.getString("CEDULA"));

                    UsuarioBean usr = new UsuarioBean();
                    usr.setIdUsuario(rs.getLong("ID_USUARIO"));
                    usr.setCorreo(rs.getString("CORREO"));
                    usr.setActivo(rs.getInt("ACTIVO"));
                    magistrado.setUsuario(usr);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return magistrado;
    }

    @Override
    public boolean guardar(MagistradoBean magistrado) {
        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(SQL_INSERT)) {

            prs.setString(1, magistrado.getNombre());
            prs.setString(2, magistrado.getApellido());
            prs.setString(3, magistrado.getCedula());
            prs.setLong(4, magistrado.getUsuario().getIdUsuario());
            return prs.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean actualizar(MagistradoBean magistrado) {
        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(SQL_ACTUALIZAR)) {

            prs.setString(1, magistrado.getNombre());
            prs.setString(2, magistrado.getApellido());
            prs.setString(3, magistrado.getCedula());
            prs.setLong(4, magistrado.getId());
            return prs.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public int contarMagistrado() {
        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(SQL_CONTAR_MAGISTRADOS);
             ResultSet rs = prs.executeQuery()) {

            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
}