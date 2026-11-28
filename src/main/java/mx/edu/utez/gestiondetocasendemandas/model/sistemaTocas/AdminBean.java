package mx.edu.utez.gestiondetocasendemandas.model.sistemaTocas;

import mx.edu.utez.gestiondetocasendemandas.model.UsuarioBean;

public class AdminBean {
    private Long idAdmin;
    private String nombre;
    private String apellido;
    private Long idSistema;
    private UsuarioBean usuario;

    public UsuarioBean getUsuario() {
        return usuario;
    }

    public void setUsuario(UsuarioBean usuario) {
        this.usuario = usuario;
    }

    public Long getIdAdmin() {
        return idAdmin;
    }

    public void setIdAdmin(Long idAdmin) {
        this.idAdmin = idAdmin;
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

    public Long getIdSistema() {
        return idSistema;
    }

    public void setIdSistema(Long idSistema) {
        this.idSistema = idSistema;
    }
}
