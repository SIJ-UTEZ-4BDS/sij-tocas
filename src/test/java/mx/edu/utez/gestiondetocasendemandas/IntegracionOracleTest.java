package mx.edu.utez.gestiondetocasendemandas;

import mx.edu.utez.gestiondetocasendemandas.dao.*;
import mx.edu.utez.gestiondetocasendemandas.model.UsuarioBean;
import mx.edu.utez.gestiondetocasendemandas.model.dto.*;
import mx.edu.utez.gestiondetocasendemandas.model.sistemaTocas.*;
import mx.edu.utez.gestiondetocasendemandas.service.MagistradoService;
import mx.edu.utez.gestiondetocasendemandas.util.Conexion;
import org.junit.jupiter.api.*;

import java.sql.Connection;
import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

@TestMethodOrder(MethodOrderer.OrderAnnotation.class)
public class IntegracionOracleTest {

    private static long idUsuarioCreado = 0;

    @Test
    @Order(1)
    @DisplayName("1. Verificar conexión con Oracle Wallet")
    void testConexionOracle() throws Exception {
        try (Connection con = Conexion.getConexion()) {
            assertNotNull(con, "La conexión a Oracle no debería ser nula");
            assertFalse(con.isClosed(), "La conexión debería estar abierta");
            System.out.println("✓ Conexión exitosa a Oracle Autonomous Database");
        }
    }

    @Test
    @Order(2)
    @DisplayName("2. Probar UsuarioDao (guardar, actualizarCorreo, cambiarEstado)")
    void testUsuarioDao() {
        UsuarioDao usuarioDao = new UsuarioDao();

        UsuarioBean usr = new UsuarioBean();
        usr.setIdRol(1L);
        usr.setCorreo("test.integracion." + System.currentTimeMillis() + "@utez.edu.mx");
        usr.setContra("hash_de_prueba_123");
        usr.setActivo(1);

        idUsuarioCreado = usuarioDao.guardar(usr);
        assertTrue(idUsuarioCreado > 0, "Debe retornar el ID_USUARIO generado por Oracle");

        boolean correoActualizado = usuarioDao.actualizarCorreo(
                idUsuarioCreado, "nuevo." + System.currentTimeMillis() + "@utez.edu.mx");
        assertTrue(correoActualizado, "Debe actualizar el correo en Oracle");

        boolean estadoCambiado = usuarioDao.cambiarEstado(idUsuarioCreado, 0);
        assertTrue(estadoCambiado, "Debe cambiar ACTIVO a 0 en Oracle");

        System.out.println("✓ UsuarioDao OK (ID_USUARIO generado: " + idUsuarioCreado + ")");
    }

    @Test
    @Order(3)
    @DisplayName("3. Probar AdminDao (buscarPorIdUsuario)")
    void testAdminDao() {
        AdminDao adminDao = new AdminDao();
        AdminBean admin = adminDao.buscarPorIdUsuario(1L);
        System.out.println("✓ AdminDao SQL ejecutado correctamente. Resultado para ID 1: " +
                (admin != null ? admin.getNombre() : "Sin registro admin con ID_USUARIO=1"));
    }

    @Test
    @Order(4)
    @DisplayName("4. Probar MagistradoService y MagistradoDao")
    void testMagistradoServiceYDao() {
        MagistradoService service = new MagistradoService();
        MagistradoDao dao = new MagistradoDao();

        UsuarioBean usr = new UsuarioBean();
        usr.setIdRol(1L);
        usr.setCorreo("mag.test." + System.currentTimeMillis() + "@utez.edu.mx");

        MagistradoBean mag = new MagistradoBean();
        mag.setNombre("Carlos");
        mag.setApellido("Prueba");
        mag.setCedula("CED-" + (System.currentTimeMillis() % 100000));
        mag.setUsuario(usr);

        boolean guardado = service.guardar(mag);
        assertTrue(guardado, "MagistradoService debe guardar el usuario y el magistrado");

        List<ListasMagistradosDto> lista = service.listarTodos("Carlos");
        assertFalse(lista.isEmpty(), "Debe encontrar al magistrado recién creado");

        int total = dao.contarMagistrado();
        assertTrue(total > 0, "Debe haber al menos 1 magistrado en la BD");

        System.out.println("✓ MagistradoService y MagistradoDao OK (Total magistrados: " + total + ")");
    }

    @Test
    @Order(5)
    @DisplayName("5. Probar SalaDao (contarSalas y listarSalasConDetalle)")
    void testSalaDao() {
        SalaDao salaDao = new SalaDao();

        int totalSalas = salaDao.contarSalas();
        List<ListaSalasDto> salas = salaDao.listarSalasConDetalle("");

        assertNotNull(salas, "La lista de salas no debe ser nula");
        System.out.println("✓ SalaDao OK (Total salas: " + totalSalas + ", Listadas: " + salas.size() + ")");
    }

    @Test
    @Order(6)
    @DisplayName("6. Probar TocaDao (conteos y listados)")
    void testTocaDao() {
        TocaDao tocaDao = new TocaDao();

        int totalTocas = tocaDao.contarTocas();
        int programadas = tocaDao.contarPorEstado("programada");
        List<ListaTocasDto> tocasMagistrado = tocaDao.listarTocas(1L);
        List<ListarTocasPorHorarioDto> audienciasHoy = tocaDao.listarAudienciasHoy(1L);

        assertNotNull(tocasMagistrado);
        assertNotNull(audienciasHoy);
        System.out.println("✓ TocaDao OK (Total tocas: " + totalTocas + ", Programadas: " + programadas + ")");
    }

    @Test
    @Order(7)
    @DisplayName("7. Probar PonenciaDao (consultas)")
    void testPonenciaDao() {
        PonenciaDao ponenciaDao = new PonenciaDao();

        boolean existe = ponenciaDao.existePonenciaParaToca(1L);
        List<ListaPonenciaDto> ponencias = ponenciaDao.listarPonencias(1L, 1L);

        assertNotNull(ponencias);
        System.out.println("✓ PonenciaDao OK (Existe en toca 1: " + existe + ")");
    }
}