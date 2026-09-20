package Modelos;

public class InventarioVO {
    private int id;
    private String codigo_sku;
    private String nombre;
    private int categoria_id;
    private double precio_compra;
    private double precio_venta;
    private int stock;
    private int stock_minimo;
    private String estado_stock;

    // Constructor vacío
    public InventarioVO() {
    }

    // Getters y Setters
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getCodigo_sku() {
        return codigo_sku;
    }

    public void setCodigo_sku(String codigo_sku) {
        this.codigo_sku = codigo_sku;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public int getCategoria_id() {
        return categoria_id;
    }

    public void setCategoria_id(int categoria_id) {
        this.categoria_id = categoria_id;
    }

    public double getPrecio_compra() {
        return precio_compra;
    }

    public void setPrecio_compra(double precio_compra) {
        this.precio_compra = precio_compra;
    }

    public double getPrecio_venta() {
        return precio_venta;
    }

    public void setPrecio_venta(double precio_venta) {
        this.precio_venta = precio_venta;
    }

    public int getStock() {
        return stock;
    }

    public void setStock(int stock) {
        this.stock = stock;
    }

    public int getStock_minimo() {
        return stock_minimo;
    }

    public void setStock_minimo(int stock_minimo) {
        this.stock_minimo = stock_minimo;
    }

    public String getEstado_stock() {
        return estado_stock;
    }

    public void setEstado_stock(String estado_stock) {
        this.estado_stock = estado_stock;
    }
}