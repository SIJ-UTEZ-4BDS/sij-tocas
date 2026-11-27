import mx.edu.utez.gestiondetocasendemandas.model.dto.ListaSalasDto;
import mx.edu.utez.gestiondetocasendemandas.model.sistemaTocas.SalaBean;
import mx.edu.utez.gestiondetocasendemandas.service.SalaService;

import java.util.List;

public class TestRegistroMagistrado {
    public static void main(String[] args) {
        SalaService service = new SalaService();

        System.out.println("=========================================");
        System.out.println("1. PRUEBA DE GUARDAR NUEVA SALA");
        System.out.println("=========================================");
        SalaBean nuevaSala = new SalaBean();
        nuevaSala.setNombre("Tercera Sala Mercantil");
        nuevaSala.setIdDistrito(1L); // Centro
        nuevaSala.setIdMateria(1L);  // Civil
        // No ponemos estado a propósito para comprobar que Service le ponga "Activo"

        boolean guardada = service.guardar(nuevaSala);
        System.out.println("¿Sala guardada?: " + guardada);

        System.out.println("\n=========================================");
        System.out.println("2. PRUEBA DE LISTAR SALAS CON DETALLE (JOINs)");
        System.out.println("=========================================");
        List<ListaSalasDto> lista = service.listarSalasConDetalle();
        Long idUltimaSala = null;

        for (ListaSalasDto dto : lista) {
            System.out.println(
                    "ID: " + dto.getIdSala() +
                            " | Sala: " + dto.getNombreSala() +
                            " | Distrito: " + dto.getNombreDistrito() +
                            " | Materia: " + dto.getNombreMateria() +
                            " | Ubicación: " + dto.getUbicacionTexto() +
                            " | Magistrado: " + dto.getNombreMagistrado() +
                            " | Estado: " + dto.getEstado()
            );
            idUltimaSala = dto.getIdSala(); // Guardamos el ID del último registro para probar edición
        }

        if (idUltimaSala != null) {
            System.out.println("\n=========================================");
            System.out.println("3. PRUEBA DE BUSCAR POR ID (" + idUltimaSala + ")");
            System.out.println("=========================================");
            SalaBean encontrada = service.buscarPorId(idUltimaSala);
            if (encontrada != null) {
                System.out.println("Encontrada: " + encontrada.getNombre() + " | Estado: " + encontrada.getEstado());

                System.out.println("\n=========================================");
                System.out.println("4. PRUEBA DE ACTUALIZAR SALA");
                System.out.println("=========================================");
                encontrada.setNombre("Tercera Sala Mercantil (Modificada)");
                encontrada.setIdDistrito(2L); // Cambiamos a Norte
                encontrada.setIdMateria(4L);  // Cambiamos a Mixta
                encontrada.setEstado("Inactivo");

                boolean actualizada = service.actualizar(encontrada);
                System.out.println("¿Sala actualizada?: " + actualizada);

                SalaBean verificada = service.buscarPorId(idUltimaSala);
                System.out.println("Nuevo nombre en BD: " + verificada.getNombre() + " | Nuevo estado: " + verificada.getEstado());
            }
        }

        System.out.println("\n=========================================");
        System.out.println("5. PRUEBA DE CONTAR POR ESTADO (KPIs)");
        System.out.println("=========================================");
        int activas = service.contarSalasPorEstado("Activo");
        int inactivas = service.contarSalasPorEstado("Inactivo");
        System.out.println("Salas Activas: " + activas);
        System.out.println("Salas Inactivas: " + inactivas);

        System.out.println("\n=========================================");
        System.out.println("6. PRUEBA DE VALIDACIONES DEL SERVICE");
        System.out.println("=========================================");
        try {
            SalaBean salaInvalida = new SalaBean();
            salaInvalida.setNombre(""); // Nombre vacío para forzar excepción
            service.guardar(salaInvalida);
        } catch (IllegalArgumentException e) {
            System.out.println("Validación funcionó correctamente -> " + e.getMessage());
        }
    }
}