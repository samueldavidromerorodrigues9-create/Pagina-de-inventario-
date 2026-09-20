package Recurso;

import java.sql.Connection;
import java.sql.SQLException;

public class TestConexion {
    public static void main(String[] args) {
        System.out.println("Intentando conectar a la base de datos...");
        try {
            Conexion conexionObj = new Conexion("localhost", "inventario_lagos_h", "root", "zSTxdESiPi09@-@LyJ");
            Connection con = conexionObj.getConexion();
            
            if (con != null && !con.isClosed()) {
                System.out.println("¡CONEXIÓN EXITOSA! La base de datos respondió correctamente.");
            } else {
                System.out.println("La conexión devolvió null.");
            }
        } catch (SQLException e) {
            System.out.println("¡ERROR DE CONEXIÓN DETECTADO!");
            e.printStackTrace();
        }
    }
}