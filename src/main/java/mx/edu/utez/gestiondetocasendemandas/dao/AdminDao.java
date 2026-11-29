package mx.edu.utez.gestiondetocasendemandas.dao;

import mx.edu.utez.gestiondetocasendemandas.model.UsuarioBean;
import mx.edu.utez.gestiondetocasendemandas.model.sistemaTocas.AdminBean;
import mx.edu.utez.gestiondetocasendemandas.util.Conexion;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class AdminDao {

    private static final String SQL_BUSCAR_POR_USUARIO =
            "SELECT a.ID_ADMIN, a.CARGO, " +
                    "       u.ID_USUARIO, u.CORREO, u.ACTIVO " +
                    "FROM ADMINISTRADORES a " +
                    "INNER JOIN USUARIOS u ON a.ID_USUARIO = u.ID_USUARIO " +
                    "WHERE a.ID_USUARIO = ?";

    public AdminBean buscarPorIdUsuario(Long idUsuario) {
        try (Connection con = Conexion.getConexion();
             PreparedStatement ps = con.prepareStatement(SQL_BUSCAR_POR_USUARIO)) {

            ps.setLong(1, idUsuario);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    AdminBean admin = new AdminBean();
                    admin.setIdAdmin(rs.getLong("ID_ADMIN"));
                    admin.setNombre(rs.getString("CARGO"));
                    admin.setApellido("");

                    UsuarioBean usuario = new UsuarioBean();
                    usuario.setIdUsuario(rs.getLong("ID_USUARIO"));
                    usuario.setCorreo(rs.getString("CORREO"));
                    usuario.setActivo(rs.getInt("ACTIVO"));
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