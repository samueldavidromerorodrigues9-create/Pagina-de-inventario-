package Modelos;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class RegistroDAO {
    private static Connection com;
    
    public RegistroDAO(){
        try {
            Recurso.Conexion conexion = new Recurso.Conexion("localhost", "inventario_lagos_h", "root", "zSTxdESiPi09@-@LyJ");
            com = conexion.getConexion();
        } catch (SQLException ex) {
            System.out.println("Error al conectar: " + ex.getMessage());
        }
    }

    public String RegistrarUsuario(RegistroVO registroVO){
        PreparedStatement pstRegistro = null;
        PreparedStatement pstLogin = null;
        String mensaje = "";        
        
        try {
            com.setAutoCommit(false); // Iniciar transacción segura

            // 1. Insertar en la tabla registros_de_usuario
            String sqlRegistro = "INSERT INTO registros_de_usuario(nombre, email, password, rol) VALUES(?,?,?,?);";
            pstRegistro = com.prepareStatement(sqlRegistro);
            pstRegistro.setString(1, registroVO.getNombre_completo());
            pstRegistro.setString(2, registroVO.getEmail());
            pstRegistro.setString(3, registroVO.getPassword());
            pstRegistro.setString(4, "Usuario");
            pstRegistro.executeUpdate();

            // 2. Insertar en la tabla usuarios
            String sqlLogin = "INSERT INTO usuarios(nombre_completo, email, password, rol) VALUES(?,?,?,?);";
            pstLogin = com.prepareStatement(sqlLogin);
            pstLogin.setString(1, registroVO.getNombre_completo());
            pstLogin.setString(2, registroVO.getEmail());
            pstLogin.setString(3, registroVO.getPassword());
            pstLogin.setString(4, "Usuario");
            pstLogin.executeUpdate();

            com.commit();
            mensaje = "Usuario " + registroVO.getEmail() + " registrado satisfactoriamente";
            System.out.println("¡Usuario registrado con éxito en ambas tablas!");

        } catch (SQLException ex) {
            if (com != null) {
                try { com.rollback(); } catch (SQLException e) { System.out.println("Error en rollback: " + e.getMessage()); }
            }
            ex.printStackTrace();
            mensaje = "NO se pudo registrar el usuario: " + ex.getMessage();
        } finally {
            try {
                if (com != null) com.setAutoCommit(true);
                if (pstRegistro != null) pstRegistro.close();
                if (pstLogin != null) pstLogin.close();
            } catch (SQLException ex) {
                System.out.println("Error cerrando conexiones: " + ex.getMessage());
            }
        }
        return mensaje;
    }

    public RegistroVO findbyprimarykey(String email){
        RegistroVO registroVO = null;
        String sql = "SELECT * FROM registros_de_usuario WHERE email = ?";
        try {
            PreparedStatement pst = com.prepareStatement(sql);
            pst.setString(1, email);
            ResultSet rs = pst.executeQuery();
            if(rs.next()){
                registroVO = new RegistroVO();
                registroVO.setNombre_completo(rs.getString("nombre"));
                registroVO.setEmail(rs.getString("email"));
            }
        } catch (SQLException ex) {
            ex.printStackTrace();
        }
        return registroVO;
    }
}