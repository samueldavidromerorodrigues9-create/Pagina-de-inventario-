package Modelos;

public class ProveedorVO {
    private int id;
    private String nombre_empresa;
    private String categoria_suministrada;
    private String telefono;
    private String email;
    private String estado;

    public ProveedorVO() {
        this.id = 0;
        this.nombre_empresa = "";
        this.categoria_suministrada = "";
        this.telefono = "";
        this.email = "";
        this.estado = "Confiable";
    }

    public ProveedorVO(int id, String nombre_empresa, String categoria_suministrada, String telefono, String email, String estado) {
        this.id = id;
        this.nombre_empresa = nombre_empresa;
        this.categoria_suministrada = categoria_suministrada;
        this.telefono = telefono;
        this.email = email;
        this.estado = estado;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getNombre_empresa() { return nombre_empresa; }
    public void setNombre_empresa(String nombre_empresa) { this.nombre_empresa = nombre_empresa; }

    public String getCategoria_suministrada() { return categoria_suministrada; }
    public void setCategoria_suministrada(String categoria_suministrada) { this.categoria_suministrada = categoria_suministrada; }

    public String getTelefono() { return telefono; }
    public void setTelefono(String telefono) { this.telefono = telefono; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getEstado() { return estado; }
    public void setEstado(String estado) { this.estado = estado; }
}