import mx.edu.utez.gestiondetocasendemandas.model.UsuarioBean;
import mx.edu.utez.gestiondetocasendemandas.model.dto.*;
import mx.edu.utez.gestiondetocasendemandas.model.sistemaTocas.*;
import mx.edu.utez.gestiondetocasendemandas.service.*;

import java.time.DayOfWeek;
import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;

public class TestRegistroMagistrado {
 public static void main(String[] args) {
        AdminService adminService = new AdminService();

        System.out.println("==========================================");
        System.out.println("1. PROBANDO CONSULTA DE DATOS DE ADMIN");
        System.out.println("==========================================");

        // Cambia este número por el idUsuario que te dio el SELECT en MySQL
        Long idUsuarioPrueba = 4L;

        try {
            AdminBean admin = adminService.obtenerDatosAdmin(idUsuarioPrueba);

            if (admin != null) {
                System.out.println("ADMIN ENCONTRADO CORRECTAMENTE:");
                System.out.println(" - ID Admin   : " + admin.getIdAdmin());
                System.out.println(" - Nombre     : " + admin.getNombre() + " " + admin.getApellido());
                System.out.println(" - ID Sistema : " + admin.getIdSistema());
                if (admin.getUsuario() != null) {
                    System.out.println(" - ID Usuario : " + admin.getUsuario().getId());
                    System.out.println(" - Correo     : " + admin.getUsuario().getCorreo());
                    System.out.println(" - Estado     : " + admin.getUsuario().getEstado());
                }
            } else {
                System.out.println("AVISO: No se encontró ningún administrador con idUsuario = " + idUsuarioPrueba);
            }
        } catch (IllegalArgumentException e) {
            System.out.println("Error de validación: " + e.getMessage());
        }

        System.out.println("\n==========================================");
        System.out.println("2. PROBANDO VALIDACIÓN CON ID INVÁLIDO");
        System.out.println("==========================================");
        try {
            adminService.obtenerDatosAdmin(-1L);
            System.out.println("ERROR: Debió lanzar excepción.");
        } catch (IllegalArgumentException e) {
            System.out.println("BLOQUEO CORRECTO -> " + e.getMessage());
        }
    }
}