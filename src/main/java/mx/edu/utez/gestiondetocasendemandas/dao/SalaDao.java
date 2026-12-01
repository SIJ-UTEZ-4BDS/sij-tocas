package mx.edu.utez.gestiondetocasendemandas.dao;

import mx.edu.utez.gestiondetocasendemandas.model.DistritoBean;
import mx.edu.utez.gestiondetocasendemandas.model.MateriaBean;
import mx.edu.utez.gestiondetocasendemandas.model.dto.ListaSalasDto;
import mx.edu.utez.gestiondetocasendemandas.model.sistemaTocas.MagistradoBean;
import mx.edu.utez.gestiondetocasendemandas.model.sistemaTocas.SalaBean;
import mx.edu.utez.gestiondetocasendemandas.util.Conexion;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
public class SalaDao implements CrudBase<SalaBean> {

    private static final String sql_listar_o_buscar =
            "SELECT s.ID_SALA, s.NOMBRE_SALA, s.ESTADO, s.ID_MAGISTRADO, " +
                    "       d.NOMBRE AS nombreDistrito, " +
                    "       d.CABECERA AS ubicacion_texto, " +
                    "       mat.NOMBRE AS nombreMateria, " +
                    "       u.NOMBRE_COMPLETO AS nombre_magistrado " +
                    "FROM SALAS s " +
                    "INNER JOIN DISTRITOS d ON s.ID_DISTRITO = d.ID_DISTRITO " +
                    "INNER JOIN MATERIAS mat ON s.ID_MATERIA = mat.ID_MATERIA " +
                    "LEFT JOIN MAGISTRADOS m ON s.ID_MAGISTRADO = m.ID_MAGISTRADO " +
                    "LEFT JOIN USUARIOS u ON m.ID_USUARIO = u.ID_USUARIO " +
                    "WHERE LOWER(s.NOMBRE_SALA) LIKE ? " +
                    "   OR LOWER(d.NOMBRE) LIKE ? " +
                    "   OR LOWER(COALESCE(d.CABECERA, '')) LIKE ? " +
                    "   OR LOWER(mat.NOMBRE) LIKE ? " +
                    "   OR LOWER(COALESCE(u.NOMBRE_COMPLETO, 'sin magistratura asignada')) LIKE ?";

    private static final String sql_contar_todos =
            "SELECT COUNT(*) FROM SALAS";

    private static final String sql_insertar =
            "INSERT INTO SALAS (NOMBRE_SALA, ID_DISTRITO, ID_MATERIA, ESTADO) VALUES (?, ?, ?, ?)";

    private static final String sql_buscar_id =
            "SELECT ID_SALA, NOMBRE_SALA, ID_DISTRITO, ID_MATERIA, ID_MAGISTRADO, ESTADO " +
                    "FROM SALAS WHERE ID_SALA = ?";

    private static final String sql_actualizar =
            "UPDATE SALAS SET NOMBRE_SALA = ?, ID_DISTRITO = ?, ID_MATERIA = ?, ESTADO = ? WHERE ID_SALA = ?";

    private static final String sql_buscar_estado =
            "SELECT COUNT(*) FROM SALAS WHERE ESTADO = ?";

    private static final String sql_asignacion =
            "UPDATE SALAS SET ID_MAGISTRADO = ? WHERE ID_SALA = ?";

    private static final String sql_tieneMagistradoAsignado =
            "SELECT ID_MAGISTRADO FROM SALAS WHERE ID_SALA = ? AND ID_MAGISTRADO IS NOT NULL";

    private static final String sql_actualizarEstadoSala =
            "UPDATE SALAS SET ESTADO = ? WHERE ID_SALA = ?";

    private static final String sql_desasignar =
            "UPDATE SALAS SET ID_MAGISTRADO = NULL WHERE ID_SALA = ?";

