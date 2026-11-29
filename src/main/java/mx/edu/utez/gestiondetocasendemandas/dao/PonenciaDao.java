package mx.edu.utez.gestiondetocasendemandas.dao;

import mx.edu.utez.gestiondetocasendemandas.model.dto.ListaPonenciaDto;
import mx.edu.utez.gestiondetocasendemandas.model.sistemaTocas.PonenciaBean;
import mx.edu.utez.gestiondetocasendemandas.util.Conexion;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class PonenciaDao {
    private static final String sql_listarPonencias =
            "SELECT p.*, t.nombre AS folioToca, t.estado AS estadoToca " +
                    "FROM ponencia p " +
                    "INNER JOIN toca t ON p.idToca = t.idToca " +
                    "WHERE t.idMagistrado = ? AND p.idToca = ? " +
                    "ORDER BY p.fechaMod DESC, p.id DESC";

    private static final String sql_infoPonencia =
            "SELECT p.*, t.nombre AS folioToca, t.estado AS estadoToca " +
                    "FROM ponencia p " +
                    "INNER JOIN toca t ON p.idToca = t.idToca " +
                    " WHERE t.idMagistrado = ? AND p.id = ?";

    private static final String sql_crearPonencia =
            "INSERT INTO ponencia (idToca, nombrePonencia, texto, fechaMod, estado) " +
                    "VALUES (?, ?, ?, CURDATE(), 'activa')";

    private static final String sql_editarPonencia =
            "UPDATE ponencia p " +
                    "INNER JOIN toca t ON p.idToca = t.idToca " +
                    "SET p.nombrePonencia = ?, p.texto = ?, p.fechaMod = CURDATE(), p.estado = ? " +
                    " WHERE p.id = ? AND t.idMagistrado = ?";

    private static final String sql_existePonenciaPorToca =
            "SELECT COUNT(*) FROM ponencia WHERE idToca = ?";


    public List<ListaPonenciaDto> listarPonencias(Long idMagistrado, Long idToca) {
        List<ListaPonenciaDto> lista = new ArrayList<>();

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(sql_listarPonencias)) {

            prs.setLong(1, idMagistrado);
            prs.setLong(2, idToca);

            try (ResultSet rs = prs.executeQuery()) {
                while (rs.next()) {
                    ListaPonenciaDto dto = new ListaPonenciaDto();
                    dto.setId(rs.getLong("id"));
                    dto.setIdToca(rs.getLong("idToca"));
                    dto.setNombrePonencia(rs.getString("nombrePonencia"));
                    dto.setTexto(rs.getString("texto"));
                    if (rs.getDate("fechaMod") != null) {
                        dto.setFechaMod(rs.getDate("fechaMod").toLocalDate());
                    }
                    dto.setEstado(rs.getString("estado"));
                    dto.setFolioToca(rs.getString("folioToca"));
                    dto.setEstadoToca(rs.getString("estadoToca"));
                    lista.add(dto);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return lista;
    }

    public ListaPonenciaDto obtenerInfoPonencia(Long idMagistrado, Long idPonencia) {
        ListaPonenciaDto dto = null;

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(sql_infoPonencia)) {

            prs.setLong(1, idMagistrado);
            prs.setLong(2, idPonencia);

            try (ResultSet rs = prs.executeQuery()) {
                if (rs.next()) {
                    dto = new ListaPonenciaDto();
                    dto.setId(rs.getLong("id"));
                    dto.setIdToca(rs.getLong("idToca"));
                    dto.setNombrePonencia(rs.getString("nombrePonencia"));
                    dto.setTexto(rs.getString("texto"));
                    if (rs.getDate("fechaMod") != null) {
                        dto.setFechaMod(rs.getDate("fechaMod").toLocalDate());
                    }
                    dto.setEstado(rs.getString("estado"));
                    dto.setFolioToca(rs.getString("folioToca"));
                    dto.setEstadoToca(rs.getString("estadoToca"));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return dto;
    }

    public boolean crearPonencia(PonenciaBean ponencia) {
        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(sql_crearPonencia)) {

            prs.setLong(1, ponencia.getIdToca());
            prs.setString(2, ponencia.getNombrePonencia());
            prs.setString(3, ponencia.getTexto());
            return prs.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean editarPonencia(PonenciaBean ponencia, Long idMagistrado) {
        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(sql_editarPonencia)) {

            prs.setString(1, ponencia.getNombrePonencia());
            prs.setString(2, ponencia.getTexto());
            prs.setString(3, ponencia.getEstado().toLowerCase());
            prs.setLong(4, ponencia.getId());
            prs.setLong(5, idMagistrado);
            return prs.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean existePonenciaParaToca(Long idToca) {
        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(sql_existePonenciaPorToca)) {

            prs.setLong(1, idToca);
            try (ResultSet rs = prs.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1) > 0;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
}
