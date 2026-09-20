package Modelos;

public class VentaVO {
    private int id;
    private String nro_factura;
    private String cliente;
    private String metodo_pago;
    private double total_pagado;
    private String fecha;
    private String artefacto;
    private int cantidad;

    public VentaVO() {}

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getNro_factura() { return nro_factura; }
    public void setNro_factura(String nro_factura) { this.nro_factura = nro_factura; }

    public String getCliente() { return cliente; }
    public void setCliente(String cliente) { this.cliente = cliente; }

    public String getMetodo_pago() { return metodo_pago; }
    public void setMetodo_pago(String metodo_pago) { this.metodo_pago = metodo_pago; }

    public double getTotal_pagado() { return total_pagado; }
    public void setTotal_pagado(double total_pagado) { this.total_pagado = total_pagado; }

    public String getFecha() { return fecha; }
    public void setFecha(String fecha) { this.fecha = fecha; }

    public String getArtefacto() { return artefacto; }
    public void setArtefacto(String artefacto) { this.artefacto = artefacto; }

    public int getCantidad() { return cantidad; }
    public void setCantidad(int cantidad) { this.cantidad = cantidad; }
}