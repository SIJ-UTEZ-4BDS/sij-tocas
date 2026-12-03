package mx.edu.utez.gestiondetocasendemandas.dao;

import mx.edu.utez.gestiondetocasendemandas.model.dto.DetalleTocaDto;
import mx.edu.utez.gestiondetocasendemandas.model.dto.DetallesResolucionTocaDto;
import mx.edu.utez.gestiondetocasendemandas.model.dto.ListaTocasDto;
import mx.edu.utez.gestiondetocasendemandas.model.dto.ListarTocasPorHorarioDto;
import mx.edu.utez.gestiondetocasendemandas.model.sistemaTocas.TocaBean;
import mx.edu.utez.gestiondetocasendemandas.util.Conexion;

import java.io.StringReader;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.time.LocalDate;
import java.util.List;

public class TocaDao {

    private static final String sql_contarTocas =
            "SELECT COUNT(*) FROM TOCAS";

    private static final String sql_contar_estado =
            "SELECT COUNT(*) FROM TOCAS WHERE ESTADO = ?";

    private static final String sql_contar_proximasFechas =
            "SELECT COUNT(*) FROM TOCAS " +
                    "WHERE ID_MAGISTRADO = ? AND ESTADO = 'programada' " +
                    "  AND TRUNC(FECHA_AUDIENCIA) IN (TRUNC(SYSDATE), TRUNC(SYSDATE) + 1)";

    private static final String sql_contar_recibidasPorMes =
            "SELECT COUNT(*) FROM TOCAS " +
                    "WHERE ID_MAGISTRADO = ? " +
                    "  AND EXTRACT(MONTH FROM FECHA_RECIBIDA) = EXTRACT(MONTH FROM SYSDATE) " +
                    "  AND EXTRACT(YEAR FROM FECHA_RECIBIDA) = EXTRACT(YEAR FROM SYSDATE)";

    private static final String sql_contar_ResueltosPorMes =
            "SELECT COUNT(*) FROM TOCAS " +
                    "WHERE ID_MAGISTRADO = ? AND ESTADO = 'resuelto' " +
                    "  AND EXTRACT(MONTH FROM FECHA_RECIBIDA) = EXTRACT(MONTH FROM SYSDATE) " +
                    "  AND EXTRACT(YEAR FROM FECHA_RECIBIDA) = EXTRACT(YEAR FROM SYSDATE)";

    private static final String sql_listarTocas =
            "SELECT t.ID_TOCA, t.FOLIO_TOCA, t.FECHA_RECIBIDA, t.FECHA_AUDIENCIA, " +
                    "       t.HORARIO, t.ESTADO, s.NOMBRE_SALA, m.NOMBRE AS materia " +
                    "FROM TOCAS t " +
                    "INNER JOIN MAGISTRADOS mag ON t.ID_MAGISTRADO = mag.ID_MAGISTRADO " +
                    "LEFT JOIN SALAS s ON s.ID_MAGISTRADO = mag.ID_MAGISTRADO " +
                    "LEFT JOIN MATERIAS m ON COALESCE(s.ID_MATERIA, mag.ID_MATERIA) = m.ID_MATERIA " +
                    "WHERE t.ID_MAGISTRADO = ? " +
                    "ORDER BY t.FECHA_RECIBIDA DESC";

    private static final String sql_contar_estado_magistrado =
            "SELECT COUNT(*) FROM TOCAS WHERE ID_MAGISTRADO = ? AND ESTADO = ?";


    private static final String sql_listar_AudienciasHoyManana =
            "SELECT t.ID_TOCA, t.FOLIO_TOCA, t.FECHA_AUDIENCIA, t.HORARIO, " +
                    "       t.MODALIDAD, s.NOMBRE_SALA " +
                    "FROM TOCAS t " +
                    "INNER JOIN MAGISTRADOS mag ON t.ID_MAGISTRADO = mag.ID_MAGISTRADO " +
                    "LEFT JOIN SALAS s ON s.ID_MAGISTRADO = mag.ID_MAGISTRADO " +
                    "WHERE t.ID_MAGISTRADO = ? " +
                    "  AND t.ESTADO = 'programada' " +
                    "  AND TRUNC(t.FECHA_AUDIENCIA) IN (TRUNC(SYSDATE), TRUNC(SYSDATE) + 1) " +
                    "ORDER BY t.FECHA_AUDIENCIA ASC, t.HORARIO ASC";

