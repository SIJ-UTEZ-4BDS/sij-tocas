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

    private static final String SQL_LISTAR_PONENCIAS =
            "SELECT p.ID_PONENCIA, p.ID_TOCA, p.DESCRIPCION_PONENCIA, " +
                    "       ('Ponencia #' || p.ID_PONENCIA) AS NOMBRE_PONENCIA, " +
                    "       SYSDATE AS FECHA_MOD, " +
                    "       'activa' AS ESTADO, " +
                    "       ('TOCA-' || t.ID_TOCA) AS FOLIO_TOCA, " +
                    "       t.ESTADO AS ESTADO_TOCA " +
                    "FROM PONENCIAS p " +
                    "INNER JOIN TOCAS t ON p.ID_TOCA = t.ID_TOCA " +
                    "WHERE t.ID_MAGISTRADO = ? AND p.ID_TOCA = ? " +
                    "ORDER BY p.ID_PONENCIA DESC";

    private static final String SQL_INFO_PONENCIA =
            "SELECT p.ID_PONENCIA, p.ID_TOCA, p.DESCRIPCION_PONENCIA, " +
                    "       ('Ponencia #' || p.ID_PONENCIA) AS NOMBRE_PONENCIA, " +
                    "       SYSDATE AS FECHA_MOD, " +
                    "       'activa' AS ESTADO, " +
                    "       ('TOCA-' || t.ID_TOCA) AS FOLIO_TOCA, " +
                    "       t.ESTADO AS ESTADO_TOCA " +
                    "FROM PONENCIAS p " +
                    "INNER JOIN TOCAS t ON p.ID_TOCA = t.ID_TOCA " +
                    "WHERE t.ID_MAGISTRADO = ? AND p.ID_PONENCIA = ?";

    private static final String SQL_CREAR_PONENCIA =
            "INSERT INTO PONENCIAS (ID_TOCA, DESCRIPCION_PONENCIA) VALUES (?, ?)";

    private static final String SQL_EDITAR_PONENCIA =
            "UPDATE PONENCIAS p " +
                    "SET p.DESCRIPCION_PONENCIA = ? " +
                    "WHERE p.ID_PONENCIA = ? " +
                    "  AND EXISTS (SELECT 1 FROM TOCAS t WHERE t.ID_TOCA = p.ID_TOCA AND t.ID_MAGISTRADO = ?)";

    private static final String SQL_EXISTE_PONENCIA_POR_TOCA =
            "SELECT COUNT(*) FROM PONENCIAS WHERE ID_TOCA = ?";

    public List<ListaPonenciaDto> listarPonencias(Long idMagistrado, Long idToca) {
        List<ListaPonenciaDto> lista = new ArrayList<>();

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(SQL_LISTAR_PONENCIAS)) {

            prs.setLong(1, idMagistrado);
            prs.setLong(2, idToca);

            try (ResultSet rs = prs.executeQuery()) {
                while (rs.next()) {
                    ListaPonenciaDto dto = new ListaPonenciaDto();
                    dto.setId(rs.getLong("ID_PONENCIA"));
                    dto.setIdToca(rs.getLong("ID_TOCA"));
                    dto.setNombrePonencia(rs.getString("NOMBRE_PONENCIA"));
                    dto.setTexto(rs.getString("DESCRIPCION_PONENCIA"));
                    if (rs.getDate("FECHA_MOD") != null) {
                        dto.setFechaMod(rs.getDate("FECHA_MOD").toLocalDate());
                    }
                    dto.setEstado(rs.getString("ESTADO"));
                    dto.setFolioToca(rs.getString("FOLIO_TOCA"));
                    dto.setEstadoToca(rs.getString("ESTADO_TOCA"));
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
             PreparedStatement prs = conexion.prepareStatement(SQL_INFO_PONENCIA)) {

            prs.setLong(1, idMagistrado);
            prs.setLong(2, idPonencia);

            try (ResultSet rs = prs.executeQuery()) {
                if (rs.next()) {
                    dto = new ListaPonenciaDto();
                    dto.setId(rs.getLong("ID_PONENCIA"));
                    dto.setIdToca(rs.getLong("ID_TOCA"));
                    dto.setNombrePonencia(rs.getString("NOMBRE_PONENCIA"));
                    dto.setTexto(rs.getString("DESCRIPCION_PONENCIA"));
                    if (rs.getDate("FECHA_MOD") != null) {
                        dto.setFechaMod(rs.getDate("FECHA_MOD").toLocalDate());
                    }
                    dto.setEstado(rs.getString("ESTADO"));
                    dto.setFolioToca(rs.getString("FOLIO_TOCA"));
                    dto.setEstadoToca(rs.getString("ESTADO_TOCA"));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return dto;
    }

    public boolean crearPonencia(PonenciaBean ponencia) {
        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(SQL_CREAR_PONENCIA)) {

            prs.setLong(1, ponencia.getIdToca());
            String contenido = ponencia.getTexto();
            if (ponencia.getNombrePonencia() != null && !ponencia.getNombrePonencia().trim().isEmpty()) {
                contenido = ponencia.getNombrePonencia().trim() + "\n\n" + (contenido != null ? contenido : "");
            }
            prs.setString(2, contenido);
            return prs.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean editarPonencia(PonenciaBean ponencia, Long idMagistrado) {
        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(SQL_EDITAR_PONENCIA)) {

            String contenido = ponencia.getTexto();
            if (ponencia.getNombrePonencia() != null && !ponencia.getNombrePonencia().trim().isEmpty()) {
                contenido = ponencia.getNombrePonencia().trim() + "\n\n" + (contenido != null ? contenido : "");
            }
            prs.setString(1, contenido);
            prs.setLong(2, ponencia.getId());
            prs.setLong(3, idMagistrado);
            return prs.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean existePonenciaParaToca(Long idToca) {
        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(SQL_EXISTE_PONENCIA_POR_TOCA)) {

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