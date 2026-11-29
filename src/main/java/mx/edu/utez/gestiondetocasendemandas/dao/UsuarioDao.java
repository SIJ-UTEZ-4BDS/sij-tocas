package mx.edu.utez.gestiondetocasendemandas.dao;

import mx.edu.utez.gestiondetocasendemandas.model.UsuarioBean;
import mx.edu.utez.gestiondetocasendemandas.util.Conexion;

import java.sql.*;

public class UsuarioDao {
    private static final String SQL_INSERT =
            "INSERT INTO USUARIOS (CORREO, CONTRASENA_HASH, ID_ROL, ACTIVO, NOMBRE_COMPLETO) " +
                    "VALUES (?, ?, COALESCE(?, (SELECT ID_ROL FROM ROLES WHERE NOMBRE = 'MAGISTRADO')), ?, ?)";

    private static final String SQL_ACTUALIZAR_DATOS =
            "UPDATE USUARIOS SET NOMBRE_COMPLETO = ?, CORREO = ? WHERE ID_USUARIO = ?";

    private static final String SQL_CAMBIAR_ESTADO =
            "UPDATE USUARIOS SET ACTIVO = ? WHERE ID_USUARIO = ?";

    public long guardar(UsuarioBean usr) {
        try (Connection con = Conexion.getConexion();
             PreparedStatement prs = con.prepareStatement(SQL_INSERT, new String[]{"ID_USUARIO"})) {

            prs.setString(1, usr.getCorreo());
            prs.setString(2, usr.getContra());
            prs.setObject(3, usr.getIdRol());
            prs.setInt(4, usr.getActivo()); // int directo desde UsuarioBean
            prs.setString(5, usr.getNombreCompleto());

            if (prs.executeUpdate() > 0) {
                try (ResultSet rs = prs.getGeneratedKeys()) {
                    if (rs.next()) {
                        return rs.getLong(1);
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public boolean actualizarDatosUsuario(Long idUsuario, String nombreCompleto, String email) {
        try (Connection con = Conexion.getConexion();
             PreparedStatement prs = con.prepareStatement(SQL_ACTUALIZAR_DATOS)) {

            prs.setString(1, nombreCompleto);
            prs.setString(2, email);
            prs.setLong(3, idUsuario);
            return prs.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean cambiarEstado(Long idUsuario, int activo) {
        try (Connection con = Conexion.getConexion();
             PreparedStatement prs = con.prepareStatement(SQL_CAMBIAR_ESTADO)) {

            prs.setInt(1, activo);
            prs.setLong(2, idUsuario);
            return prs.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}