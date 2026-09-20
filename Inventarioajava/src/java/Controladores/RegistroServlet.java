package Controladores;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import Modelos.RegistroDAO;
import Modelos.RegistroVO;

@WebServlet("/RegistroServlet")
public class RegistroServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        String mensaje = "";

        String nombre = request.getParameter("nombre");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if (nombre != null && email != null && password != null && 
            !nombre.trim().isEmpty() && !email.trim().isEmpty() && !password.trim().isEmpty()) {

            RegistroDAO registroDAO = new RegistroDAO();
            RegistroVO registroVO = registroDAO.findbyprimarykey(email);

            if (registroVO == null) {
                registroVO = new RegistroVO();
                registroVO.setNombre_completo(nombre);
                registroVO.setEmail(email);
                registroVO.setPassword(password);

                mensaje = registroDAO.RegistrarUsuario(registroVO);
                
                response.sendRedirect("index.jsp?registro=exito");
                return;
            } else {
                mensaje = "El correo ya se encuentra registrado: " + email;
            }
        } else {
            mensaje = "Por favor complete todos los campos.";
        }

        request.setAttribute("mensaje", mensaje);
        request.getRequestDispatcher("RegistrosUs.jsp").forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    public String getServletInfo() {
        return "RegistroServlet para Lagos H";
    }
}