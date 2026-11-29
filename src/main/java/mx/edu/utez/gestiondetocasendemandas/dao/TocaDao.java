package mx.edu.utez.gestiondetocasendemandas.dao;

import mx.edu.utez.gestiondetocasendemandas.model.dto.DetalleTocaDto;
import mx.edu.utez.gestiondetocasendemandas.model.dto.ListaTocasDto;
import mx.edu.utez.gestiondetocasendemandas.model.dto.ListarTocasPorHorarioDto;
import mx.edu.utez.gestiondetocasendemandas.model.sistemaTocas.TocaBean;
import mx.edu.utez.gestiondetocasendemandas.util.Conexion;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.LocalTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;

public class TocaDao {

    private static final String SQL_CONTAR_TOCAS = "SELECT COUNT(*) FROM TOCAS";

    private static final String SQL_CONTAR_ESTADO = "SELECT COUNT(*) FROM TOCAS WHERE LOWER(ESTADO) = ?";

    private static final String SQL_CONTAR_PROXIMAS_FECHAS =
            "SELECT COUNT(*) FROM TOCAS " +
                    "WHERE ID_MAGISTRADO = ? AND LOWER(ESTADO) = 'programada' " +
                    "  AND TRUNC(FECHA_AUDIENCIA) IN (TRUNC(SYSDATE), TRUNC(SYSDATE) + 1)";

    private static final String SQL_CONTAR_RECIBIDAS_POR_MES =
            "SELECT COUNT(*) FROM TOCAS " +
                    "WHERE ID_MAGISTRADO = ? " +
                    "  AND EXTRACT(MONTH FROM FECHA_RECIBIDA) = EXTRACT(MONTH FROM SYSDATE) " +
                    "  AND EXTRACT(YEAR FROM FECHA_RECIBIDA) = EXTRACT(YEAR FROM SYSDATE)";

    private static final String SQL_CONTAR_RESUELTOS_POR_MES =
            "SELECT COUNT(*) FROM TOCAS " +
                    "WHERE ID_MAGISTRADO = ? AND LOWER(ESTADO) = 'resuelto' " +
                    "  AND EXTRACT(MONTH FROM FECHA_RECIBIDA) = EXTRACT(MONTH FROM SYSDATE) " +
                    "  AND EXTRACT(YEAR FROM FECHA_RECIBIDA) = EXTRACT(YEAR FROM SYSDATE)";

    private static final String SQL_LISTAR_TOCAS =
            "SELECT t.ID_TOCA, ('TOCA-' || t.ID_TOCA) AS FOLIO_TOCA, t.FECHA_RECIBIDA, t.FECHA_AUDIENCIA, " +
                    "       t.HORARIO, t.ESTADO, 'Sala Asignada' AS NOMBRE_SALA, 'General' AS NOMBRE_MATERIA " +
                    "FROM TOCAS t " +
                    "INNER JOIN MAGISTRADOS mag ON t.ID_MAGISTRADO = mag.ID_MAGISTRADO " +
                    "WHERE t.ID_MAGISTRADO = ? " +
                    "ORDER BY t.FECHA_RECIBIDA DESC";

    private static final String SQL_LISTAR_AUDIENCIA_HOY =
            "SELECT t.ID_TOCA, ('TOCA-' || t.ID_TOCA) AS FOLIO_TOCA, t.FECHA_AUDIENCIA, t.HORARIO, " +
                    "       'Presencial' AS MODALIDAD, 'Sala Asignada' AS NOMBRE_SALA " +
                    "FROM TOCAS t " +
                    "INNER JOIN MAGISTRADOS mag ON t.ID_MAGISTRADO = mag.ID_MAGISTRADO " +
                    "WHERE t.ID_MAGISTRADO = ? " +
                    "  AND LOWER(t.ESTADO) = 'programada' " +
                    "  AND TRUNC(t.FECHA_AUDIENCIA) = TRUNC(SYSDATE) " +
                    "ORDER BY t.HORARIO ASC";

