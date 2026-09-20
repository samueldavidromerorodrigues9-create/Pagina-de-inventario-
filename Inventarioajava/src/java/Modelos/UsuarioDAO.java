/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Modelos;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.sql.Statement;
/**
 *
 * @author kenny
 */
public class UsuarioDAO {
   private static Connection con;
    
  public UsuarioDAO() {
    try {
        Recurso.Conexion conexion = new Recurso.Conexion("localhost", "inventario_lagos_h", "root", "zSTxdESiPi09@-@LyJ");
        con = conexion.getConexion();
    } catch (SQLException ex) {
        System.out.println("Error al conectar: " + ex.getMessage());
    }
}
    public boolean validarUsuario(String email, String password_hash){
    boolean encontro=false;
    String sql= "select * from usuarios where email=? and password=?";
     PreparedStatement ps;
       try {
           ps= con.prepareStatement(sql);
           ps.setString(1, email);
           ps.setString(2, password_hash);
           ResultSet rs = ps.executeQuery();
           if(rs.next()){
               encontro=true;
           }
       } catch (SQLException ex) {
           System.getLogger(UsuarioDAO.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
       }
       return encontro;
    }
    
}

