import mx.edu.utez.gestiondetocasendemandas.model.UsuarioBean;
import mx.edu.utez.gestiondetocasendemandas.model.dto.ListaSalasDto;
import mx.edu.utez.gestiondetocasendemandas.model.dto.ListasMagistradosDto;
import mx.edu.utez.gestiondetocasendemandas.model.sistemaTocas.MagistradoBean;
import mx.edu.utez.gestiondetocasendemandas.model.sistemaTocas.SalaBean;
import mx.edu.utez.gestiondetocasendemandas.service.MagistradoService;
import mx.edu.utez.gestiondetocasendemandas.service.SalaService;

import java.util.List;

public class TestRegistroMagistrado {
    public static void main(String[] args) {
        SalaService salaService = new SalaService();
        MagistradoService magService = new MagistradoService();

        System.out.println("=========================================");
        System.out.println("1. ESTADO INICIAL DE SALAS Y MAGISTRADOS");
        System.out.println("=========================================");
        List<ListaSalasDto> salas = salaService.listarSalasConDetalle();
        for (ListaSalasDto s : salas) {
            System.out.println("Sala ID " + s.getIdSala() + ": " + s.getNombreSala() +
                    " | Materia: " + s.getNombreMateria() +
                    " | Magistrado actual: " + (s.getNombreMagistrado() != null ? s.getNombreMagistrado() : "Sin asignar") +
                    " | Estado: " + s.getEstado());
        }

        List<ListasMagistradosDto> magistrados = magService.listarTodos();
        for (ListasMagistradosDto m : magistrados) {
            System.out.println("Magistrado ID " + m.getIdMag() + ": " + m.getNombreCompleto() +
                    " | Materia: " + m.getNombreMateria() +
                    " | Estado: " + m.getEstado());
        }

        // Ajusta estos IDs según lo que te imprimió arriba (que tengan la MISMA materia y estén Activos)
        MagistradoBean mag = magService.buscarPorId(1L);
        mag.setIdMateria(1L); // Civil
        magService.actualizar(mag);

        Long idSalaPrueba = 2L;
        Long idMagistradoCompatible = 1L;

        System.out.println("\n=========================================");
        System.out.println("2. PRUEBA DE ASIGNACIÓN EXITOSA");
        System.out.println("=========================================");
        try {
            boolean asignado = salaService.asignacion(idSalaPrueba, idMagistradoCompatible);
            System.out.println("¿Asignación realizada?: " + asignado);

            // Verificamos el cambio en el listado con JOIN
            for (ListaSalasDto s : salaService.listarSalasConDetalle()) {
                if (s.getIdSala().equals(idSalaPrueba)) {
                    System.out.println("Verificación en BD -> Sala: " + s.getNombreSala() +
                            " | Nuevo Magistrado: " + s.getNombreMagistrado());
                }
            }
        } catch (Exception e) {
            System.out.println("Error inesperado en asignación válida: " + e.getMessage());
        }

        System.out.println("\n=========================================");
        System.out.println("3. PRUEBA DE VALIDACIÓN: MATERIAS DISTINTAS");
        System.out.println("=========================================");
        // Pon aquí el ID de una sala y un magistrado que tengan DIFERENTE materia (ej. Civil vs Penal)
        Long idSalaCivil = 1L;
        Long idMagistradoPenal = 2L;
        try {
            salaService.asignacion(idSalaCivil, idMagistradoPenal);
            System.out.println("ERROR: Debió bloquear la asignación por materias distintas.");
        } catch (IllegalArgumentException e) {
            System.out.println("Validación funcionó correctamente -> " + e.getMessage());
        }

        System.out.println("\n=========================================");
        System.out.println("4. PRUEBA DE VALIDACIÓN: IDs INVÁLIDOS / NULOS");
        System.out.println("=========================================");
        try {
            salaService.asignacion(null, 1L);
        } catch (IllegalArgumentException e) {
            System.out.println("Validación funcionó correctamente -> " + e.getMessage());
        }
    }
}