package Modelos;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class VentaDAO {

    private Connection obtenerConexion() {
        Connection con = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/inventario_lagos_h?useSSL=false&serverTimezone=UTC", 
                "root", 
                "zSTxdESiPi09@-@LyJ"
            );
        } catch (ClassNotFoundException ex) {
            System.out.println("Error ClassNotFound en VentaDAO: " + ex.getMessage());
        } catch (SQLException ex) {
            System.out.println("Error SQLException en VentaDAO: " + ex.getMessage());
        }
        return con;
    }

    public List<VentaVO> listarVentas() {
        List<VentaVO> lista = new ArrayList();
        // Mapeo exacto con la columna 'numero_factura' de tu base de datos
        String sql = "SELECT v.id, v.numero_factura, v.nombre_cliente, v.metodo_pago, v.total_pagado, v.fecha_venta, " +
                     "IFNULL(p.nombre, 'Artefacto General') AS artefacto, IFNULL(d.cantidad, 0) AS cantidad " +
                     "FROM ventas v " +
                     "LEFT JOIN detalle_ventas d ON v.id = d.venta_id " +
                     "LEFT JOIN productos p ON d.producto_id = p.id " +
                     "ORDER BY v.id DESC";
        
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
            ex.printStackTrace();
        }
        return lista;
    }

    public boolean registrarVenta(VentaVO venta, String skuProducto, int cantidad, double precioUnitario) {
        // Usamos 'numero_factura' tal cual está definido en tu base de datos MySQL
        String sqlVenta = "INSERT INTO ventas (numero_factura, nombre_cliente, metodo_pago, total_pagado) VALUES (?, ?, ?, ?)";
        String sqlDetalle = "INSERT INTO detalle_ventas (venta_id, producto_id, cantidad, precio_unitario, subtotal) VALUES (?, ?, ?, ?, ?)";
        String sqlBuscarProducto = "SELECT id, stock FROM productos WHERE TRIM(codigo_sku) = TRIM(?)";
        String sqlUpdateStock = "UPDATE productos SET stock = stock - ? WHERE id = ? AND stock >= ?";

        Connection con = obtenerConexion();
        if (con == null) {
            System.out.println("❌ Error: Conexión nula en VentaDAO.");
            return false;
        }

        try {
            con.setAutoCommit(false); // Iniciar transacción segura

            int productoId = -1;
            int stockActual = 0;

            // 1. Buscar el ID del producto y su stock actual usando el SKU exacto
            try (PreparedStatement pstProd = con.prepareStatement(sqlBuscarProducto)) {
                pstProd.setString(1, skuProducto != null ? skuProducto.trim() : "");
                try (ResultSet rs = pstProd.executeQuery()) {
                    if (rs.next()) {
                        productoId = rs.getInt("id");
                        stockActual = rs.getInt("stock");
                    }
                }
            }

            // Validación de existencia y stock suficiente
            if (productoId == -1 || stockActual < cantidad) {
                con.rollback();
                System.out.println("❌ Producto no encontrado o stock insuficiente para el SKU: " + skuProducto);
                return false;
            }

            // 2. Descontar el stock de la tabla productos
            try (PreparedStatement pstStock = con.prepareStatement(sqlUpdateStock)) {
                pstStock.setInt(1, cantidad);
                pstStock.setInt(2, productoId);
                pstStock.setInt(3, cantidad);
                int filas = pstStock.executeUpdate();
                if (filas == 0) {
                    con.rollback();
                    return false;
                }
            }

            // 3. Insertar la cabecera en la tabla ventas usando 'numero_factura' y capturar el ID generado
            int ventaId = -1;
            try (PreparedStatement pstVenta = con.prepareStatement(sqlVenta, Statement.RETURN_GENERATED_KEYS)) {
                pstVenta.setString(1, venta.getNro_factura());
                pstVenta.setString(2, venta.getCliente());
                pstVenta.setString(3, venta.getMetodo_pago());
                pstVenta.setDouble(4, venta.getTotal_pagado());
                pstVenta.executeUpdate();

                try (ResultSet keys = pstVenta.getGeneratedKeys()) {
                    if (keys.next()) {
                        ventaId = keys.getInt(1);
                    }
                }
            }

            if (ventaId == -1) {
                con.rollback();
                return false;
            }

            // 4. Insertar el registro en la tabla detalle_ventas
            double subtotal = precioUnitario * cantidad;
            try (PreparedStatement pstDetalle = con.prepareStatement(sqlDetalle)) {
                pstDetalle.setInt(1, ventaId);
                pstDetalle.setInt(2, productoId);
                pstDetalle.setInt(3, cantidad);
                pstDetalle.setDouble(4, precioUnitario);
                pstDetalle.setDouble(5, subtotal);
                pstDetalle.executeUpdate();
            }

            con.commit();
            return true;
        } catch (SQLException ex) {
            try { con.rollback(); } catch (SQLException e) { e.printStackTrace(); }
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
    public boolean eliminarVenta(int idVenta) {
        // Como la tabla 'detalle_ventas' tiene un ON DELETE CASCADE con 'ventas', 
        // al eliminar la venta de la tabla 'ventas', sus detalles se borran automáticamente.
        String sql = "DELETE FROM ventas WHERE id = ?";
        
        try (Connection con = obtenerConexion();
             PreparedStatement pst = con.prepareStatement(sql)) {
            
            if (con == null) return false;
            
            pst.setInt(1, idVenta);
            int filasAfectadas = pst.executeUpdate();
            return filasAfectadas > 0;
            
        } catch (SQLException ex) {
            ex.printStackTrace();
            return false;
        }
    }
}