    public List<DistritoBean> listarDistritos() {
        List<DistritoBean> distritos = new ArrayList<>();
        String sql = "SELECT ID_DISTRITO, NOMBRE, CODIGO, CABECERA, ACTIVO " +
                "FROM DISTRITOS WHERE ACTIVO = 1 ORDER BY ID_DISTRITO";

        try (Connection con = Conexion.getConexion();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                DistritoBean d = new DistritoBean();
                d.setId(rs.getLong("ID_DISTRITO"));
                d.setNombreDistrito(rs.getString("NOMBRE"));
                d.setMunicipioCabecera(rs.getString("CABECERA"));
                d.setActivo(rs.getInt("ACTIVO"));
                distritos.add(d);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return distritos;
    }

    public List<MateriaBean> listarMaterias() {
        List<MateriaBean> materias = new ArrayList<>();
        String sql = "SELECT ID_MATERIA, NOMBRE, ACTIVO FROM MATERIAS WHERE NVL(ACTIVO, 1) = 1 ORDER BY ID_MATERIA";

        try (Connection con = Conexion.getConexion();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                MateriaBean m = new MateriaBean();
                m.setId(rs.getLong("ID_MATERIA"));
                m.setMateriaNombre(rs.getString("NOMBRE"));
                m.setActivo(rs.getInt("ACTIVO"));
                materias.add(m);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return materias;
    }

    public boolean desasignar(Long idSala) {
        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(sql_desasignar)) {

            prs.setLong(1, idSala);
            return prs.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean tieneMagistradoAsignado(Long idSala) {
        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(sql_tieneMagistradoAsignado)) {

            prs.setLong(1, idSala);
            try (ResultSet rs = prs.executeQuery()) {
                return rs.next();
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean cambiarEstadoSala(Long idSala, String nuevoEstado) {
        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(sql_actualizarEstadoSala)) {

            prs.setString(1, nuevoEstado != null ? nuevoEstado.trim() : "sinAsignar");
            prs.setLong(2, idSala);
            return prs.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<ListaSalasDto> listarSalasConDetalle(String texto) {
        List<ListaSalasDto> lista = new ArrayList<>();
        String filtro = "%" + (texto != null ? texto.trim().toLowerCase() : "") + "%";

        try (Connection con = Conexion.getConexion();
             PreparedStatement ps = con.prepareStatement(sql_listar_o_buscar)) {

            ps.setString(1, filtro);
            ps.setString(2, filtro);
            ps.setString(3, filtro);
            ps.setString(4, filtro);
            ps.setString(5, filtro);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    ListaSalasDto dto = new ListaSalasDto();
                    dto.setIdSala(rs.getLong("ID_SALA"));
                    dto.setNombreSala(rs.getString("NOMBRE_SALA"));
                    dto.setEstado(rs.getString("ESTADO"));
                    dto.setNombreDistrito(rs.getString("nombreDistrito"));
                    dto.setNombreMateria(rs.getString("nombreMateria"));
                    dto.setUbicacionTexto(rs.getString("ubicacion_texto"));

                    long idMag = rs.getLong("ID_MAGISTRADO");
                    if (!rs.wasNull()) {
                        dto.setIdMagistrado(idMag);
                        dto.setNombreMagistrado(rs.getString("nombre_magistrado"));
                    } else {
                        dto.setIdMagistrado(null);
                        dto.setNombreMagistrado("Sin magistratura asignada");
                    }
                    lista.add(dto);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return lista;
    }

    @Override
    public SalaBean buscarPorId(Long id) {
        SalaBean sala = null;
        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(sql_buscar_id)) {

            prs.setLong(1, id);

            try (ResultSet rs = prs.executeQuery()) {
                if (rs.next()) {
                    sala = new SalaBean();
                    sala.setIdSala(rs.getLong("ID_SALA"));
                    sala.setNombreSala(rs.getString("NOMBRE_SALA"));
                    sala.setEstado(rs.getString("ESTADO"));
                    sala.setIdDistrito(rs.getLong("ID_DISTRITO"));
                    sala.setIdMateria(rs.getLong("ID_MATERIA"));

                    long idMagistrado = rs.getLong("ID_MAGISTRADO");
                    sala.setIdMagistrado(rs.wasNull() ? null : idMagistrado);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return sala;
    }

    @Override
    public boolean guardar(SalaBean sala) {
        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(sql_insertar)) {

            prs.setString(1, sala.getNombreSala());
            prs.setLong(2, sala.getIdDistrito());
            prs.setLong(3, sala.getIdMateria());
            prs.setString(4, sala.getEstado() != null ? sala.getEstado().trim() : "sinAsignar");

            return prs.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean actualizar(SalaBean sala) {
        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(sql_actualizar)) {

            prs.setString(1, sala.getNombreSala());
            prs.setLong(2, sala.getIdDistrito());
            prs.setLong(3, sala.getIdMateria());
            prs.setString(4, sala.getEstado() != null ? sala.getEstado().trim() : "sinAsignar");
            prs.setLong(5, sala.getIdSala());

            return prs.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public int contarPorEstado(String estado) {
        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(sql_buscar_estado)) {

            prs.setString(1, estado);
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

    public int contarSalas() {
        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(sql_contar_todos);
             ResultSet rs = prs.executeQuery()) {

            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public boolean asignacion(SalaBean sala, Long magistrado) {
        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(sql_asignacion)) {

            prs.setLong(1, magistrado);
            prs.setLong(2, sala.getIdSala());
            return prs.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}