package mx.edu.utez.gestiondetocasendemandas.model.dto;

import java.time.LocalDate;

public class DetallesResolucionTocaDto {
    private String documentoUnido;
    private Long idResolucion;
    private Long idToca;
    private String nombreDoc;
    private LocalDate fechaCierre;

    public String getDocumentoUnido() {
        return documentoUnido;
    }

    public void setDocumentoUnido(String documentoUnido) {
        this.documentoUnido = documentoUnido;
    }

    public Long getIdResolucion() {
        return idResolucion;
    }

    public void setIdResolucion(Long idResolucion) {
        this.idResolucion = idResolucion;
    }

    public Long getIdToca() {
        return idToca;
    }

    public void setIdToca(Long idToca) {
        this.idToca = idToca;
    }

    public String getNombreDoc() {
        return nombreDoc;
    }

    public void setNombreDoc(String nombreDoc) {
        this.nombreDoc = nombreDoc;
    }

    public LocalDate getFechaCierre() {
        return fechaCierre;
    }

    public void setFechaCierre(LocalDate fechaCierre) {
        this.fechaCierre = fechaCierre;
    }
}
