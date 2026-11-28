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
    public static void main(String[] args) {
        PonenciaService service = new PonenciaService();
        Long idMagistradoPrueba = 1L;
        Long idMagistradoIntruso = 99L;
        Long idToca = 1L;

        System.out.println("==========================================");
        System.out.println("1. PROBANDO LISTADO DE PONENCIAS");
        System.out.println("==========================================");
        List<ListaPonenciaDto> ponencias = service.listarPonencias(idMagistradoPrueba,idToca);
        System.out.println("Total de ponencias encontradas: " + ponencias.size());
        for (ListaPonenciaDto p : ponencias) {
            System.out.println("  -> ID: " + p.getId()
                    + " | Toca: " + p.getFolioToca()
                    + " | Título: " + p.getNombrePonencia()
                    + " | Estado: " + p.getEstado()
                    + " | Modificada: " + p.getFechaMod());
        }

        System.out.println("\n==========================================");
        System.out.println("2. PROBANDO DETALLE Y SEGURIDAD DE SESIÓN");
        System.out.println("==========================================");
        ListaPonenciaDto infoValida = service.obtenerPonencia(idMagistradoPrueba, 2L);
        if (infoValida != null) {
            System.out.println("Consulta autorizada -> " + infoValida.getNombrePonencia() + " (" + infoValida.getEstado() + ")");
        } else {
            System.out.println("ERROR: No se encontró la ponencia 2.");
        }

        // Intento de consulta con otro magistrado (debe regresar null)
        ListaPonenciaDto infoIntruso = service.obtenerPonencia(idMagistradoIntruso, 2L);
        System.out.println("Consulta de magistrado no autorizado (ID 99) -> " + (infoIntruso == null ? "BLOQUEADO (null)" : "FALLÓ SEGURIDAD"));

        System.out.println("\n==========================================");
        System.out.println("3. PROBANDO CREACIÓN (MÚLTIPLES PONENCIAS POR TOCA)");
        System.out.println("==========================================");
        // Prueba A: Crear una segunda ponencia en el Toca 1 (ahora debe permitirlo)
        PonenciaBean segundaDelToca1 = new PonenciaBean();
        segundaDelToca1.setIdToca(1L);
        segundaDelToca1.setNombrePonencia("Segunda Ponencia / Acuerdo - Toca 00482/2026");
        segundaDelToca1.setTexto("CONSIDERANDO: Segundo proyecto asociado al mismo toca...");
        String resSegunda = service.crearPonencia(segundaDelToca1, idMagistradoPrueba);
        System.out.println("Segunda ponencia en Toca 1 -> " + (resSegunda == null ? "OK (Creada en BD)" : resSegunda));

        // Prueba B: Crear ponencia en el Toca 3
        PonenciaBean nueva = new PonenciaBean();
        nueva.setIdToca(3L);
        nueva.setNombrePonencia("Proyecto de Resolución - Toca 00458/2026");
        nueva.setTexto("CONSIDERANDO: Primero.- Esta Sala es competente para conocer y resolver...");
        String resCrear = service.crearPonencia(nueva, idMagistradoPrueba);
        System.out.println("Creación válida en Toca 3 -> " + (resCrear == null ? "OK (Creada en BD)" : resCrear));
        System.out.println("\n==========================================");
        System.out.println("4. PROBANDO EDICIÓN Y BLOQUEO DE CERRADAS");
        System.out.println("==========================================");
        // Prueba A: Intentar editar la ponencia 1 que está en estado 'cerrada'
        PonenciaBean editCerrada = new PonenciaBean();
        editCerrada.setId(1L);
        editCerrada.setNombrePonencia("Intento de cambio");
        editCerrada.setTexto("Modificando sentencia ya cerrada...");
        editCerrada.setEstado("activa");
        System.out.println("Intento editar ponencia cerrada (ID 1) -> " + service.editarPonencia(editCerrada, idMagistradoPrueba));

        // Prueba B: Editar la ponencia 2 que está en estado 'activa'
        PonenciaBean editValida = new PonenciaBean();
        editValida.setId(2L);
        editValida.setNombrePonencia("Proyecto de Sentencia Actualizado - Toca 00479/2026");
        editValida.setTexto("RESULTANDO Y CONSIDERANDO: Se actualiza el proyecto con el análisis de los agravios expuestos...");
        editValida.setEstado("borrador");
        String resEditar = service.editarPonencia(editValida, idMagistradoPrueba);
        System.out.println("Edición válida (ID 2 a 'borrador') -> " + (resEditar == null ? "OK (Actualizada)" : resEditar));

        // Confirmar cambio en BD
        ListaPonenciaDto verificada = service.obtenerPonencia(idMagistradoPrueba, 2L);
        if (verificada != null) {
            System.out.println("Estado actual en BD de ID 2: " + verificada.getEstado() + " | Nuevo título: " + verificada.getNombrePonencia());
        }
    }
}