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
            "SELECT m.id, " +
                    "CONCAT(m.nombre_magistrado, ' ', m.apellido) AS nombreCompleto, " +
                    "m.cedula, " +
                    "u.correo, " +
                    "u.estado, " +
                    "m.idUsuario, " +
                    "mat.nombre_materia AS nombreMateria " +
                    "FROM magistrado m " +
                    "INNER JOIN usuario u ON m.idUsuario = u.idUsuario " +
                    "INNER JOIN materia mat ON m.idMateria = mat.id " +
                    "WHERE LOWER(CONCAT(m.nombre_magistrado, ' ', m.apellido)) LIKE ? " +
                    "OR LOWER(u.correo) LIKE ? " +
                    "OR LOWER(m.cedula) LIKE ? " +
                    "OR LOWER(mat.nombre_materia) LIKE ?";

    private static final String sql_buscar_id =
            "SELECT m.*, u.correo, u.estado FROM magistrado m " +
                    "INNER JOIN usuario u ON m.idUsuario = u.idUsuario " +
                    "WHERE m.id = ?";

    private static final String sql_insert =
            "INSERT INTO magistrado (nombre_magistrado, apellido, cedula, idMateria, idUsuario) VALUES (?, ?, ?, ?, ?)";

    private static final String sql_actualizar =
            "UPDATE magistrado SET nombre_magistrado=?, apellido=?, cedula=?, idMateria=? WHERE id=?";

    private static final String sql_contar_magistrados = "SELECT COUNT(*) FROM magistrado";
    private static final String sql_estaAsignadoASala =
            "SELECT idSala FROM sala WHERE idMagistrado = ?";

    private static final String sql_estaAsignadoASalaPorUsuario =
            "SELECT s.idSala FROM sala s " +
                    "INNER JOIN magistrado m ON s.idMagistrado = m.id " +
                    "WHERE m.idUsuario = ?";

    private static final String sql_actualizarEstadoMagistrado =
            "UPDATE usuario u " +
                    "INNER JOIN magistrado m ON u.idUsuario = m.idUsuario " +
                    "SET u.estado = ? " +
                    "WHERE m.id = ?";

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

    public boolean cambiarEstadoMagistrado(Long idMagistrado, String nuevoEstado) {
        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(sql_actualizarEstadoMagistrado)) {

            prs.setString(1, nuevoEstado.trim());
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
                    dto.setIdMag(rs.getLong("id"));
                    dto.setIdUsuario(rs.getLong("idUsuario"));
                    dto.setNombreCompleto(rs.getString("nombreCompleto"));
                    dto.setCorreo(rs.getString("correo"));
                    dto.setCedula(rs.getString("cedula"));
                    dto.setNombreMateria(rs.getString("nombreMateria"));
                    dto.setEstado(rs.getString("estado"));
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
                    magistrado.setId(rs.getLong("id"));
                    magistrado.setNombre(rs.getString("nombre_magistrado"));
                    magistrado.setApellido(rs.getString("apellido"));
                    magistrado.setCedula(rs.getString("cedula"));
                    magistrado.setIdMateria(rs.getLong("idMateria"));

                    UsuarioBean usr = new UsuarioBean();
                    usr.setId(rs.getLong("idUsuario"));
                    usr.setCorreo(rs.getString("correo"));
                    usr.setEstado(rs.getString("estado"));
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
            prs.setString(1, magistrado.getNombre());
            prs.setString(2, magistrado.getApellido());
            prs.setString(3, magistrado.getCedula());
            prs.setLong(4, magistrado.getIdMateria());
            prs.setLong(5, magistrado.getUsuario().getId());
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
            prs.setString(1, magistrado.getNombre());
            prs.setString(2, magistrado.getApellido());
            prs.setString(3, magistrado.getCedula());
            prs.setLong(4, magistrado.getIdMateria());
            prs.setLong(5, magistrado.getId());
            return prs.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public int contarMagistrado() {
        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(sql_contar_magistrados);
         ResultSet rs= prs.executeQuery();
        ){
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
}