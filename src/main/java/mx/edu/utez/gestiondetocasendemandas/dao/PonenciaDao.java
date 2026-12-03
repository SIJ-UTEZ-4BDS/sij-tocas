package mx.edu.utez.gestiondetocasendemandas.dao;

import mx.edu.utez.gestiondetocasendemandas.model.dto.ListaPonenciaDto;
import mx.edu.utez.gestiondetocasendemandas.model.sistemaTocas.PonenciaBean;
import mx.edu.utez.gestiondetocasendemandas.util.Conexion;

import java.io.StringReader;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
public class PonenciaDao {

    private static final String sql_listarPonencias =
            "SELECT p.ID_PONENCIA, p.ID_TOCA, p.NOMBRE_PONENCIA, p.DESCRIPCION_PONENCIA, " +
                    "       p.FECHA_CREACION, p.FECHA_MOD, p.ESTADO, t.FOLIO_TOCA, t.ESTADO AS estadoToca " +
                    "FROM PONENCIAS p " +
                    "INNER JOIN TOCAS t ON p.ID_TOCA = t.ID_TOCA " +
                    "WHERE t.ID_MAGISTRADO = ? AND p.ID_TOCA = ? " +
                    "ORDER BY COALESCE(p.FECHA_MOD, p.FECHA_CREACION) DESC, p.ID_PONENCIA DESC";

    private static final String sql_infoPonencia =
            "SELECT p.ID_PONENCIA, p.ID_TOCA, p.NOMBRE_PONENCIA, p.DESCRIPCION_PONENCIA, " +
                    "       p.FECHA_CREACION, p.FECHA_MOD, p.ESTADO, t.FOLIO_TOCA, t.ESTADO AS estadoToca " +
                    "FROM PONENCIAS p " +
                    "INNER JOIN TOCAS t ON p.ID_TOCA = t.ID_TOCA " +
                    "WHERE t.ID_MAGISTRADO = ? AND p.ID_PONENCIA = ?";
    private static final String sql_crearPonencia =
            "INSERT INTO PONENCIAS (ID_TOCA, NOMBRE_PONENCIA, DESCRIPCION_PONENCIA, FECHA_MOD, ESTADO) " +
                    "VALUES (?, ?, ?, SYSDATE, ?)";

    private static final String sql_editarPonencia =
            "UPDATE PONENCIAS p " +
                    "SET p.NOMBRE_PONENCIA = ?, p.DESCRIPCION_PONENCIA = ?, p.FECHA_MOD = SYSDATE, p.ESTADO = ? " +
                    "WHERE p.ID_PONENCIA = ? " +
                    "  AND EXISTS (SELECT 1 FROM TOCAS t WHERE t.ID_TOCA = p.ID_TOCA AND t.ID_MAGISTRADO = ?)";

    private static final String sql_existePonenciaPorToca =
            "SELECT COUNT(*) FROM PONENCIAS WHERE ID_TOCA = ?";
    private static final String sql_contarPonenciasPorToca =
            "SELECT COUNT(*) FROM PONENCIAS WHERE ID_TOCA = ?";



    public int contarPonenciasPorToca(Long idToca) {
        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(sql_contarPonenciasPorToca)) {

            prs.setLong(1, idToca);
            try (ResultSet rs = prs.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public List<ListaPonenciaDto> listarPonencias(Long idMagistrado, Long idToca) {
        List<ListaPonenciaDto> lista = new ArrayList<>();

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(sql_listarPonencias)) {

            prs.setLong(1, idMagistrado);
            prs.setLong(2, idToca);

            try (ResultSet rs = prs.executeQuery()) {
                while (rs.next()) {
                    ListaPonenciaDto dto = new ListaPonenciaDto();
                    dto.setId(rs.getLong("ID_PONENCIA"));
                    dto.setIdToca(rs.getLong("ID_TOCA"));
                    dto.setNombrePonencia(rs.getString("NOMBRE_PONENCIA"));
                    dto.setTexto(rs.getString("DESCRIPCION_PONENCIA"));
                    if (rs.getTimestamp("FECHA_CREACION") != null)
                    { dto.setFechaCreacion(rs.getTimestamp("FECHA_CREACION").toLocalDateTime().toLocalDate()); }

                    if (rs.getDate("FECHA_MOD") != null) {
                        dto.setFechaMod(rs.getDate("FECHA_MOD").toLocalDate());
                    }
                    dto.setEstado(rs.getString("ESTADO"));
                    dto.setFolioToca(rs.getString("FOLIO_TOCA"));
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
                    dto.setId(rs.getLong("ID_PONENCIA"));
                    dto.setIdToca(rs.getLong("ID_TOCA"));
                    dto.setNombrePonencia(rs.getString("NOMBRE_PONENCIA"));
                    dto.setTexto(rs.getString("DESCRIPCION_PONENCIA"));
                    if (rs.getTimestamp("FECHA_CREACION") != null) {
                        dto.setFechaCreacion(rs.getTimestamp("FECHA_CREACION").toLocalDateTime().toLocalDate());
                    }
                    if (rs.getDate("FECHA_MOD") != null) {
                        dto.setFechaMod(rs.getDate("FECHA_MOD").toLocalDate());
                    }
                    dto.setEstado(rs.getString("ESTADO"));
                    dto.setFolioToca(rs.getString("FOLIO_TOCA"));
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

            String textoSeguro = ponencia.getTexto() != null ? ponencia.getTexto() : "";
            String estadoSeguro = (ponencia.getEstado() != null && !ponencia.getEstado().isBlank())
                    ? ponencia.getEstado().trim()
                    : "finalizada";

            prs.setLong(1, ponencia.getIdToca());
            prs.setString(2, ponencia.getNombrePonencia());
            prs.setCharacterStream(3, new StringReader(textoSeguro));
            prs.setString(4, estadoSeguro);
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
            prs.setString(3, ponencia.getEstado().trim()); // 'enProceso' o 'finalizada'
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