    private static final String SQL_LISTAR_TOCAS_FILTRAR =
            "SELECT t.ID_TOCA, ('TOCA-' || t.ID_TOCA) AS FOLIO_TOCA, t.FECHA_RECIBIDA, t.FECHA_AUDIENCIA, " +
                    "       t.HORARIO, t.ESTADO, m.NOMBRE_MATERIA, j.NOMBRE_JUZGADO AS ORGANO_ORIGEN " +
                    "FROM TOCAS t " +
                    "INNER JOIN EXPEDIENTES e ON t.ID_EXPEDIENTE = e.ID_EXPEDIENTE " +
                    "INNER JOIN OFICIALIA_REGISTROS o ON e.ID_DEMANDA = o.ID_REGISTRO " +
                    "INNER JOIN JUZGADOS j ON o.ID_JUZGADO = j.ID_JUZGADO " +
                    "INNER JOIN MATERIAS m ON o.ID_MATERIA = m.ID_MATERIA " +
                    "WHERE t.ID_MAGISTRADO = ? " +
                    "  AND (? IS NULL OR ('TOCA-' || t.ID_TOCA) LIKE ? OR j.NOMBRE_JUZGADO LIKE ?) " +
                    "  AND (? IS NULL OR LOWER(t.ESTADO) = ?) " +
                    "  AND (? = 0 OR EXTRACT(MONTH FROM t.FECHA_RECIBIDA) = ?) " +
                    "  AND (? = 0 OR EXTRACT(YEAR FROM t.FECHA_RECIBIDA) = ?) " +
                    "ORDER BY t.FECHA_RECIBIDA DESC";

    private static final String SQL_DETALLE_TOCA =
            "SELECT t.ID_TOCA, t.ID_EXPEDIENTE, ('TOCA-' || t.ID_TOCA) AS FOLIO_TOCA, t.ESTADO, " +
                    "       t.FECHA_RECIBIDA, t.FECHA_AUDIENCIA, t.HORARIO, 'Presencial' AS MODALIDAD, " +
                    "       e.NUMERO_EXPEDIENTE, e.FECHA_APERTURA, " +
                    "       o.DESCRIPCION_HECHOS AS SINTESIS, " +
                    "       m.NOMBRE_MATERIA, j.NOMBRE_JUZGADO AS ORGANO_ORIGEN, " +
                    "       'Sala Asignada' AS NOMBRE_SALA, 'Distrito Judicial' AS NOMBRE_DISTRITO, " +
                    "       (mag.NOMBRE || ' ' || mag.APELLIDO) AS NOMBRE_MAGISTRADO " +
                    "FROM TOCAS t " +
                    "INNER JOIN EXPEDIENTES e ON t.ID_EXPEDIENTE = e.ID_EXPEDIENTE " +
                    "INNER JOIN OFICIALIA_REGISTROS o ON e.ID_DEMANDA = o.ID_REGISTRO " +
                    "INNER JOIN JUZGADOS j ON o.ID_JUZGADO = j.ID_JUZGADO " +
                    "INNER JOIN MATERIAS m ON o.ID_MATERIA = m.ID_MATERIA " +
                    "INNER JOIN MAGISTRADOS mag ON t.ID_MAGISTRADO = mag.ID_MAGISTRADO " +
                    "WHERE t.ID_TOCA = ?";

    private static final String SQL_CAMBIAR_ESTADO_TOCA =
            "UPDATE TOCAS SET ESTADO = ? WHERE ID_TOCA = ?";

    private static final String SQL_ASIGNAR_AUDIENCIA_TOCA =
            "UPDATE TOCAS SET FECHA_AUDIENCIA = ?, HORARIO = ?, ESTADO = 'programada' WHERE ID_TOCA = ?";

    private LocalTime parsearHorario(String horarioStr) {
        if (horarioStr == null || horarioStr.trim().isEmpty()) {
            return null;
        }
        try {
            return LocalTime.parse(horarioStr.trim());
        } catch (Exception e) {
            return null;
        }
    }