    private static final String sql_listarTocas_filtrar =
            "SELECT t.ID_TOCA, t.FOLIO_TOCA, t.FECHA_RECIBIDA, t.FECHA_AUDIENCIA, " +
                    "       t.HORARIO, t.ESTADO, m.NOMBRE AS materia, j.NOMBRE AS organoDeOrigen " +
                    "FROM TOCAS t " +
                    "INNER JOIN OFICIALIA_EXPEDIENTES e ON t.ID_EXPEDIENTE = e.ID_EXPEDIENTE " +
                    "LEFT JOIN OFICIALIA_REGISTROS o ON e.ID_REGISTRO = o.ID_REGISTRO " +
                    "LEFT JOIN JUZGADOS j ON o.ID_JUZGADO = j.ID_JUZGADO " +
                    "LEFT JOIN MATERIAS m ON o.ID_MATERIA = m.ID_MATERIA " +
                    "WHERE t.ID_MAGISTRADO = ? " +
                    "  AND (? IS NULL OR LOWER(t.FOLIO_TOCA) LIKE ? OR LOWER(NVL(j.NOMBRE, '')) LIKE ?) " +
                    "  AND (? IS NULL OR t.ESTADO = ?) " +
                    "  AND (? = 0 OR EXTRACT(MONTH FROM t.FECHA_RECIBIDA) = ?) " +
                    "  AND (? = 0 OR EXTRACT(YEAR FROM t.FECHA_RECIBIDA) = ?) " +
                    "ORDER BY t.FECHA_RECIBIDA DESC";

    private static final String sql_detalleToca =
            "SELECT t.ID_TOCA, t.ID_EXPEDIENTE, t.FOLIO_TOCA, t.ESTADO, " +
                    "       t.FECHA_RECIBIDA, t.FECHA_AUDIENCIA, t.HORARIO, t.MODALIDAD, " +
                    "       e.NUMERO_EXPEDIENTE, e.FECHA_RADICACION, " +
                    "       o.DESCRIPCION_HECHOS AS sintesis, " +
                    "       m.NOMBRE AS materia, j.NOMBRE AS organoDeOrigen, " +
                    "       s.NOMBRE_SALA, COALESCE(d.NOMBRE, d.CABECERA) AS distrito, " +
                    "       u.NOMBRE_COMPLETO " +
                    "FROM TOCAS t " +
                    "INNER JOIN OFICIALIA_EXPEDIENTES e ON t.ID_EXPEDIENTE = e.ID_EXPEDIENTE " +
                    "LEFT JOIN OFICIALIA_REGISTROS o ON e.ID_REGISTRO = o.ID_REGISTRO " +
                    "LEFT JOIN JUZGADOS j ON o.ID_JUZGADO = j.ID_JUZGADO " +
                    "LEFT JOIN MAGISTRADOS mag ON t.ID_MAGISTRADO = mag.ID_MAGISTRADO " +
                    "LEFT JOIN USUARIOS u ON mag.ID_USUARIO = u.ID_USUARIO " +
                    "LEFT JOIN SALAS s ON s.ID_MAGISTRADO = mag.ID_MAGISTRADO " +
                    "LEFT JOIN DISTRITOS d ON s.ID_DISTRITO = d.ID_DISTRITO " +
                    "LEFT JOIN MATERIAS m ON COALESCE(o.ID_MATERIA, s.ID_MATERIA, mag.ID_MATERIA) = m.ID_MATERIA " +
                    "WHERE t.ID_TOCA = ?";

    private static final String sql_existe_documentoResolucion =
            "SELECT COUNT(*) FROM DOCUMENTOS_TOCA WHERE ID_TOCA = ?";

    private static final String sql_cambiarEstado_Toca =
            "UPDATE TOCAS SET ESTADO = ? WHERE ID_TOCA = ? AND ESTADO <> 'resuelto'";

    private static final String sql_asignarAudiencia_Toca =
            "UPDATE TOCAS SET FECHA_AUDIENCIA = ?, HORARIO = ?, MODALIDAD = ?, ESTADO = 'programada' " +
                    "WHERE ID_TOCA = ? AND ESTADO <> 'resuelto'";

