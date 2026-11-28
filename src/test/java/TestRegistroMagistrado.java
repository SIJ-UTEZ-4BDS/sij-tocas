import mx.edu.utez.gestiondetocasendemandas.model.UsuarioBean;
import mx.edu.utez.gestiondetocasendemandas.model.dto.*;
import mx.edu.utez.gestiondetocasendemandas.model.sistemaTocas.MagistradoBean;
import mx.edu.utez.gestiondetocasendemandas.model.sistemaTocas.PonenciaBean;
import mx.edu.utez.gestiondetocasendemandas.model.sistemaTocas.SalaBean;
import mx.edu.utez.gestiondetocasendemandas.model.sistemaTocas.TocaBean;
import mx.edu.utez.gestiondetocasendemandas.service.MagistradoService;
import mx.edu.utez.gestiondetocasendemandas.service.PonenciaService;
import mx.edu.utez.gestiondetocasendemandas.service.SalaService;
import mx.edu.utez.gestiondetocasendemandas.service.TocaService;

import java.time.DayOfWeek;
import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;

public class TestRegistroMagistrado {
 // Ajusta a tu paquete

        public static void main(String[] args) {
            SalaService salaService = new SalaService();
            MagistradoService magistradoService = new MagistradoService();

            System.out.println("==========================================");
            System.out.println("1. PROBANDO LISTADO Y BUSCADOR DE SALAS");
            System.out.println("==========================================");

            List<ListaSalasDto> todasLasSalas = salaService.listarSalasConDetalle();
            System.out.println("Total de salas registradas (sin filtro): " + todasLasSalas.size());

            // Prueba con mayúsculas y minúsculas mezcladas
            String[] filtrosSalas = {"cIvIl", "NORTE", "sin magistratura", "edificio a"};
            for (String filtro : filtrosSalas) {
                List<ListaSalasDto> resultado = salaService.listarSalasConDetalle(filtro);
                System.out.println("\nFiltro '" + filtro + "' -> Encontradas: " + resultado.size());
                for (ListaSalasDto s : resultado) {
                    System.out.println("   - [" + s.getIdSala() + "] " + s.getNombreSala()
                            + " | Materia: " + s.getNombreMateria()
                            + " | Distrito: " + s.getNombreDistrito()
                            + " | Magistrado: " + s.getNombreMagistrado());
                }
            }

            System.out.println("\n==========================================");
            System.out.println("2. PROBANDO LISTADO Y BUSCADOR DE MAGISTRADOS");
            System.out.println("==========================================");

            List<ListasMagistradosDto> todosLosMag = magistradoService.listarTodos();
            System.out.println("Total de magistrados registrados (sin filtro): " + todosLosMag.size());

            String[] filtrosMag = {"ELENA", "pj-001", "pEnAl", "poderjudicial.gob.mx"};
            for (String filtro : filtrosMag) {
                List<ListasMagistradosDto> resultado = magistradoService.listarTodos(filtro);
                System.out.println("\nFiltro '" + filtro + "' -> Encontrados: " + resultado.size());
                for (ListasMagistradosDto m : resultado) {
                    System.out.println("   - [" + m.getIdMag() + "] " + m.getNombreCompleto()
                            + " | Cédula: " + m.getCedula()
                            + " | Materia: " + m.getNombreMateria()
                            + " | Correo: " + m.getCorreo());
                }
            }

            System.out.println("\n==========================================");
            System.out.println("3. PROBANDO BLOQUEO DE DOBLE ASIGNACIÓN");
            System.out.println("==========================================");

            // Detectamos automáticamente una sala libre y un magistrado que YA esté asignado a otra sala
            Long idSalaLibre = null;
            Long idMagYaAsignado = null;

            for (ListaSalasDto s : todasLasSalas) {
                if (s.getIdMagistrado() == null && "Activo".equals(s.getEstado()) && idSalaLibre == null) {
                    idSalaLibre = s.getIdSala();
                }
                if (s.getIdMagistrado() != null && idMagYaAsignado == null) {
                    idMagYaAsignado = s.getIdMagistrado();
                }
            }

            if (idSalaLibre != null && idMagYaAsignado != null) {
                try {
                    salaService.asignacion(idSalaLibre, idMagYaAsignado);
                    System.out.println("ERROR: Permitió asignar un magistrado que ya estaba ocupado en otra sala.");
                } catch (IllegalArgumentException e) {
                    System.out.println("BLOQUEO CORRECTO -> " + e.getMessage());
                }
            } else {
                System.out.println("AVISO: Se necesita al menos una sala activa libre y un magistrado ocupado para probar doble asignación.");
            }
        }
    }