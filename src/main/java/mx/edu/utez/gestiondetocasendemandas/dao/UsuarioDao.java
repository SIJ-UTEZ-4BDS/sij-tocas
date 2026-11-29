package mx.edu.utez.gestiondetocasendemandas.dao;

import mx.edu.utez.gestiondetocasendemandas.model.UsuarioBean;
import mx.edu.utez.gestiondetocasendemandas.util.Conexion;

import java.sql.*;

public class UsuarioDao{
    private static final String SQL_INSERT =
            "INSERT INTO USUARIOS (ID_ROL, CORREO, CONTRASENA_HASH, ACTIVO) VALUES (?, ?, ?, ?)";

    private static final String SQL_ACTUALIZAR_CORREO =
            "UPDATE USUARIOS SET CORREO = ? WHERE ID_USUARIO = ?";

    private static final String SQL_CAMBIAR_ESTADO =
            "UPDATE USUARIOS SET ACTIVO = ? WHERE ID_USUARIO = ?";

    public long guardar(UsuarioBean usr) {
        try (Connection con = Conexion.getConexion();
             PreparedStatement prs = con.prepareStatement(SQL_INSERT, new String[]{"ID_USUARIO"})) {

            prs.setLong(1, usr.getIdRol() != null ? usr.getIdRol() : 1L);
            prs.setString(2, usr.getCorreo());
            prs.setString(3, usr.getContra());
            prs.setInt(4, usr.getActivo() != null ? usr.getActivo() : 1);

            if (prs.executeUpdate() > 0) {
                try (ResultSet rs = prs.getGeneratedKeys()) {
                    if (rs.next()) {
                        long idGenerado = rs.getLong(1);
                        usr.setIdUsuario(idGenerado);
                        return idGenerado;
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public boolean actualizarCorreo(Long idUsuario, String email) {
        try (Connection con = Conexion.getConexion();
             PreparedStatement prs = con.prepareStatement(SQL_ACTUALIZAR_CORREO)) {
            prs.setString(1, email);
            prs.setLong(2, idUsuario);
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