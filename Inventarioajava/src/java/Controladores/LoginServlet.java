package Controladores;

import Recurso.Conexion;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");

        // Capturamos los datos enviados desde index.jsp
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        // Consulta en la tabla 'usuarios'
        String sql = "SELECT * FROM usuarios WHERE email = ? AND password = ?";

        try {
            // Instanciamos la conexión con la contraseña correcta de tu base de datos
            Conexion conexionObj = new Conexion("localhost", "inventario_lagos_h", "root", "zSTxdESiPi09@-@LyJ");
            Connection con = conexionObj.getConexion();

            // Validación de seguridad por si la conexión falla
            if (con == null) {
                response.sendRedirect("index.jsp?error=sql");
                return;
            }

            try (PreparedStatement pstmt = con.prepareStatement(sql)) {
                pstmt.setString(1, email);
                pstmt.setString(2, password);

                try (ResultSet rs = pstmt.executeQuery()) {
                    if (rs.next()) {
                        // Credenciales correctas: Creamos sesión y mandamos al inventario
                        HttpSession session = request.getSession();
                        session.setAttribute("usuarioNombre", rs.getString("email"));
                        response.sendRedirect("Inventario.jsp");
                    } else {
                        // Credenciales incorrectas: Regresamos al index con error
                        response.sendRedirect("index.jsp?error=credenciales");
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect("index.jsp?error=sql");
        }
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }
}