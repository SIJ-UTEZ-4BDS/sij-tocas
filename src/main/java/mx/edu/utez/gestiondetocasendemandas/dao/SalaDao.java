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

public class SalaDao implements CrudBase<SalaBean>{

    private static final String sql_listar_o_buscar =
            "SELECT s.idSala, s.nombreSala, s.estado, s.idMagistrado, " +
                    "d.nombre_distrito AS nombreDistrito, " +
                    "d.municipio_cabecera AS ubicacion_texto, " +
                    "mat.nombre_materia AS nombreMateria, " +
                    "CONCAT(m.nombre_magistrado, ' ', m.apellido) AS nombre_magistrado " +
                    "FROM sala s " +
                    "INNER JOIN distrito d ON s.idDistrito = d.id " +
                    "INNER JOIN materia mat ON s.idMateria = mat.id " +
                    "LEFT JOIN magistrado m ON s.idMagistrado = m.id " +
                    "WHERE LOWER(s.nombreSala) LIKE ? " +
                    "OR LOWER(d.nombre_distrito) LIKE ? " +
                    "OR LOWER(d.municipio_cabecera) LIKE ? " +
                    "OR LOWER(mat.nombre_materia) LIKE ? " +
                    "OR LOWER(COALESCE(CONCAT(m.nombre_magistrado, ' ', m.apellido), 'sin magistratura asignada')) LIKE ?";

    private static final String sql_contar_todos="SELECT COUNT(*) from sala";
    private static final String sql_insertar="INSERT INTO sala (nombreSala,idDistrito,idMateria,estado) VALUES (?,?,?,?)";

    private static final String sql_buscar_id = "SElECT * FROM sala WHERE idSala=?";

    private static final String sql_actualizar="UPDATE sala SET nombreSala=?,idDistrito=?,idMateria=?,estado=? WHERE idSala=?";

    private static final String sql_buscar_estado="SELECT COUNT(*) FROM sala WHERE estado=?";

    private static final String sql_asignacion="UPDATE sala SET idMagistrado=? WHERE idSala=?";

    private static final String sql_tieneMagistradoAsignado =
            "SELECT idMagistrado FROM sala WHERE idSala = ? AND idMagistrado IS NOT NULL";

    private static final String sql_actualizarEstadoSala =
            "UPDATE sala SET estado = ? WHERE idSala = ?";
    private static final String sql_desasignar = "UPDATE sala SET idMagistrado = NULL WHERE idSala = ?";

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
             PreparedStatement ps = con.prepareStatement(sql_listar_o_buscar)) {

            ps.setString(1, filtro);
            ps.setString(2, filtro);
            ps.setString(3, filtro);
            ps.setString(4, filtro);
            ps.setString(5, filtro);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    ListaSalasDto dto = new ListaSalasDto();
                    dto.setIdSala(rs.getLong("idSala"));
                    dto.setNombreSala(rs.getString("nombreSala"));
                    dto.setEstado(rs.getString("estado"));
                    dto.setNombreDistrito(rs.getString("nombreDistrito"));
                    dto.setNombreMateria(rs.getString("nombreMateria"));
                    dto.setUbicacionTexto(rs.getString("ubicacion_texto"));

                    long idMag = rs.getLong("idMagistrado");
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
        SalaBean sala=null;
        try(Connection conexion=Conexion.getConexion();
            PreparedStatement prs=conexion.prepareStatement(sql_buscar_id)
        ){
            prs.setLong(1, id);

            try (ResultSet rs = prs.executeQuery()) {
                if (rs.next()) {
                    sala = new SalaBean();
                    sala.setIdSala(rs.getLong("idSala"));
                    sala.setNombre(rs.getString("nombreSala"));
                    sala.setEstado(rs.getString("estado"));
                    sala.setIdDistrito(rs.getLong("idDistrito"));
                    sala.setIdMateria(rs.getLong("idMateria"));

                    long idMagistrado = rs.getLong("idMagistrado");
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
        try(Connection conexion=Conexion.getConexion();
            PreparedStatement prs=conexion.prepareStatement(sql_insertar);
            ){
            prs.setString(1, sala.getNombre());
            prs.setLong(2, sala.getIdDistrito()) ;
            prs.setLong(3,sala.getIdMateria());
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
             PreparedStatement prs = conexion.prepareStatement(sql_actualizar)) {

            prs.setString(1, sala.getNombre());
            prs.setLong(2, sala.getIdDistrito());
            prs.setLong(3, sala.getIdMateria());
            prs.setString(4, sala.getEstado());
            prs.setLong(5, sala.getIdSala());

            return prs.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public int contarPorEstado(String estado){
        try(Connection conexion=Conexion.getConexion();
        PreparedStatement prs= conexion.prepareStatement(sql_buscar_estado)){
            prs.setString(1,estado);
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

    public int contarSalas(){
        try (Connection conexion = Conexion.getConexion();
            PreparedStatement prs= conexion.prepareStatement(sql_contar_todos);
            ResultSet rs= prs.executeQuery();
        ){
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public boolean asignacion(SalaBean sala,Long magistrado){
        try(Connection conexion=Conexion.getConexion();
        PreparedStatement prs= conexion.prepareStatement(sql_asignacion)
        ){
            prs.setLong(1,magistrado);
            prs.setLong(2, sala.getIdSala());
            return prs.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }

    }

}
