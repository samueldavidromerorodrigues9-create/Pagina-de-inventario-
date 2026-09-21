package Modelos;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class InventarioDAO {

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
            System.out.println("Error ClassNotFound en InventarioDAO: " + ex.getMessage());
        } catch (SQLException ex) {
            System.out.println("Error SQLException en InventarioDAO: " + ex.getMessage());
        }
        return con;
    }

    public String registrarProducto(InventarioVO invVO) {
        String mensaje = "";
        String sql = "INSERT INTO productos (codigo_sku, nombre, categoria_id, precio_compra, precio_venta, stock, stock_minimo) VALUES (?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection con = obtenerConexion();
             PreparedStatement pst = con.prepareStatement(sql)) {
            
            if (con == null) {
                return "Error de conexión con la base de datos.";
            }

            pst.setString(1, invVO.getCodigo_sku());
            pst.setString(2, invVO.getNombre());
            pst.setInt(3, invVO.getCategoria_id());
            pst.setDouble(4, invVO.getPrecio_compra());
            pst.setDouble(5, invVO.getPrecio_venta());
            pst.setInt(6, invVO.getStock());
            pst.setInt(7, invVO.getStock_minimo());
            
            pst.executeUpdate();
            mensaje = "Artefacto " + invVO.getNombre() + " registrado exitosamente.";
        } catch (SQLException ex) {
            ex.printStackTrace();
            mensaje = "Error al registrar el producto: " + ex.getMessage();
        }
        return mensaje;
    }

    public InventarioVO findBySku(String sku) {
        InventarioVO invVO = null;
        String sql = "SELECT * FROM productos WHERE codigo_sku = ?";
        
        try (Connection con = obtenerConexion();
             PreparedStatement pst = con.prepareStatement(sql)) {
            
            if (con == null) return null;

            pst.setString(1, sku);
            try (ResultSet rs = pst.executeQuery()) {
                if (rs.next()) {
                    invVO = new InventarioVO();
                    invVO.setId(rs.getInt("id"));
                    invVO.setCodigo_sku(rs.getString("codigo_sku"));
                    invVO.setNombre(rs.getString("nombre"));
                    invVO.setCategoria_id(rs.getInt("categoria_id"));
                    invVO.setPrecio_compra(rs.getDouble("precio_compra"));
                    invVO.setPrecio_venta(rs.getDouble("precio_venta"));
                    invVO.setStock(rs.getInt("stock"));
                    invVO.setStock_minimo(rs.getInt("stock_minimo"));
                    invVO.setEstado_stock(rs.getString("estado_stock"));
                }
            }
        } catch (SQLException ex) {
            ex.printStackTrace();
        }
        return invVO;
    }

    public List<InventarioVO> listarProductos() {
        List<InventarioVO> lista = new ArrayList<>();
        String sql = "SELECT * FROM productos";
        
        try (Connection con = obtenerConexion();
             PreparedStatement pst = con.prepareStatement(sql);
             ResultSet rs = pst.executeQuery()) {
            
            if (con == null) return lista;

            while (rs.next()) {
                InventarioVO invVO = new InventarioVO();
                invVO.setId(rs.getInt("id"));
                invVO.setCodigo_sku(rs.getString("codigo_sku"));
                invVO.setNombre(rs.getString("nombre"));
                invVO.setCategoria_id(rs.getInt("categoria_id"));
                invVO.setPrecio_compra(rs.getDouble("precio_compra"));
                invVO.setPrecio_venta(rs.getDouble("precio_venta"));
                invVO.setStock(rs.getInt("stock"));
                invVO.setStock_minimo(rs.getInt("stock_minimo"));
                invVO.setEstado_stock(rs.getString("estado_stock"));
                lista.add(invVO);
            }
        } catch (SQLException ex) {
            ex.printStackTrace();
        }
        return lista;
    }

    public String actualizarProducto(InventarioVO invVO) {
        String mensaje = "";
        String sql = "UPDATE productos SET nombre = ?, categoria_id = ?, precio_compra = ?, precio_venta = ?, stock = ?, stock_minimo = ? WHERE codigo_sku = ?";
        
        try (Connection con = obtenerConexion();
             PreparedStatement pst = con.prepareStatement(sql)) {
            
            if (con == null) {
                return "Error de conexión con la base de datos.";
            }

            pst.setString(1, invVO.getNombre());
            pst.setInt(2, invVO.getCategoria_id());
            pst.setDouble(3, invVO.getPrecio_compra());
            pst.setDouble(4, invVO.getPrecio_venta());
            pst.setInt(5, invVO.getStock());
            pst.setInt(6, invVO.getStock_minimo());
            pst.setString(7, invVO.getCodigo_sku());
            
            pst.executeUpdate();
            mensaje = "Artefacto " + invVO.getNombre() + " actualizado exitosamente.";
        } catch (SQLException ex) {
            ex.printStackTrace();
            mensaje = "Error al actualizar el producto: " + ex.getMessage();
        }
        return mensaje;
    }

    public String eliminarProducto(String sku) {
        String mensaje = "";
        String sql = "DELETE FROM productos WHERE codigo_sku = ?";
        
        try (Connection con = obtenerConexion();
             PreparedStatement pst = con.prepareStatement(sql)) {
            
            if (con == null) {
                return "Error de conexión con la base de datos.";
            }

            pst.setString(1, sku);
            pst.executeUpdate();
            mensaje = "Artefacto eliminado exitosamente del inventario.";
        } catch (SQLException ex) {
            ex.printStackTrace();
            mensaje = "Error al eliminar el producto: " + ex.getMessage();
        }
        return mensaje;
    }

    public int contarTotalProductos() {
        int total = 0;
        String sql = "SELECT COUNT(*) FROM productos";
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

    public int contarStockBajo() {
        int total = 0;
        String sql = "SELECT COUNT(*) FROM productos WHERE stock <= stock_minimo";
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

    public double calcularValorInventario() {
        double valorTotal = 0.0;
        String sql = "SELECT SUM(stock * precio_compra) FROM productos";
        try (Connection con = obtenerConexion();
             PreparedStatement pst = con.prepareStatement(sql);
             ResultSet rs = pst.executeQuery()) {
            if (rs.next()) {
                valorTotal = rs.getDouble(1);
            }
        } catch (SQLException ex) {
            ex.printStackTrace();
        }
        return valorTotal;
    }
}