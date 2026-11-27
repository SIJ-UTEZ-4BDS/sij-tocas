package mx.edu.utez.gestiondetocasendemandas.dao;

import java.util.List;

public interface CrudBase<T> {
    T buscarPorId(Long id);
    boolean guardar(T bean);
    boolean actualizar(T bean);
}