    private static final String sql_liberarAudienciasVencidas =
            "UPDATE TOCAS " +
                    "SET ESTADO = 'porProgramar', " +
                    "    FECHA_AUDIENCIA = NULL, " +
                    "    HORARIO = NULL, " +
                    "    MODALIDAD = NULL " +
                    "WHERE ID_MAGISTRADO = ? " +
                    "  AND ESTADO = 'programada' " +
                    "  AND TRUNC(FECHA_AUDIENCIA) < TRUNC(SYSDATE)";
    private static final String sql_listar_AudienciasSemana =
            "SELECT t.ID_TOCA, t.FOLIO_TOCA, t.FECHA_AUDIENCIA, t.HORARIO, " +
                    "       t.MODALIDAD, s.NOMBRE_SALA, d.CABECERA AS ubicacion " +
                    "FROM TOCAS t " +
                    "INNER JOIN MAGISTRADOS mag ON t.ID_MAGISTRADO = mag.ID_MAGISTRADO " +
                    "LEFT JOIN SALAS s ON s.ID_MAGISTRADO = mag.ID_MAGISTRADO " +
                    "LEFT JOIN DISTRITOS d ON s.ID_DISTRITO = d.ID_DISTRITO " +
                    "WHERE t.ID_MAGISTRADO = ? " +
                    "  AND t.ESTADO = 'programada' " +
                    "  AND TRUNC(t.FECHA_AUDIENCIA) BETWEEN ? AND ? " +
                    "ORDER BY t.FECHA_AUDIENCIA ASC, t.HORARIO ASC";
    private static final String sql_crear_detalleResolucionToca =
            "INSERT INTO DOCUMENTOS_TOCA (ID_TOCA, NOMBRE_DOCUMENTO, DOCUMENTO_UNIDO) VALUES (?, ?, ?)";

    private static final String sql_detalleResolucionToca =
            "SELECT d.ID_DOCUMENTO, d.ID_TOCA, d.NOMBRE_DOCUMENTO, d.DOCUMENTO_UNIDO, d.FECHA_CREACION " +
                    "FROM DOCUMENTOS_TOCA d " +
                    "INNER JOIN TOCAS t ON d.ID_TOCA = t.ID_TOCA " +
                    "WHERE d.ID_TOCA = ? AND t.ID_MAGISTRADO = ?";

