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
import java.util.ArrayList;
import java.util.List;

public class TocaDao {

    private static final String sql_contarTocas = "SELECT COUNT(*) FROM tocas";
    private static final String sql_contar_estado = "SELECT COUNT(*) FROM tocas WHERE estado=?";
    private static final String sql_contar_proximasFechas = "SELECT COUNT(*) FROM toca " +
            "WHERE idMagistrado = ? AND estado = 'programada' " +
            "  AND fechaAudiencia IN (CURDATE(), DATE_ADD(CURDATE(), INTERVAL 1 DAY))";
    private static final String sql_contar_recibidasPorMes = "SELECT COUNT(*) FROM toca " +
            "WHERE idMagistrado = ? " +
            "  AND MONTH(fechaRecibido) = MONTH(CURDATE()) " +
            "  AND YEAR(fechaRecibido) = YEAR(CURDATE())";
    private static final String sql_contar_ResueltosPorMes = "SELECT COUNT(*) FROM toca " +
            "WHERE idMagistrado = ? AND estado= 'resuelto' " +
            "  AND MONTH(fechaRecibido) = MONTH(CURDATE()) " +
            "  AND YEAR(fechaRecibido) = YEAR(CURDATE())";


    private static final String sql_listarTocas =
            "SELECT t.idToca, t.nombre AS folioToca, t.fechaRecibido, t.fechaAudiencia, " +
                    "       t.horario, t.estado, s.nombreSala AS nombreSala, m.nombre_materia AS materia " +
                    "FROM toca t " +
                    "INNER JOIN magistrado mag ON t.idMagistrado = mag.id " +
                    "INNER JOIN sala s ON s.idMagistrado = mag.id " +
                    "INNER JOIN materia m ON s.idMateria = m.id " +
                    "WHERE t.idMagistrado = ? " +
                    "ORDER BY t.fechaRecibido DESC";

    private static final String sql_listar_AudienciaHoy =
            "SELECT t.idToca, t.nombre AS folioToca, t.fechaAudiencia, t.horario, " +
                    "       t.modalidad, s.nombreSala AS nombreSala " +
                    "FROM toca t " +
                    "INNER JOIN magistrado mag ON t.idMagistrado = mag.id " +
                    "INNER JOIN sala s ON s.idMagistrado = mag.id " +
                    "WHERE t.idMagistrado = ? " +
                    "  AND t.estado = 'programada' " +
                    "  AND t.fechaAudiencia = CURDATE() " +
                    "ORDER BY t.horario ASC";

    private static final String sql_listarTocas_filtrar =
            "SELECT t.idToca, t.nombre AS folioToca, t.fechaRecibido, t.fechaAudiencia, " +
                    "       t.horario, t.estado, m.nombre_materia AS materia, j.nombre AS organoDeOrigen " +
                    "FROM toca t " +
                    "INNER JOIN expediente e ON t.idExpediente = e.idExpediente " +
                    "INNER JOIN oficialia_registros o ON e.idDemanda = o.id_registro " +
                    "INNER JOIN juzgado j ON o.id_juzgado = j.id_juzgado " +
                    "INNER JOIN materia m ON o.id_materia = m.id " +
                    "WHERE t.idMagistrado = ? " +
                    "  AND (? = '' OR t.nombre LIKE ? OR j.nombre LIKE ?) " +
                    "  AND (? = '' OR t.estado = ?) " +
                    "  AND (? = 0  OR MONTH(t.fechaRecibido) = ?) " +
                    "  AND (? = 0  OR YEAR(t.fechaRecibido) = ?) " +
                    "ORDER BY t.fechaRecibido DESC";

    private static final String sql_detalleToca =
            "SELECT t.idToca, t.idExpediente, t.nombre AS folioToca, t.estado, " +
                    "       t.fechaRecibido, t.fechaAudiencia, t.horario, t.modalidad, " +
                    "       e.numeroExpediente, e.fechaApertura, " +
                    "       o.descripcion_hechos AS sintesis, " +
                    "       m.nombre_materia AS materia, j.nombre AS organoDeOrigen, " +
                    "       s.nombreSala AS nombreSala, d.nombre_distrito AS distrito, " +
                    "       CONCAT(mag.nombre_magistrado, ' ', mag.apellido) AS nombreMagistrado " +
                    "FROM toca t " +
                    "INNER JOIN expediente e ON t.idExpediente = e.idExpediente " +
                    "INNER JOIN oficialia_registros o ON e.idDemanda = o.id_registro " +
                    "INNER JOIN juzgado j ON o.id_juzgado = j.id_juzgado " +
                    "INNER JOIN materia m ON o.id_materia = m.id " +
                    "INNER JOIN magistrado mag ON t.idMagistrado = mag.id " +
                    "INNER JOIN sala s ON s.idMagistrado = mag.id " +
                    "INNER JOIN distrito d ON s.idDistrito = d.id " +
                    "WHERE t.idToca = ?";

    private static final String sql_cambiarEstado_Toca = "UPDATE toca SET estado = ? WHERE idToca = ?";
    private static final String sql_asignarAudiencia_Toca = "UPDATE toca SET fechaAudiencia = ?, horario = ?, modalidad = ?, estado = 'programada' WHERE idToca = ?";

