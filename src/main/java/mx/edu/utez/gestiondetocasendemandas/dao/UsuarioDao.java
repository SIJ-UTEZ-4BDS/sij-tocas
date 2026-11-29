package mx.edu.utez.gestiondetocasendemandas.dao;

import mx.edu.utez.gestiondetocasendemandas.model.UsuarioBean;
import mx.edu.utez.gestiondetocasendemandas.util.Conexion;

import java.sql.*;

public class UsuarioDao{
    private static final String SQL_INSERT =
            "INSERT INTO usuario (correo, contra, rol, estado, idSistema) VALUES (?, ?, ?, ?, ?)";

    private static final String SQL_ACTUALIZAR_CORREO =
            "UPDATE usuario SET correo = ? WHERE idUsuario = ?";

    private static final String SQL_CAMBIAR_ESTADO =
            "UPDATE usuario SET estado = ? WHERE idUsuario = ?";

    public long guardar(UsuarioBean usr) {
        try (Connection con = Conexion.getConexion();
             PreparedStatement prs = con.prepareStatement(SQL_INSERT, Statement.RETURN_GENERATED_KEYS)) {
            prs.setString(1, usr.getCorreo());
            prs.setString(2, usr.getContra());
            prs.setString(3, usr.getRol() != null ? usr.getRol() : "Magistrado");
            prs.setString(4, usr.getEstado() != null ? usr.getEstado() : "Activo");
            prs.setLong(5, usr.getIdSistema() != null ? usr.getIdSistema() : 1L);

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

    public boolean cambiarEstado(Long idUsuario, String estado) {
        try (Connection con = Conexion.getConexion();
             PreparedStatement prs = con.prepareStatement(SQL_CAMBIAR_ESTADO)) {
            prs.setString(1, estado);
            prs.setLong(2, idUsuario);
            return prs.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}