package Modelos;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class CategoriaDAO {

    // Método de conexión limpia por JDBC Directo
    private Connection obtenerConexion() {
        Connection con = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/inventario_lagos_h?useSSL=false&serverTimezone=UTC", 
                "root", 
                "zSTxdESiPi09@-@LyJ"
            );
        } catch (ClassNotFoundException | SQLException ex) {
            System.out.println("❌ Error al conectar en CategoriaDAO: " + ex.getMessage());
        }
        return con;
    }

    // Método para listar todas las categorías
    public List<CategoriaVO> listarCategorias() {
        List<CategoriaVO> lista = new ArrayList<>();
        String sql = "SELECT id, nombre, descripcion, imagen FROM categorias";
        
        try (Connection con = obtenerConexion();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            
            if (con == null) return lista;

            while (rs.next()) {
                CategoriaVO cat = new CategoriaVO();
                cat.setId(rs.getInt("id"));
                cat.setNombre(rs.getString("nombre"));
                cat.setDescripcion(rs.getString("descripcion"));
                cat.setImagen(rs.getString("imagen"));
                lista.add(cat);
            }
        } catch (SQLException e) {
            System.out.println("❌ Error al listar categorías: " + e.getMessage());
            e.printStackTrace();
        }
        return lista;
    }

    // Método para registrar una nueva categoría
    public boolean registrarCategoria(CategoriaVO catVO) {
        String sql = "INSERT INTO categorias (nombre, descripcion, imagen) VALUES (?, ?, ?)";
        
        try (Connection con = obtenerConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            if (con == null) return false;

            ps.setString(1, catVO.getNombre());
            ps.setString(2, catVO.getDescripcion());
            ps.setString(3, catVO.getImagen());
            ps.executeUpdate();
            return true;
        } catch (SQLException e) {
            System.out.println("❌ Error al registrar categoría: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    // Método para actualizar una categoría existente
    public boolean actualizarCategoria(CategoriaVO catVO) {
        String sql = "UPDATE categorias SET nombre = ?, descripcion = ?, imagen = ? WHERE id = ?";
        
        try (Connection con = obtenerConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            if (con == null) return false;

            ps.setString(1, catVO.getNombre());
            ps.setString(2, catVO.getDescripcion());
            ps.setString(3, catVO.getImagen());
            ps.setInt(4, catVO.getId());
            ps.executeUpdate();
            return true;
        } catch (SQLException e) {
            System.out.println("❌ Error al actualizar categoría: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    // Método para eliminar una categoría por su ID
    public boolean eliminarCategoria(int id) {
        String sql = "DELETE FROM categorias WHERE id = ?";
        
        try (Connection con = obtenerConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            if (con == null) return false;

            ps.setInt(1, id);
            ps.executeUpdate();
            return true;
        } catch (SQLException e) {
            System.out.println("❌ Error al eliminar categoría: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
}