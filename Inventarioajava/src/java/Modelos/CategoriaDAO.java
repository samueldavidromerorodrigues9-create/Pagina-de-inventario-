package Modelos;

import Recurso.Conexion;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class CategoriaDAO {
    Connection con;
    Conexion cn = new Conexion();
    PreparedStatement ps;
    ResultSet rs;

    // Método para listar todas las categorías (ideal para el catálogo)
    public List<CategoriaVO> listarCategorias() {
        List<CategoriaVO> lista = new ArrayList<>();
        String sql = "SELECT id, nombre, descripcion, imagen FROM categorias";
        try {
            con = cn.getConnection();
            ps = con.prepareStatement(sql);
            rs = ps.executeQuery();
            while (rs.next()) {
                CategoriaVO cat = new CategoriaVO();
                cat.setId(rs.getInt("id"));
                cat.setNombre(rs.getString("nombre"));
                cat.setDescripcion(rs.getString("descripcion"));
                cat.setImagen(rs.getString("imagen"));
                lista.add(cat);
            }
        } catch (SQLException e) {
            System.out.println("Error al listar categorías para el catálogo: " + e.getMessage());
        } finally {
            cerrarConexiones();
        }
        return lista;
    }

    // Método para registrar una nueva categoría
    public boolean registrarCategoria(CategoriaVO catVO) {
        String sql = "INSERT INTO categorias (nombre, descripcion, imagen) VALUES (?, ?, ?)";
        try {
            con = cn.getConnection();
            ps = con.prepareStatement(sql);
            ps.setString(1, catVO.getNombre());
            ps.setString(2, catVO.getDescripcion());
            ps.setString(3, catVO.getImagen());
            ps.executeUpdate();
            return true;
        } catch (SQLException e) {
            System.out.println("Error al registrar categoría: " + e.getMessage());
            return false;
        } finally {
            cerrarConexiones();
        }
    }

    // Método para actualizar una categoría existente
    public boolean actualizarCategoria(CategoriaVO catVO) {
        String sql = "UPDATE categorias SET nombre = ?, descripcion = ?, imagen = ? WHERE id = ?";
        try {
            con = cn.getConnection();
            ps = con.prepareStatement(sql);
            ps.setString(1, catVO.getNombre());
            ps.setString(2, catVO.getDescripcion());
            ps.setString(3, catVO.getImagen());
            ps.setInt(4, catVO.getId());
            ps.executeUpdate();
            return true;
        } catch (SQLException e) {
            System.out.println("Error al actualizar categoría: " + e.getMessage());
            return false;
        } finally {
            cerrarConexiones();
        }
    }

    // Método para eliminar una categoría por su ID
    public boolean eliminarCategoria(int id) {
        String sql = "DELETE FROM categorias WHERE id = ?";
        try {
            con = cn.getConnection();
            ps = con.prepareStatement(sql);
            ps.setInt(1, id);
            ps.executeUpdate();
            return true;
        } catch (SQLException e) {
            System.out.println("Error al eliminar categoría: " + e.getMessage());
            return false;
        } finally {
            cerrarConexiones();
        }
    }

    // Método auxiliar para liberar los recursos de la base de datos de forma segura
    private void cerrarConexiones() {
        try {
            if (rs != null) rs.close();
            if (ps != null) ps.close();
            if (con != null) con.close();
        } catch (SQLException e) {
            System.out.println("Error al cerrar conexiones: " + e.getMessage());
        }
    }
}