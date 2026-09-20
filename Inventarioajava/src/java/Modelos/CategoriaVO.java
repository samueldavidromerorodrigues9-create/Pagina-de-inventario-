package Modelos;

public class CategoriaVO {
    private int id;
    private String nombre;
    private String descripcion;
    private String imagen; // <-- NUEVO

    public CategoriaVO() {
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public String getDescripcion() {
        return descripcion;
    }

    public void setDescripcion(String descripcion) {
        this.descripcion = descripcion;
    }

    public String getImagen() { // <-- NUEVO
        return imagen;
    }

    public void setImagen(String imagen) { // <-- NUEVO
        this.imagen = imagen;
    }
}