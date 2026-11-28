import mx.edu.utez.gestiondetocasendemandas.model.UsuarioBean;
import mx.edu.utez.gestiondetocasendemandas.model.dto.*;
import mx.edu.utez.gestiondetocasendemandas.model.sistemaTocas.MagistradoBean;
import mx.edu.utez.gestiondetocasendemandas.model.sistemaTocas.SalaBean;
import mx.edu.utez.gestiondetocasendemandas.model.sistemaTocas.TocaBean;
import mx.edu.utez.gestiondetocasendemandas.service.MagistradoService;
import mx.edu.utez.gestiondetocasendemandas.service.SalaService;
import mx.edu.utez.gestiondetocasendemandas.service.TocaService;

import java.time.DayOfWeek;
import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;

public class TestRegistroMagistrado {
    public static void main(String[] args) {
        TocaService service = new TocaService();
        Long idMagistradoPrueba = 1L;
        Long idTocaPrueba = 1L; // El toca "00482/2026" que está 'por programar'

        System.out.println("==========================================");
        System.out.println("1. PROBANDO KPIS DEL DASHBOARD");
        System.out.println("==========================================");
        System.out.println("Próximas audiencias (hoy/mañana): " + service.contarProximasAudiencias(idMagistradoPrueba));
        System.out.println("Recibidas este mes: " + service.contarRecibidasMes(idMagistradoPrueba));
        System.out.println("Resueltos este mes: " + service.contarResueltosMes(idMagistradoPrueba));

        System.out.println("\n==========================================");
        System.out.println("2. PROBANDO AUDIENCIAS DE HOY");
        System.out.println("==========================================");
        List<ListarTocasPorHorarioDto> hoy = service.obtenerAudienciasHoy(idMagistradoPrueba);
        for (ListarTocasPorHorarioDto aud : hoy) {
            System.out.println("- Folio: " + aud.getFolioToca() + " | Hora: " + aud.getHorario() + " | Sala: " + aud.getNombreSala());
        }

        System.out.println("\n==========================================");
        System.out.println("3. PROBANDO LISTADO GENERAL Y FILTROS");
        System.out.println("==========================================");
        List<ListaTocasDto> todos = service.obtenerTocasDashboard(idMagistradoPrueba, "", "todos", 0, 0);
        System.out.println("Total tocas listados sin filtro: " + todos.size());

        List<ListaTocasDto> filtrados = service.obtenerTocasDashboard(idMagistradoPrueba, "Tercero", "por programar", 11, 2026);
        System.out.println("Tocas filtrados ('Tercero' + 'por programar' + Nov 2026): " + filtrados.size());
        for (ListaTocasDto t : filtrados) {
            System.out.println("  -> " + t.getFolioToca() + " | Juzgado: " + t.getOrganoDeOrigen() + " | Estado: " + t.getEstado());
        }

        System.out.println("\n==========================================");
        System.out.println("4. PROBANDO DETALLE DEL TOCA (MODAL)");
        System.out.println("==========================================");
        DetalleTocaDto detalle = service.obtenerDetalleToca(idTocaPrueba);
        if (detalle != null) {
            System.out.println("Toca: " + detalle.getFolioToca() + " (" + detalle.getEstado() + ")");
            System.out.println("Expediente: " + detalle.getNumeroExpediente());
            System.out.println("Materia: " + detalle.getMateria());
            System.out.println("Juzgado origen: " + detalle.getOrganoDeOrigen());
            System.out.println("Sala y Distrito: " + detalle.getNombreSala() + " - " + detalle.getDistrito());
            System.out.println("Magistrado: " + detalle.getNombreMagistrado());
            System.out.println("Síntesis: " + detalle.getSintesis());
        } else {
            System.out.println("ERROR: No se encontró el detalle del toca.");
        }

        System.out.println("\n==========================================");
        System.out.println("5. PROBANDO VALIDACIONES DEL SERVICE");
        System.out.println("==========================================");
        // Prueba A: Fecha pasada (debe bloquearla)
        TocaBean tocaInvalido = new TocaBean();
        tocaInvalido.setIdToca(idTocaPrueba);
        tocaInvalido.setFechaAudiencia(LocalDate.of(2020, 1, 10));
        tocaInvalido.setHorario(LocalTime.of(10, 0));
        tocaInvalido.setModalidad("presencial");
        System.out.println("Intento fecha pasada -> " + service.programarAudiencia(tocaInvalido));

        // Prueba B: Horario fuera de jornada (debe bloquearlo)
        LocalDate proximoDiaHabil = obtenerSiguienteDiaHabil(LocalDate.now().plusDays(1));
        tocaInvalido.setFechaAudiencia(proximoDiaHabil);
        tocaInvalido.setHorario(LocalTime.of(22, 0));
        System.out.println("Intento hora 22:00 -> " + service.programarAudiencia(tocaInvalido));

        // Prueba C: Programación válida (debe guardar y devolver null)
        TocaBean tocaValido = new TocaBean();
        tocaValido.setIdToca(idTocaPrueba);
        tocaValido.setFechaAudiencia(proximoDiaHabil);
        tocaValido.setHorario(LocalTime.of(10, 30));
        tocaValido.setModalidad("presencial");
        String resultadoProgramar = service.programarAudiencia(tocaValido);
        System.out.println("Programación válida (" + proximoDiaHabil + " 10:30) -> " + (resultadoProgramar == null ? "OK (Guardado)" : resultadoProgramar));

        // Verificamos que el estado cambió a 'programada' en BD
        DetalleTocaDto detalleActualizado = service.obtenerDetalleToca(idTocaPrueba);
        System.out.println("Nuevo estado en BD: " + detalleActualizado.getEstado() + " | Fecha: " + detalleActualizado.getFechaAudiencia() + " " + detalleActualizado.getHorario());

        // Prueba D: Cambiar estado a 'resuelto'
        String resultadoEstado = service.cambiarEstado(idTocaPrueba, "resuelto");
        System.out.println("Cambio a 'resuelto' -> " + (resultadoEstado == null ? "OK (Actualizado)" : resultadoEstado));
    }

    // Método auxiliar para evitar sábado/domingo en la prueba automática
    private static LocalDate obtenerSiguienteDiaHabil(LocalDate fecha) {
        while (fecha.getDayOfWeek() == DayOfWeek.SATURDAY || fecha.getDayOfWeek() == DayOfWeek.SUNDAY) {
            fecha = fecha.plusDays(1);
        }
        return fecha;
    }
}