    public DetallesResolucionTocaDto buscarResolucion(Long idToca, Long idMagistrado) {
        if (idToca == null || idToca <= 0 || idMagistrado == null || idMagistrado <= 0) {
            return null;
        }

        DetallesResolucionTocaDto resolucion = null;

        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(sql_detalleResolucionToca)) {

            prs.setLong(1, idToca);
            prs.setLong(2, idMagistrado);

            try (ResultSet rs = prs.executeQuery()) {
                if (rs.next()) {
                    resolucion = new DetallesResolucionTocaDto();
                    resolucion.setIdResolucion(rs.getLong("ID_DOCUMENTO"));
                    resolucion.setIdToca(rs.getLong("ID_TOCA"));
                    resolucion.setNombreDoc(rs.getString("NOMBRE_DOCUMENTO"));
                    resolucion.setDocumentoUnido(rs.getString("DOCUMENTO_UNIDO"));
                    if (rs.getTimestamp("FECHA_CREACION") != null) {
                        resolucion.setFechaCierre(rs.getTimestamp("FECHA_CREACION").toLocalDateTime().toLocalDate());
                    }
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Error al consultar la resolución del toca", e);
        }

        return resolucion;
    }

    public boolean crearDocumentoResolucion(DetallesResolucionTocaDto resolucion) {
        if (resolucion == null || resolucion.getIdToca() == null || resolucion.getIdToca() <= 0) {
            return false;
        }

        String nombreDoc = (resolucion.getNombreDoc() != null && !resolucion.getNombreDoc().isBlank())
                ? resolucion.getNombreDoc().trim()
                : ("Resolucion_Toca_" + resolucion.getIdToca());

        String contenido = resolucion.getDocumentoUnido() != null ? resolucion.getDocumentoUnido() : "";

        try (Connection conexion = Conexion.getConexion()) {
            try (PreparedStatement checkPs = conexion.prepareStatement(sql_existe_documentoResolucion)) {
                checkPs.setLong(1, resolucion.getIdToca());
                try (ResultSet rs = checkPs.executeQuery()) {
                    if (rs.next() && rs.getInt(1) > 0) {
                        return false;
                    }
                }
            }

            try (PreparedStatement prs = conexion.prepareStatement(sql_crear_detalleResolucionToca)) {
                prs.setLong(1, resolucion.getIdToca());
                prs.setString(2, nombreDoc);
                prs.setCharacterStream(3, new StringReader(contenido));
                return prs.executeUpdate() > 0;
            }

        } catch (SQLException e) {
            throw new RuntimeException("Error al guardar el documento de resolución del toca", e);
        }
    }

    public List<ListarTocasPorHorarioDto> listarAudienciasPorSemana(Long idMagistrado, LocalDate inicio, LocalDate fin) {
        List<ListarTocasPorHorarioDto> lista = new ArrayList<>();

        try (Connection conn = Conexion.getConexion();
             PreparedStatement ps = conn.prepareStatement(sql_listar_AudienciasSemana)) {

            ps.setLong(1, idMagistrado);
            ps.setDate(2, java.sql.Date.valueOf(inicio));
            ps.setDate(3, java.sql.Date.valueOf(fin));

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    ListarTocasPorHorarioDto dto = new ListarTocasPorHorarioDto();
                    dto.setIdToca(rs.getLong("ID_TOCA"));
                    dto.setFolioToca(rs.getString("FOLIO_TOCA"));
                    if (rs.getDate("FECHA_AUDIENCIA") != null) {
                        dto.setFechaAudiencia(rs.getDate("FECHA_AUDIENCIA").toLocalDate());
                    }
                    String horarioStr = rs.getString("HORARIO");
                    if (horarioStr != null && !horarioStr.isBlank()) {
                        dto.setHorario(java.time.LocalTime.parse(horarioStr.trim()));
                    }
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

    public int liberarAudienciasVencidas(Long idMagistrado) {
        try (Connection conn = Conexion.getConexion();
             PreparedStatement ps = conn.prepareStatement(sql_liberarAudienciasVencidas)) {

            ps.setLong(1, idMagistrado);
            return ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
            return 0;
        }
    }
    public int contarPorEstadoYMagistrado(Long idMagistrado, String estado) {
        int total = 0;
        try (Connection conn = Conexion.getConexion();
             PreparedStatement ps = conn.prepareStatement(sql_contar_estado_magistrado)) {

            ps.setLong(1, idMagistrado);
            ps.setString(2, estado.trim());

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

    public List<ListarTocasPorHorarioDto> listarAudienciasHoyManana(Long idMagistrado) {
        List<ListarTocasPorHorarioDto> lista = new ArrayList<>();

        try (Connection conn = Conexion.getConexion();
             PreparedStatement ps = conn.prepareStatement(sql_listar_AudienciasHoyManana)) {

            ps.setLong(1, idMagistrado);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    ListarTocasPorHorarioDto dto = new ListarTocasPorHorarioDto();
                    dto.setIdToca(rs.getLong("ID_TOCA"));
                    dto.setFolioToca(rs.getString("FOLIO_TOCA"));
                    if (rs.getDate("FECHA_AUDIENCIA") != null) {
                        dto.setFechaAudiencia(rs.getDate("FECHA_AUDIENCIA").toLocalDate());
                    }
                    String horarioStr = rs.getString("HORARIO");
                    if (horarioStr != null && !horarioStr.isBlank()) {
                        dto.setHorario(java.time.LocalTime.parse(horarioStr.trim()));
                    }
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

    public boolean actualizarEstado(TocaBean toca) {
        if (toca == null || toca.getIdToca() == null || toca.getEstado() == null) {
            return false;
        }
        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(sql_cambiarEstado_Toca)) {

            prs.setString(1, toca.getEstado().trim());
            prs.setLong(2, toca.getIdToca());
            return prs.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean asignarHorario(TocaBean toca) {
        if (toca == null || toca.getIdToca() == null) {
            return false;
        }
        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(sql_asignarAudiencia_Toca)) {

            prs.setDate(1, java.sql.Date.valueOf(toca.getFechaAudiencia()));
            prs.setString(2, toca.getHorario().toString()); // Guarda HH:mm o HH:mm:ss en VARCHAR2(8)
            prs.setString(3, toca.getModalidad().trim());
            prs.setLong(4, toca.getIdToca());
            return prs.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }


    public List<ListaTocasDto> listarTocas(Long idMagistrado) {
        List<ListaTocasDto> lista = new ArrayList<>();

        try (Connection conn = Conexion.getConexion();
             PreparedStatement ps = conn.prepareStatement(sql_listarTocas)) {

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
                    String horarioStr = rs.getString("HORARIO");
                    if (horarioStr != null && !horarioStr.isBlank()) {
                        dto.setHorario(java.time.LocalTime.parse(horarioStr.trim()));
                    }
                    dto.setEstado(rs.getString("ESTADO"));
                    dto.setNombreSala(rs.getString("NOMBRE_SALA"));
                    dto.setMateria(rs.getString("materia"));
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
             PreparedStatement ps = conn.prepareStatement(sql_contarTocas);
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
             PreparedStatement ps = conn.prepareStatement(sql_contar_estado)) {

            ps.setString(1, estado.trim());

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
             PreparedStatement ps = conn.prepareStatement(sql_contar_proximasFechas)) {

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


    public int contarRecibidasPorMes(Long idMagistrado) {
        int total = 0;

        try (Connection conn = Conexion.getConexion();
             PreparedStatement ps = conn.prepareStatement(sql_contar_recibidasPorMes)) {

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
             PreparedStatement ps = conn.prepareStatement(sql_contar_ResueltosPorMes)) {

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
             PreparedStatement ps = conn.prepareStatement(sql_detalleToca)) {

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
                    String horarioStr = rs.getString("HORARIO");
                    if (horarioStr != null && !horarioStr.isBlank()) {
                        dto.setHorario(java.time.LocalTime.parse(horarioStr.trim()));
                    }
                    dto.setModalidad(rs.getString("MODALIDAD"));
                    dto.setNumeroExpediente(rs.getString("NUMERO_EXPEDIENTE"));
                    if (rs.getTimestamp("FECHA_RADICACION") != null) {
                        dto.setFechaApertura(rs.getTimestamp("FECHA_RADICACION").toLocalDateTime().toLocalDate());
                    }
                    dto.setSintesis(rs.getString("sintesis"));
                    dto.setMateria(rs.getString("materia"));
                    dto.setOrganoDeOrigen(rs.getString("organoDeOrigen"));
                    dto.setNombreSala(rs.getString("NOMBRE_SALA"));
                    dto.setDistrito(rs.getString("distrito"));
                    dto.setNombreMagistrado(rs.getString("NOMBRE_COMPLETO"));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return dto;
    }

    public List<ListaTocasDto> buscarYFiltrar(Long idMagistrado, String texto, String estado, int mes, int anio) {
        List<ListaTocasDto> lista = new ArrayList<>();

        String textoLimpio = (texto != null && !texto.trim().isEmpty()) ? texto.trim().toLowerCase() : null;
        String estadoLimpio = (estado != null && !estado.trim().isEmpty() && !"todos".equalsIgnoreCase(estado.trim()))
                ? estado.trim() : null;
        String patron = (textoLimpio != null) ? "%" + textoLimpio + "%" : null;

        try (Connection conn = Conexion.getConexion();
             PreparedStatement ps = conn.prepareStatement(sql_listarTocas_filtrar)) {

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
                    dto.setMateria(rs.getString("materia"));
                    dto.setOrganoDeOrigen(rs.getString("organoDeOrigen"));
                    if (rs.getDate("FECHA_AUDIENCIA") != null) {
                        dto.setFechaAudiencia(rs.getDate("FECHA_AUDIENCIA").toLocalDate());
                    }
                    String horarioStr = rs.getString("HORARIO");
                    if (horarioStr != null && !horarioStr.isBlank()) {
                        dto.setHorario(java.time.LocalTime.parse(horarioStr.trim()));
                    }
                    lista.add(dto);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return lista;
    }
}