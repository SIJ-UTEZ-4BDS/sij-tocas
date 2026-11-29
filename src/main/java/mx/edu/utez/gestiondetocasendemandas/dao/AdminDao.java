package mx.edu.utez.gestiondetocasendemandas.dao;

import mx.edu.utez.gestiondetocasendemandas.model.UsuarioBean;
import mx.edu.utez.gestiondetocasendemandas.model.sistemaTocas.AdminBean;
import mx.edu.utez.gestiondetocasendemandas.util.Conexion;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class AdminDao {
    private static final String sql_buscar_por_usuario =
            "SELECT a.idAdmin, a.nombre, a.apellido, " +
                    "u.idUsuario, u.correo, u.estado " +
                    "FROM admin a " +
                    "INNER JOIN usuario u ON a.idUsuario = u.idUsuario " +
                    "WHERE a.idUsuario = ?";

    public AdminBean buscarPorIdUsuario(Long idUsuario) {
        try (Connection con = Conexion.getConexion();
             PreparedStatement ps = con.prepareStatement(sql_buscar_por_usuario)) {

            ps.setLong(1, idUsuario);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    AdminBean admin = new AdminBean();
                    admin.setIdAdmin(rs.getLong("idAdmin"));
                    admin.setNombre(rs.getString("nombre"));
                    admin.setApellido(rs.getString("apellido"));

                    UsuarioBean usuario = new UsuarioBean();
                    usuario.setId(rs.getLong("idUsuario"));
                    usuario.setCorreo(rs.getString("correo"));
                    usuario.setEstado(rs.getString("estado"));
                    admin.setUsuario(usuario);

                    return admin;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
}
