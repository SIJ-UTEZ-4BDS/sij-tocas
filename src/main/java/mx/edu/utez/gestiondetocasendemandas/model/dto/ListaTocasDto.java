package mx.edu.utez.gestiondetocasendemandas.model.dto;

import java.time.LocalDate;
import java.time.LocalTime;

public class ListaTocasDto {
    private String folioToca;
    private String nombreSala;
    private Long idToca;
    private LocalDate fechaAudiencia;
    private LocalDate fechaRecibido;
    private LocalTime horario;
    private String estado;
    private String materia;
    private String organoDeOrigen;

    public LocalDate getFechaRecibido() {
        return fechaRecibido;
    }

    public void setFechaRecibido(LocalDate fechaRecibido) {
        this.fechaRecibido = fechaRecibido;
    }

    public String getFolioToca() {
        return folioToca;
    }

    public void setFolioToca(String folioToca) {
        this.folioToca = folioToca;
    }

    public String getNombreSala() {
        return nombreSala;
    }

    public void setNombreSala(String nombreSala) {
        this.nombreSala = nombreSala;
    }

    public Long getIdToca() {
        return idToca;
    }

    public void setIdToca(Long idToca) {
        this.idToca = idToca;
    }

    public LocalDate getFechaAudiencia() {
        return fechaAudiencia;
    }

    public void setFechaAudiencia(LocalDate fechaAudiencia) {
        this.fechaAudiencia = fechaAudiencia;
    }

    public LocalTime getHorario() {
        return horario;
    }

    public void setHorario(LocalTime horario) {
        this.horario = horario;
    }

    public String getEstado() {
        return estado;
    }

    public void setEstado(String estado) {
        this.estado = estado;
    }

    public String getMateria() {
        return materia;
    }

    public void setMateria(String materia) {
        this.materia = materia;
    }

    public String getOrganoDeOrigen() {
        return organoDeOrigen;
    }

    public void setOrganoDeOrigen(String organoDeOrigen) {
        this.organoDeOrigen = organoDeOrigen;
    }
}
