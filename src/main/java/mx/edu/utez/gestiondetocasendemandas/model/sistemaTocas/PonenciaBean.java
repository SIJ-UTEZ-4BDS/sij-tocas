package mx.edu.utez.gestiondetocasendemandas.model.sistemaTocas;

import java.time.LocalDate;

public class PonenciaBean {
    private Long id;
    private String texto;
    private Long idToca;
    private String estado;
    private LocalDate fechaMod;
    private String nombrePonencia;
    private LocalDate fechaCreacion;
    public LocalDate getFechaCreacion() {         return fechaCreacion;     }
    public void setFechaCreacion(LocalDate fechaCreacion) {         this.fechaCreacion = fechaCreacion;     }

    public String getNombrePonencia() {
        return nombrePonencia;
    }

    public void setNombrePonencia(String nombrePonencia) {
        this.nombrePonencia = nombrePonencia;
    }

    public LocalDate getFechaMod() {
        return fechaMod;
    }

    public void setFechaMod(LocalDate fechaMod) {
        this.fechaMod = fechaMod;
    }

    public String getEstado() {
        return estado;
    }

    public void setEstado(String estado) {
        this.estado = estado;
    }

    public Long getIdToca() {
        return idToca;
    }

    public void setIdToca(Long idToca) {
        this.idToca = idToca;
    }

    public String getTexto() {
        return texto;
    }

    public void setTexto(String texto) {
        this.texto = texto;
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }
}