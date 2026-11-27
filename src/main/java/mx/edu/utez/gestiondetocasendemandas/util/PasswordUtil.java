package mx.edu.utez.gestiondetocasendemandas.util;

import org.mindrot.jbcrypt.BCrypt;

import java.text.Normalizer;

public class PasswordUtil {
    public static String hashPassword(String plainPassword) {
        return BCrypt.hashpw(plainPassword, BCrypt.gensalt(12));
    }

    public static boolean checkPassword(String plainPassword, String hashedPassword) {
        if (hashedPassword == null || !hashedPassword.startsWith("$2a$")) {
            return false;
        }
        return BCrypt.checkpw(plainPassword, hashedPassword);
    }

    public static String generarPasswordInicial(String nombre, String apellido, String cedula) {
        String nomLimpio = limpiarTexto(nombre);
        String apeLimpio = limpiarTexto(apellido);

        char inicial = nomLimpio.isEmpty() ? 'm' : nomLimpio.charAt(0);
        // Toma solo el primer apellido si escribió dos
        String primerApellido = apeLimpio.split("\\s+")[0];

        // Extrae solo los números de la cédula / ID judicial (ej. "PJ-00124" -> "00124")
        String digitos = (cedula != null) ? cedula.replaceAll("\\D+", "") : "";
        String sufijo = digitos.length() >= 3 ? digitos.substring(digitos.length() - 3) : "2026";

        // Resultado ejemplo: "Elena Hernández García" + "PJ-00124" -> "ehernandez124"
        return inicial + primerApellido + sufijo;
    }

    private static String limpiarTexto(String texto) {
        if (texto == null) return "";
        // Quita acentos y diéresis (á -> a, ü -> u, ñ -> n)
        String sinAcentos = Normalizer.normalize(texto.trim().toLowerCase(), Normalizer.Form.NFD)
                .replaceAll("\\p{InCombiningDiacriticalMarks}+", "");
        // Deja solo letras y espacios
        return sinAcentos.replaceAll("[^a-z\\s]", "").trim();
    }
}