    public boolean actualizarEstado(TocaBean toca) {
        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(SQL_CAMBIAR_ESTADO_TOCA)) {

            prs.setString(1, toca.getEstado().toLowerCase());
            prs.setLong(2, toca.getIdToca());
            return prs.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean asignarHorario(TocaBean toca) {
        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(SQL_ASIGNAR_AUDIENCIA_TOCA)) {

            prs.setDate(1, java.sql.Date.valueOf(toca.getFechaAudiencia()));
            String horaFormateada = toca.getHorario().format(DateTimeFormatter.ofPattern("HH:mm:ss"));
            prs.setString(2, horaFormateada);
            prs.setLong(3, toca.getIdToca());
            return prs.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<ListaTocasDto> listarTocas(Long idMagistrado) {
        List<ListaTocasDto> lista = new ArrayList<>();

        try (Connection conn = Conexion.getConexion();
             PreparedStatement ps = conn.prepareStatement(SQL_LISTAR_TOCAS)) {

            ps.setLong(1, idMagistrado);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    ListaTocasDto dto = new ListaTocasDto();
                    dto.setIdToca(rs.getLong("ID_TOCA"));
                    dto.setFolioToca(rs.getString("FOLIO_TOCA"));
                    if (rs.getDate("FECHA_RECIBIDA") != null) {
                        dto.setFechaRecibido(rs.getDate("FECHA_RECIBIDA").toLocalDate());
                    }
                    if (rs.getDate("FECHA_AUDIENCIA") != null) {
                        dto.setFechaAudiencia(rs.getDate("FECHA_AUDIENCIA").toLocalDate());
                    }
                    dto.setHorario(parsearHorario(rs.getString("HORARIO")));
                    dto.setEstado(rs.getString("ESTADO"));
                    dto.setNombreSala(rs.getString("NOMBRE_SALA"));
                    dto.setMateria(rs.getString("NOMBRE_MATERIA"));
                    lista.add(dto);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return lista;
    }

    public int contarTocas() {
        int total = 0;

        try (Connection conn = Conexion.getConexion();
             PreparedStatement ps = conn.prepareStatement(SQL_CONTAR_TOCAS);
             ResultSet rs = ps.executeQuery()) {

            if (rs.next()) {
                total = rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return total;
    }

    public int contarPorEstado(String estado) {
        int total = 0;

        try (Connection conn = Conexion.getConexion();
             PreparedStatement ps = conn.prepareStatement(SQL_CONTAR_ESTADO)) {

            ps.setString(1, estado.toLowerCase());

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    total = rs.getInt(1);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return total;
    }

    public int contarProximasFechas(Long idMagistrado) {
        int total = 0;

        try (Connection conn = Conexion.getConexion();
             PreparedStatement ps = conn.prepareStatement(SQL_CONTAR_PROXIMAS_FECHAS)) {

            ps.setLong(1, idMagistrado);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    total = rs.getInt(1);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return total;
    }

    public List<ListarTocasPorHorarioDto> listarAudienciasHoy(Long idMagistrado) {
        List<ListarTocasPorHorarioDto> lista = new ArrayList<>();

        try (Connection conn = Conexion.getConexion();
             PreparedStatement ps = conn.prepareStatement(SQL_LISTAR_AUDIENCIA_HOY)) {

            ps.setLong(1, idMagistrado);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    ListarTocasPorHorarioDto dto = new ListarTocasPorHorarioDto();
                    dto.setIdToca(rs.getLong("ID_TOCA"));
                    dto.setFolioToca(rs.getString("FOLIO_TOCA"));
                    if (rs.getDate("FECHA_AUDIENCIA") != null) {
                        dto.setFechaAudiencia(rs.getDate("FECHA_AUDIENCIA").toLocalDate());
                    }
                    dto.setHorario(parsearHorario(rs.getString("HORARIO")));
                    dto.setModalidad(rs.getString("MODALIDAD"));
                    dto.setNombreSala(rs.getString("NOMBRE_SALA"));
                    lista.add(dto);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return lista;
    }

    public int contarRecibidasPorMes(Long idMagistrado) {
        int total = 0;

        try (Connection conn = Conexion.getConexion();
             PreparedStatement ps = conn.prepareStatement(SQL_CONTAR_RECIBIDAS_POR_MES)) {

            ps.setLong(1, idMagistrado);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    total = rs.getInt(1);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return total;
    }

    public int contarResueltosPorMes(Long idMagistrado) {
        int total = 0;

        try (Connection conn = Conexion.getConexion();
             PreparedStatement ps = conn.prepareStatement(SQL_CONTAR_RESUELTOS_POR_MES)) {

            ps.setLong(1, idMagistrado);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    total = rs.getInt(1);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return total;
    }

    public DetalleTocaDto obtenerDetalleToca(Long idToca) {
        DetalleTocaDto dto = null;

        try (Connection conn = Conexion.getConexion();
             PreparedStatement ps = conn.prepareStatement(SQL_DETALLE_TOCA)) {

            ps.setLong(1, idToca);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    dto = new DetalleTocaDto();
                    dto.setIdToca(rs.getLong("ID_TOCA"));
                    dto.setIdExpediente(rs.getLong("ID_EXPEDIENTE"));
                    dto.setFolioToca(rs.getString("FOLIO_TOCA"));
                    dto.setEstado(rs.getString("ESTADO"));
                    if (rs.getDate("FECHA_RECIBIDA") != null) {
                        dto.setFechaRecibido(rs.getDate("FECHA_RECIBIDA").toLocalDate());
                    }
                    if (rs.getDate("FECHA_AUDIENCIA") != null) {
                        dto.setFechaAudiencia(rs.getDate("FECHA_AUDIENCIA").toLocalDate());
                    }
                    dto.setHorario(parsearHorario(rs.getString("HORARIO")));
                    dto.setModalidad(rs.getString("MODALIDAD"));
                    dto.setNumeroExpediente(rs.getString("NUMERO_EXPEDIENTE"));
                    if (rs.getDate("FECHA_APERTURA") != null) {
                        dto.setFechaApertura(rs.getDate("FECHA_APERTURA").toLocalDate());
                    }
                    dto.setSintesis(rs.getString("SINTESIS"));
                    dto.setMateria(rs.getString("NOMBRE_MATERIA"));
                    dto.setOrganoDeOrigen(rs.getString("ORGANO_ORIGEN"));
                    dto.setNombreSala(rs.getString("NOMBRE_SALA"));
                    dto.setDistrito(rs.getString("NOMBRE_DISTRITO"));
                    dto.setNombreMagistrado(rs.getString("NOMBRE_MAGISTRADO"));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return dto;
    }

    public List<ListaTocasDto> buscarYFiltrar(Long idMagistrado, String texto, String estado, int mes, int anio) {
        List<ListaTocasDto> lista = new ArrayList<>();

        String textoLimpio = (texto == null || texto.trim().isEmpty()) ? null : texto.trim();
        String estadoLimpio = (estado == null || estado.trim().isEmpty() || "todos".equalsIgnoreCase(estado))
                ? null : estado.trim().toLowerCase();
        String patron = (textoLimpio != null) ? "%" + textoLimpio + "%" : null;

        try (Connection conn = Conexion.getConexion();
             PreparedStatement ps = conn.prepareStatement(SQL_LISTAR_TOCAS_FILTRAR)) {

            ps.setLong(1, idMagistrado);
            ps.setString(2, textoLimpio);
            ps.setString(3, patron);
            ps.setString(4, patron);
            ps.setString(5, estadoLimpio);
            ps.setString(6, estadoLimpio);
            ps.setInt(7, mes);
            ps.setInt(8, mes);
            ps.setInt(9, anio);
            ps.setInt(10, anio);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    ListaTocasDto dto = new ListaTocasDto();
                    dto.setIdToca(rs.getLong("ID_TOCA"));
                    dto.setFolioToca(rs.getString("FOLIO_TOCA"));
                    if (rs.getDate("FECHA_RECIBIDA") != null) {
                        dto.setFechaRecibido(rs.getDate("FECHA_RECIBIDA").toLocalDate());
                    }
                    dto.setEstado(rs.getString("ESTADO"));
                    dto.setMateria(rs.getString("NOMBRE_MATERIA"));
                    dto.setOrganoDeOrigen(rs.getString("ORGANO_ORIGEN"));
                    if (rs.getDate("FECHA_AUDIENCIA") != null) {
                        dto.setFechaAudiencia(rs.getDate("FECHA_AUDIENCIA").toLocalDate());
                    }
                    dto.setHorario(parsearHorario(rs.getString("HORARIO")));
                    lista.add(dto);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return lista;
    }
}