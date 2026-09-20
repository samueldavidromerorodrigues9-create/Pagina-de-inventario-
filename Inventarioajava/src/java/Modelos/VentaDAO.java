package Modelos;

import Recurso.Conexion;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class VentaDAO {

    private Connection obtenerConexion() {
        try {
            Conexion conexion = new Conexion("localhost", "inventario_lagos_h", "root", "zSTxdESiPi09@-@LyJ");
            Connection con = conexion.getConexion();
            if (con == null) {
                System.out.println("❌ ERROR CRÍTICO: La conexión a 'inventario_lagos_h' devolvió NULL.");
            }
            return con;
        } catch (Exception e) {
            System.out.println("❌ Excepción al intentar conectar: " + e.getMessage());
            e.printStackTrace();
            return null;
        }
    }

    public List<VentaVO> listarVentas() {
        List<VentaVO> lista = new ArrayList<>();
        String sql = "SELECT v.id, v.numero_factura, v.nombre_cliente, v.metodo_pago, v.total_pagado, v.fecha_venta, " +
                     "IFNULL(d.artefacto, 'Sin detalle') AS artefacto, IFNULL(d.cantidad, 0) AS cantidad " +
                     "FROM ventas v LEFT JOIN detalle_ventas d ON v.numero_factura = d.numero_factura ORDER BY v.id DESC";
        
        try (Connection con = obtenerConexion();
             PreparedStatement pst = con.prepareStatement(sql);
             ResultSet rs = pst.executeQuery()) {
            
            if (con == null) return lista;

            while (rs.next()) {
                VentaVO vo = new VentaVO();
                vo.setId(rs.getInt("id"));
                vo.setNro_factura(rs.getString("numero_factura"));
                vo.setCliente(rs.getString("nombre_cliente"));
                vo.setMetodo_pago(rs.getString("metodo_pago"));
                vo.setTotal_pagado(rs.getDouble("total_pagado"));
                vo.setFecha(rs.getString("fecha_venta"));
                vo.setArtefacto(rs.getString("artefacto"));
                vo.setCantidad(rs.getInt("cantidad"));
                lista.add(vo);
            }
        } catch (SQLException ex) {
            System.out.println("❌ Error en SQL al listar ventas: " + ex.getMessage());
            ex.printStackTrace();
        }
        return lista;
    }

    public boolean registrarVenta(VentaVO venta, String skuProducto, int cantidad, String artefactoNombre) {
        String sqlVenta = "INSERT INTO ventas (numero_factura, nombre_cliente, metodo_pago, total_pagado) VALUES (?, ?, ?, ?)";
        String sqlDetalle = "INSERT INTO detalle_ventas (numero_factura, artefacto, cantidad) VALUES (?, ?, ?)";
        String sqlUpdateStock = "UPDATE productos SET stock = stock - ? WHERE codigo_sku = ? AND stock >= ?";

        Connection con = obtenerConexion();
        if (con == null) {
            System.out.println("❌ Falló el registro: Conexión nula.");
            return false;
        }

        try {
            con.setAutoCommit(false); // Iniciar transacción

            // 1. Descontar stock
            try (PreparedStatement pstStock = con.prepareStatement(sqlUpdateStock)) {
                pstStock.setInt(1, cantidad);
                pstStock.setString(2, skuProducto);
                pstStock.setInt(3, cantidad);
                int filasAfectadas = pstStock.executeUpdate();
                if (filasAfectadas == 0) {
                    con.rollback();
                    System.out.println("❌ Error: Stock insuficiente o SKU de producto inválido (" + skuProducto + ").");
                    return false;
                }
            }

            // 2. Registrar cabecera en ventas
            try (PreparedStatement pstVenta = con.prepareStatement(sqlVenta)) {
                pstVenta.setString(1, venta.getNro_factura());
                pstVenta.setString(2, venta.getCliente());
                pstVenta.setString(3, venta.getMetodo_pago());
                pstVenta.setDouble(4, venta.getTotal_pagado());
                pstVenta.executeUpdate();
            }

            // 3. Registrar detalle en detalle_ventas
            try (PreparedStatement pstDetalle = con.prepareStatement(sqlDetalle)) {
                pstDetalle.setString(1, venta.getNro_factura());
                pstDetalle.setString(2, artefactoNombre);
                pstDetalle.setInt(3, cantidad);
                pstDetalle.executeUpdate();
            }

            con.commit();
            System.out.println("✅ ¡Venta registrada y stock descontado exitosamente en MySQL!");
            return true;
        } catch (SQLException ex) {
            try { 
                con.rollback(); 
                System.out.println("🔄 Se ejecutó rollback por un error SQL.");
            } catch (SQLException e) { 
                e.printStackTrace(); 
            }
            System.out.println("❌ Excepción SQL al registrar venta: " + ex.getMessage());
            ex.printStackTrace();
            return false;
        } finally {
            try { 
                con.setAutoCommit(true); 
                con.close(); 
            } catch (SQLException e) { 
                e.printStackTrace(); 
            }
        }
    }

    public double calcularVentasDelDia() {
        double total = 0.0;
        String sql = "SELECT SUM(total_pagado) FROM ventas WHERE DATE(fecha_venta) = CURDATE()";
        try (Connection con = obtenerConexion();
             PreparedStatement pst = con.prepareStatement(sql);
             ResultSet rs = pst.executeQuery()) {
            if (rs.next()) {
                total = rs.getDouble(1);
            }
        } catch (SQLException ex) {
            ex.printStackTrace();
        }
        return total;
    }

    public int contarTotalFacturas() {
        int total = 0;
        String sql = "SELECT COUNT(*) FROM ventas";
        try (Connection con = obtenerConexion();
             PreparedStatement pst = con.prepareStatement(sql);
             ResultSet rs = pst.executeQuery()) {
            if (rs.next()) {
                total = rs.getInt(1);
            }
        } catch (SQLException ex) {
            ex.printStackTrace();
        }
        return total;
    }
}