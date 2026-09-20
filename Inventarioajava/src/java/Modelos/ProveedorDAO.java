package Modelos;

import Recurso.Conexion;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ProveedorDAO {
    Connection con;
    
    // Método para listar todos los proveedores
    public List<ProveedorVO> listarProveedores() {
        List<ProveedorVO> lista = new ArrayList<>();
        String sql = "SELECT * FROM proveedores";
        try {
            Conexion cn = new Conexion("localhost", "inventario_lagos_h", "root", "zSTxdESiPi09@-@LyJ");
            con = cn.getConnection();
            if (con != null) {
                PreparedStatement pst = con.prepareStatement(sql);
                ResultSet rs = pst.executeQuery();
                while (rs.next()) {
                    ProveedorVO prov = new ProveedorVO();
                    prov.setId(rs.getInt("id"));
                    prov.setNombre_empresa(rs.getString("nombre_empresa"));
                    prov.setCategoria_suministrada(rs.getString("categoria_suministrada"));
                    prov.setTelefono(rs.getString("telefono"));
                    prov.setEmail(rs.getString("email"));
                    prov.setEstado(rs.getString("estado"));
                    lista.add(prov);
                }
            }
        } catch (SQLException ex) {
            System.out.println("Error al listar proveedores: " + ex.getMessage());
        } finally {
            cerrarConexion();
        }
        return lista;
    }

    // Método para registrar proveedor
    public boolean registrarProveedor(ProveedorVO prov) {
        String sql = "INSERT INTO proveedores (nombre_empresa, categoria_suministrada, telefono, email, estado) VALUES (?, ?, ?, ?, ?)";
        try {
            Conexion cn = new Conexion("localhost", "inventario_lagos_h", "root", "zSTxdESiPi09@-@LyJ");
            con = cn.getConnection();
            if (con != null) {
                PreparedStatement pst = con.prepareStatement(sql);
                pst.setString(1, prov.getNombre_empresa());
                pst.setString(2, prov.getCategoria_suministrada());
                pst.setString(3, prov.getTelefono());
                pst.setString(4, prov.getEmail());
                pst.setString(5, prov.getEstado() != null ? prov.getEstado() : "Confiable");
                pst.executeUpdate();
                return true;
            }
        } catch (SQLException ex) {
            System.out.println("Error al registrar proveedor: " + ex.getMessage());
        } finally {
            cerrarConexion();
        }
        return false;
    }

    // Método para actualizar proveedor
    public boolean actualizarProveedor(ProveedorVO prov) {
        String sql = "UPDATE proveedores SET nombre_empresa = ?, categoria_suministrada = ?, telefono = ?, email = ?, estado = ? WHERE id = ?";
        try {
            Conexion cn = new Conexion("localhost", "inventario_lagos_h", "root", "zSTxdESiPi09@-@LyJ");
            con = cn.getConnection();
            if (con != null) {
                PreparedStatement pst = con.prepareStatement(sql);
                pst.setString(1, prov.getNombre_empresa());
                pst.setString(2, prov.getCategoria_suministrada());
                pst.setString(3, prov.getTelefono());
                pst.setString(4, prov.getEmail());
                pst.setString(5, prov.getEstado());
                pst.setInt(6, prov.getId());
                pst.executeUpdate();
                return true;
            }
        } catch (SQLException ex) {
            System.out.println("Error al actualizar proveedor: " + ex.getMessage());
        } finally {
            cerrarConexion();
        }
        return false;
    }

    // Método para eliminar proveedor
    public boolean eliminarProveedor(int id) {
        String sql = "DELETE FROM proveedores WHERE id = ?";
        try {
            Conexion cn = new Conexion("localhost", "inventario_lagos_h", "root", "zSTxdESiPi09@-@LyJ");
            con = cn.getConnection();
            if (con != null) {
                PreparedStatement pst = con.prepareStatement(sql);
                pst.setInt(1, id);
                pst.executeUpdate();
                return true;
            }
        } catch (SQLException ex) {
            System.out.println("Error al eliminar proveedor: " + ex.getMessage());
        } finally {
            cerrarConexion();
        }
        return false;
    }

    private void cerrarConexion() {
        try {
            if (con != null) con.close();
        } catch (SQLException ex) {
            System.out.println("Error cerrando conexión: " + ex.getMessage());
        }
    }
}