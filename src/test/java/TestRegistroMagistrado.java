import mx.edu.utez.gestiondetocasendemandas.model.UsuarioBean;
import mx.edu.utez.gestiondetocasendemandas.model.dto.ListaSalasDto;
import mx.edu.utez.gestiondetocasendemandas.model.dto.ListasMagistradosDto;
import mx.edu.utez.gestiondetocasendemandas.model.sistemaTocas.MagistradoBean;
import mx.edu.utez.gestiondetocasendemandas.model.sistemaTocas.SalaBean;
import mx.edu.utez.gestiondetocasendemandas.service.MagistradoService;
import mx.edu.utez.gestiondetocasendemandas.service.SalaService;

import java.util.List;

public class TestRegistroMagistrado {
    public static void main(String[] args){
    MagistradoService service = new MagistradoService();

        System.out.println("=========================================");
        System.out.println("1. PRUEBA DE GUARDAR NUEVO MAGISTRADO");
        System.out.println("=========================================");
    UsuarioBean nuevoUsuario = new UsuarioBean();
        nuevoUsuario.setCorreo("sofia.ramirez@poderjudicial.gob.mx");
    // No ponemos contraseña ni estado para comprobar que el Service
    // genere la contraseña automática ("sramirez199") y le ponga "Activo"

    MagistradoBean nuevoMag = new MagistradoBean();
        nuevoMag.setNombre("Ana Sofía");
        nuevoMag.setApellido("Ramírez López");
        nuevoMag.setCedula("PJ-00200");
        nuevoMag.setIdMateria(1L); // Civil
        nuevoMag.setUsuario(nuevoUsuario);

    boolean guardado = service.guardar(nuevoMag);
        System.out.println("¿Magistrado guardado?: " + guardado);

        System.out.println("\n=========================================");
        System.out.println("2. PRUEBA DE LISTAR MAGISTRADOS (JOINs)");
        System.out.println("=========================================");
    List<ListasMagistradosDto> lista = service.listarTodos();
    Long idUltimoMag = null;

        for (ListasMagistradosDto dto : lista) {
        System.out.println(
                "ID Mag: " + dto.getIdMag() +
                        " | ID Usr: " + dto.getIdUsuario() +
                        " | Nombre: " + dto.getNombreCompleto() +
                        " | Cédula: " + dto.getCedula() +
                        " | Correo: " + dto.getCorreo() +
                        " | Materia: " + dto.getNombreMateria() +
                        " | Estado: " + dto.getEstado()
        );
        idUltimoMag = dto.getIdMag(); // Guardamos el último ID para probar edición
    }

        if (idUltimoMag != null) {
        System.out.println("\n=========================================");
        System.out.println("3. PRUEBA DE BUSCAR POR ID (" + idUltimoMag + ")");
        System.out.println("=========================================");
        MagistradoBean encontrado = service.buscarPorId(idUltimoMag);
        if (encontrado != null) {
            System.out.println("Encontrado: " + encontrado.getNombre() + " " + encontrado.getApellido() +
                    " | Correo: " + encontrado.getUsuario().getCorreo() +
                    " | Estado: " + encontrado.getUsuario().getEstado());

            System.out.println("\n=========================================");
            System.out.println("4. PRUEBA DE ACTUALIZAR MAGISTRADO Y USUARIO");
            System.out.println("=========================================");
            encontrado.setNombre("Ana Sofía (Editada)");
            encontrado.setIdMateria(2L); // Cambiamos a Penal
            encontrado.getUsuario().setCorreo("sofia.editada@poderjudicial.gob.mx");
            encontrado.getUsuario().setEstado("Inactivo");

            boolean actualizado = service.actualizar(encontrado);
            System.out.println("¿Magistrado actualizado?: " + actualizado);

            MagistradoBean verificado = service.buscarPorId(idUltimoMag);
            System.out.println("Nuevo nombre en BD: " + verificado.getNombre() +
                    " | Nuevo correo: " + verificado.getUsuario().getCorreo() +
                    " | Nuevo estado: " + verificado.getUsuario().getEstado());

            System.out.println("\n=========================================");
            System.out.println("5. PRUEBA DE CAMBIAR ESTADO DIRECTO");
            System.out.println("=========================================");
            boolean estadoCambiado = service.cambiarEstado(verificado.getUsuario().getId(), "Activo");
            System.out.println("¿Estado reactivado?: " + estadoCambiado);
        }
    }

        System.out.println("\n=========================================");
        System.out.println("6. PRUEBA DE VALIDACIONES DEL SERVICE");
        System.out.println("=========================================");
        try {
        MagistradoBean magInvalido = new MagistradoBean();
        magInvalido.setNombre(""); // Nombre vacío para forzar excepción
        magInvalido.setUsuario(new UsuarioBean());
        service.guardar(magInvalido);
    } catch (IllegalArgumentException e) {
        System.out.println("Validación funcionó correctamente -> " + e.getMessage());
    }
}
}