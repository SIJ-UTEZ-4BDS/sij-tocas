package mx.edu.utez.gestiondetocasendemandas.dao;

import mx.edu.utez.gestiondetocasendemandas.model.dto.ListaSalasDto;
import mx.edu.utez.gestiondetocasendemandas.model.sistemaTocas.SalaBean;
import mx.edu.utez.gestiondetocasendemandas.util.Conexion;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class SalaDao implements CrudBase<SalaBean> {

    private static final String SQL_LISTAR_O_BUSCAR =
            "SELECT s.ID_SALA, s.NOMBRE_SALA, s.ESTADO, " +
                    "       d.NOMBRE AS NOMBRE_DISTRITO, " +
                    "       d.NOMBRE AS UBICACION_TEXTO, " +
                    "       mat.NOMBRE AS NOMBRE_MATERIA " +
                    "FROM SALAS s " +
                    "LEFT JOIN DISTRITOS d ON s.ID_DISTRITO = d.ID_DISTRITO " +
                    "LEFT JOIN MATERIAS mat ON s.ID_MATERIA = mat.ID_MATERIA " +
                    "WHERE LOWER(s.NOMBRE_SALA) LIKE ? " +
                    "   OR LOWER(NVL(d.NOMBRE, '')) LIKE ? " +
                    "   OR LOWER(NVL(mat.NOMBRE, '')) LIKE ?";

    private static final String SQL_CONTAR_TODOS = "SELECT COUNT(*) FROM SALAS";

    private static final String SQL_INSERTAR =
            "INSERT INTO SALAS (NOMBRE_SALA, ID_DISTRITO, ID_MATERIA, ESTADO) VALUES (?, ?, ?, ?)";

    private static final String SQL_BUSCAR_ID =
            "SELECT ID_SALA, NOMBRE_SALA, ESTADO, ID_DISTRITO, ID_MATERIA FROM SALAS WHERE ID_SALA = ?";

    private static final String SQL_ACTUALIZAR =
            "UPDATE SALAS SET NOMBRE_SALA = ?, ID_DISTRITO = ?, ID_MATERIA = ?, ESTADO = ? WHERE ID_SALA = ?";

    private static final String SQL_BUSCAR_ESTADO =
            "SELECT COUNT(*) FROM SALAS WHERE LOWER(ESTADO) = ?";

    private static final String SQL_ACTUALIZAR_ESTADO_SALA =
            "UPDATE SALAS SET ESTADO = ? WHERE ID_SALA = ?";

    public boolean desasignar(Long idSala) {
        return true;
    }

    public boolean tieneMagistradoAsignado(Long idSala) {
        return false;
    }

    public boolean cambiarEstadoSala(Long idSala, String nuevoEstado) {
        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(SQL_ACTUALIZAR_ESTADO_SALA)) {

            prs.setString(1, nuevoEstado.toLowerCase());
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
             PreparedStatement ps = con.prepareStatement(SQL_LISTAR_O_BUSCAR)) {

            ps.setString(1, filtro);
            ps.setString(2, filtro);
            ps.setString(3, filtro);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    ListaSalasDto dto = new ListaSalasDto();
                    dto.setIdSala(rs.getLong("ID_SALA"));
                    dto.setNombreSala(rs.getString("NOMBRE_SALA"));
                    dto.setEstado(rs.getString("ESTADO"));
                    dto.setNombreDistrito(rs.getString("NOMBRE_DISTRITO"));
                    dto.setNombreMateria(rs.getString("NOMBRE"));
                    dto.setUbicacionTexto(rs.getString("UBICACION_TEXTO"));
                    dto.setIdMagistrado(null);
                    dto.setNombreMagistrado("Sin magistratura asignada");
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
             PreparedStatement prs = conexion.prepareStatement(SQL_BUSCAR_ID)) {

            prs.setLong(1, id);

            try (ResultSet rs = prs.executeQuery()) {
                if (rs.next()) {
                    sala = new SalaBean();
                    sala.setIdSala(rs.getLong("ID_SALA"));
                    sala.setNombre(rs.getString("NOMBRE_SALA"));
                    sala.setEstado(rs.getString("ESTADO"));

                    long idDistrito = rs.getLong("ID_DISTRITO");
                    sala.setIdDistrito(rs.wasNull() ? null : idDistrito);

                    long idMateria = rs.getLong("ID_MATERIA");
                    sala.setIdMateria(rs.wasNull() ? null : idMateria);
                    sala.setIdMagistrado(null);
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
             PreparedStatement prs = conexion.prepareStatement(SQL_INSERTAR)) {

            prs.setString(1, sala.getNombre());
            if (sala.getIdDistrito() != null) {
                prs.setLong(2, sala.getIdDistrito());
            } else {
                prs.setNull(2, java.sql.Types.NUMERIC);
            }
            if (sala.getIdMateria() != null) {
                prs.setLong(3, sala.getIdMateria());
            } else {
                prs.setNull(3, java.sql.Types.NUMERIC);
            }
            prs.setString(4, sala.getEstado() != null ? sala.getEstado() : "Activo");

            return prs.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean actualizar(SalaBean sala) {
        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(SQL_ACTUALIZAR)) {

            prs.setString(1, sala.getNombre());
            if (sala.getIdDistrito() != null) {
                prs.setLong(2, sala.getIdDistrito());
            } else {
                prs.setNull(2, java.sql.Types.NUMERIC);
            }
            if (sala.getIdMateria() != null) {
                prs.setLong(3, sala.getIdMateria());
            } else {
                prs.setNull(3, java.sql.Types.NUMERIC);
            }
            prs.setString(4, sala.getEstado());
            prs.setLong(5, sala.getIdSala());

            return prs.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public int contarPorEstado(String estado) {
        try (Connection conexion = Conexion.getConexion();
             PreparedStatement prs = conexion.prepareStatement(SQL_BUSCAR_ESTADO)) {

            prs.setString(1, estado.toLowerCase());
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
             PreparedStatement prs = conexion.prepareStatement(SQL_CONTAR_TODOS);
             ResultSet rs = prs.executeQuery()) {

            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public boolean asignacion(SalaBean sala, Long idMagistrado) {
        return true;
    }
}