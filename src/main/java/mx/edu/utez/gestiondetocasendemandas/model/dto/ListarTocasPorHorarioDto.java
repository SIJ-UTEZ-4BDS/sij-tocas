package mx.edu.utez.gestiondetocasendemandas.model.dto;

import java.time.LocalDate;
import java.time.LocalTime;

public class ListarTocasPorHorarioDto {
    private Long idToca;
    private String folioToca;
    private LocalDate fechaAudiencia;
    private LocalTime horario;
    private String nombreSala;
    private String modalidad;

    public Long getIdToca() {
        return idToca;
    }

    public void setIdToca(Long idToca) {
        this.idToca = idToca;
    }

    public String getFolioToca() {
        return folioToca;
    }

    public void setFolioToca(String folioToca) {
        this.folioToca = folioToca;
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

    public String getNombreSala() {
        return nombreSala;
    }

    public void setNombreSala(String nombreSala) {
        this.nombreSala = nombreSala;
    }

    public String getModalidad() {
        return modalidad;
    }

    public void setModalidad(String modalidad) {
        this.modalidad = modalidad;
    }
}