    public boolean actualizarEstado(TocaBean toca) {
        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(sql_cambiarEstado_Toca)) {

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
             PreparedStatement prs = conexion.prepareStatement(sql_asignarAudiencia_Toca)) {

            prs.setDate(1, java.sql.Date.valueOf(toca.getFechaAudiencia()));
            prs.setTime(2, java.sql.Time.valueOf(toca.getHorario()));
            prs.setString(3, toca.getModalidad());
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
                    dto.setIdToca(rs.getLong("idToca"));
                    dto.setFolioToca(rs.getString("folioToca"));
                    if (rs.getDate("fechaRecibido") != null) {
                        dto.setFechaRecibido(rs.getDate("fechaRecibido").toLocalDate());
                    }
                    if (rs.getDate("fechaAudiencia") != null) {
                        dto.setFechaAudiencia(rs.getDate("fechaAudiencia").toLocalDate());
                    }
                    if (rs.getTime("horario") != null) {
                        dto.setHorario(rs.getTime("horario").toLocalTime());
                    }
                    dto.setEstado(rs.getString("estado"));
                    dto.setNombreSala(rs.getString("nombreSala"));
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

    public List<ListarTocasPorHorarioDto> listarAudienciasHoy(Long idMagistrado) {
        List<ListarTocasPorHorarioDto> lista = new ArrayList<>();

        try (Connection conn = Conexion.getConexion();
             PreparedStatement ps = conn.prepareStatement(sql_listar_AudienciaHoy)) {

            ps.setLong(1, idMagistrado);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    ListarTocasPorHorarioDto dto = new ListarTocasPorHorarioDto();
                    dto.setIdToca(rs.getLong("idToca"));
                    dto.setFolioToca(rs.getString("folioToca"));
                    if (rs.getDate("fechaAudiencia") != null) {
                        dto.setFechaAudiencia(rs.getDate("fechaAudiencia").toLocalDate());
                    }
                    if (rs.getTime("horario") != null) {
                        dto.setHorario(rs.getTime("horario").toLocalTime());
                    }
                    dto.setModalidad(rs.getString("modalidad"));
                    dto.setNombreSala(rs.getString("nombreSala"));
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
                    dto.setIdToca(rs.getLong("idToca"));
                    dto.setIdExpediente(rs.getLong("idExpediente"));
                    dto.setFolioToca(rs.getString("folioToca"));
                    dto.setEstado(rs.getString("estado"));
                    if (rs.getDate("fechaRecibido") != null) {
                        dto.setFechaRecibido(rs.getDate("fechaRecibido").toLocalDate());
                    }
                    if (rs.getDate("fechaAudiencia") != null) {
                        dto.setFechaAudiencia(rs.getDate("fechaAudiencia").toLocalDate());
                    }
                    if (rs.getTime("horario") != null) {
                        dto.setHorario(rs.getTime("horario").toLocalTime());
                    }
                    dto.setModalidad(rs.getString("modalidad"));
                    dto.setNumeroExpediente(rs.getString("numeroExpediente"));
                    if (rs.getDate("fechaApertura") != null) {
                        dto.setFechaApertura(rs.getDate("fechaApertura").toLocalDate());
                    }
                    dto.setSintesis(rs.getString("sintesis"));
                    dto.setMateria(rs.getString("materia"));
                    dto.setOrganoDeOrigen(rs.getString("organoDeOrigen"));
                    dto.setNombreSala(rs.getString("nombreSala"));
                    dto.setDistrito(rs.getString("distrito"));
                    dto.setNombreMagistrado(rs.getString("nombreMagistrado"));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return dto;
    }

    public List<ListaTocasDto> buscarYFiltrar(Long idMagistrado, String texto, String estado, int mes, int anio) {
        List<ListaTocasDto> lista = new ArrayList<>();

        if (texto == null) texto = "";
        if (estado == null || "todos".equalsIgnoreCase(estado)) estado = "";
        String patron = "%" + texto.trim() + "%";

        try (Connection conn = Conexion.getConexion();
             PreparedStatement ps = conn.prepareStatement(sql_listarTocas_filtrar)) {

            ps.setLong(1, idMagistrado);
            ps.setString(2, texto.trim());
            ps.setString(3, patron);
            ps.setString(4, patron);
            ps.setString(5, estado.toLowerCase());
            ps.setString(6, estado.toLowerCase());
            ps.setInt(7, mes);
            ps.setInt(8, mes);
            ps.setInt(9, anio);
            ps.setInt(10, anio);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    ListaTocasDto dto = new ListaTocasDto();
                    dto.setIdToca(rs.getLong("idToca"));
                    dto.setFolioToca(rs.getString("folioToca"));
                    if (rs.getDate("fechaRecibido") != null) {
                        dto.setFechaRecibido(rs.getDate("fechaRecibido").toLocalDate());
                    }
                    dto.setEstado(rs.getString("estado"));
                    dto.setMateria(rs.getString("materia"));
                    dto.setOrganoDeOrigen(rs.getString("organoDeOrigen"));
                    if (rs.getDate("fechaAudiencia") != null) {
                        dto.setFechaAudiencia(rs.getDate("fechaAudiencia").toLocalDate());
                    }
                    if (rs.getTime("horario") != null) {
                        dto.setHorario(rs.getTime("horario").toLocalTime());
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