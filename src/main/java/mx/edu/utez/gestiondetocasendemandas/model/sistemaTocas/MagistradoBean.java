package mx.edu.utez.gestiondetocasendemandas.model.sistemaTocas;

import mx.edu.utez.gestiondetocasendemandas.model.UsuarioBean;

public class MagistradoBean {
    private Long id;
    private String nombre;
    private String apellido;
    private String tituloCarrera;
    private UsuarioBean usuario;

    public UsuarioBean getUsuario() {
        return usuario;
    }

    public void setUsuario(UsuarioBean usuario) {
        this.usuario = usuario;
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public String getApellido() {
        return apellido;
    }

    public void setApellido(String apellido) {
        this.apellido = apellido;
    }

    public String getTituloCarrera() {
        return tituloCarrera;
    }

    public void setTituloCarrera(String tituloCarrera) {
        this.tituloCarrera = tituloCarrera;
    }
}
