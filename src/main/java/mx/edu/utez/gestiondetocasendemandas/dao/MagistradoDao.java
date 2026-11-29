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

    private static final String sql_listar_o_buscar =
            "SELECT m.ID_MAGISTRADO, " +
                    "       u.NOMBRE_COMPLETO, " +
                    "       m.CEDULA, " +
                    "       u.CORREO, " +
                    "       u.ACTIVO, " +
                    "       m.ID_USUARIO, " +
                    "       mat.NOMBRE AS NOMBRE_MATERIA " +
                    "FROM MAGISTRADOS m " +
                    "INNER JOIN USUARIOS u ON m.ID_USUARIO = u.ID_USUARIO " +
                    "LEFT JOIN MATERIAS mat ON m.ID_MATERIA = mat.ID_MATERIA " +
                    "WHERE LOWER(u.NOMBRE_COMPLETO) LIKE ? " +
                    "   OR LOWER(u.CORREO) LIKE ? " +
                    "   OR LOWER(m.CEDULA) LIKE ? " +
                    "   OR LOWER(NVL(mat.NOMBRE, '')) LIKE ?";

    private static final String sql_buscar_id =
            "SELECT m.ID_MAGISTRADO, m.CEDULA, m.ID_MATERIA, m.ID_USUARIO, " +
                    "       u.NOMBRE_COMPLETO, u.CORREO, u.ACTIVO " +
                    "FROM MAGISTRADOS m " +
                    "INNER JOIN USUARIOS u ON m.ID_USUARIO = u.ID_USUARIO " +
                    "WHERE m.ID_MAGISTRADO = ?";

    private static final String sql_insert =
            "INSERT INTO MAGISTRADOS (CEDULA, ID_MATERIA, ID_USUARIO) VALUES (?, ?, ?)";

    private static final String sql_actualizar =
            "UPDATE MAGISTRADOS SET CEDULA = ?, ID_MATERIA = ? WHERE ID_MAGISTRADO = ?";

    private static final String sql_contar_magistrados =
            "SELECT COUNT(*) FROM MAGISTRADOS";

    private static final String sql_estaAsignadoASala =
            "SELECT ID_SALA FROM SALAS WHERE ID_MAGISTRADO = ?";

    private static final String sql_estaAsignadoASalaPorUsuario =
            "SELECT s.ID_SALA FROM SALAS s " +
                    "INNER JOIN MAGISTRADOS m ON s.ID_MAGISTRADO = m.ID_MAGISTRADO " +
                    "WHERE m.ID_USUARIO = ?";

    private static final String sql_actualizarEstadoMagistrado =
            "UPDATE USUARIOS SET ACTIVO = ? " +
                    "WHERE ID_USUARIO = (SELECT ID_USUARIO FROM MAGISTRADOS WHERE ID_MAGISTRADO = ?)";

    public boolean estaAsignadoASala(Long idMagistrado) {
        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(sql_estaAsignadoASala)) {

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
             PreparedStatement prs = conexion.prepareStatement(sql_estaAsignadoASalaPorUsuario)) {

            prs.setLong(1, idUsuario);
            try (ResultSet rs = prs.executeQuery()) {
                return rs.next();
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean cambiarEstadoMagistrado(Long idMagistrado, int nuevoActivo) {
        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(sql_actualizarEstadoMagistrado)) {

            prs.setInt(1, nuevoActivo);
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
             PreparedStatement prs = conexion.prepareStatement(sql_listar_o_buscar)) {

            prs.setString(1, filtro);
            prs.setString(2, filtro);
            prs.setString(3, filtro);
            prs.setString(4, filtro);

            try (ResultSet rs = prs.executeQuery()) {
                while (rs.next()) {
                    ListasMagistradosDto dto = new ListasMagistradosDto();
                    dto.setIdMag(rs.getLong("ID_MAGISTRADO"));
                    dto.setIdUsuario(rs.getLong("ID_USUARIO"));
                    dto.setNombreCompleto(rs.getString("NOMBRE_COMPLETO"));
                    dto.setCorreo(rs.getString("CORREO"));
                    dto.setCedula(rs.getString("CEDULA"));
                    dto.setNombreMateria(rs.getString("NOMBRE_MATERIA"));
                    dto.setEstado(rs.getInt("ACTIVO"));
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
             PreparedStatement prs = conexion.prepareStatement(sql_buscar_id)) {

            prs.setLong(1, id);
            try (ResultSet rs = prs.executeQuery()) {
                if (rs.next()) {
                    magistrado = new MagistradoBean();
                    magistrado.setId(rs.getLong("ID_MAGISTRADO"));
                    magistrado.setCedula(rs.getString("CEDULA"));
                    long idMat = rs.getLong("ID_MATERIA");
                    magistrado.setIdMateria(rs.wasNull() ? null : idMat);

                    UsuarioBean usr = new UsuarioBean();
                    usr.setIdUsuario(rs.getLong("ID_USUARIO"));
                    usr.setNombreCompleto(rs.getString("NOMBRE_COMPLETO"));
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
             PreparedStatement prs = conexion.prepareStatement(sql_insert)) {

            prs.setString(1, magistrado.getCedula());
            prs.setLong(2, magistrado.getIdMateria());
            prs.setLong(3, magistrado.getUsuario().getIdUsuario());
            return prs.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean actualizar(MagistradoBean magistrado) {
        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(sql_actualizar)) {

            prs.setString(1, magistrado.getCedula());
            prs.setLong(2, magistrado.getIdMateria());
            prs.setLong(3, magistrado.getId());
            return prs.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public int contarMagistrado() {
        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(sql_contar_magistrados);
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