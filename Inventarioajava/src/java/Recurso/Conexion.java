/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Recurso;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 *
 * @author kenny
 */
public class Conexion {
    // Definimos Atributos
    private String ip = "localhost"; 
    private String bd = "inventario_lagos_h"; // <-- CAMBIA ESTO por el nombre real de tu BD en MySQL
    private String usuario = "root"; 
    private String clave = "zSTxdESiPi09@-@LyJ"; // Pon tu contraseña si la tienes, o déjalo en blanco si no
    private String url; 
    public Connection con; 

    // Constructor vacío optimizado para evitar errores nulos
    public Conexion() {
        try {
            url = "jdbc:mysql://" + ip + ":3306/" + bd + "?useSSL=false&serverTimezone=UTC";
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(url, usuario, clave);
        } catch (ClassNotFoundException | SQLException ex) {
            System.out.println("Error de conexión a la base de datos: " + ex.getMessage());
        }
    }

    // Constructor con parámetros
    public Conexion(String ip, String bd, String usuario, String clave) {
        try {
            this.ip = ip;
            this.bd = bd;
            this.usuario = usuario;
            this.clave = clave;
            url = "jdbc:mysql://" + ip + ":3306/" + bd + "?useSSL=false&serverTimezone=UTC";
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(url, usuario, clave);
        } catch (ClassNotFoundException | SQLException ex) {
            System.out.println("Error al registrar el driver o conectar: " + ex.getMessage());
        }
    }

    // Método que usa tu CategoriaDAO
    public Connection getConnection() {
        return con;
    }

    // Método alternativo por si alguna otra clase usa getConexion()
    public Connection getConexion() {
        return con;
    }

    // Método para cerrar la conexión de forma segura
    public Connection cerrarConexion() {
        try {
            if (con != null) {
                con.close();
            }
        } catch (SQLException ex) {
            Logger.getLogger(Conexion.class.getName()).log(Level.SEVERE, null, ex);
        }
        con = null;
        return con;
    }
}