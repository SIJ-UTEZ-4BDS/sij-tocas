package mx.edu.utez.gestiondetocasendemandas.model;


public class DistritoBean {
    private Long id;
    private String nombreDistrito;
    private String municipioCabecera;
    private int activo;

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getNombreDistrito() {
        return nombreDistrito;
    }

    public void setNombreDistrito(String nombreDistrito) {
        this.nombreDistrito = nombreDistrito;
    }

    public String getMunicipioCabecera() {
        return municipioCabecera;
    }

    public void setMunicipioCabecera(String municipioCabecera) {
        this.municipioCabecera = municipioCabecera;
    }

    public int getActivo() {
        return activo;
    }

    public void setActivo(int activo) {
        this.activo = activo;
    }
}
