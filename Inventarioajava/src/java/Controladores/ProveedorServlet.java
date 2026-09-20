package Controladores;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import Modelos.ProveedorDAO;
import Modelos.ProveedorVO;

@WebServlet("/ProveedorServlet")
public class ProveedorServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        String accion = request.getParameter("accion");
        ProveedorDAO dao = new ProveedorDAO();

        if (accion != null) {
            if (accion.equals("registrar")) {
                String nombre = request.getParameter("nombre_empresa");
                String categoria = request.getParameter("categoria_suministrada");
                String telefono = request.getParameter("telefono");
                String email = request.getParameter("email");
                String estado = request.getParameter("estado");

                ProveedorVO vo = new ProveedorVO();
                vo.setNombre_empresa(nombre);
                vo.setCategoria_suministrada(categoria);
                vo.setTelefono(telefono);
                vo.setEmail(email);
                vo.setEstado(estado);

                dao.registrarProveedor(vo);
                response.sendRedirect("proveedores.jsp?registro=exito");
                return;

            } else if (accion.equals("actualizar")) {
                int id = Integer.parseInt(request.getParameter("id"));
                String nombre = request.getParameter("nombre_empresa");
                String categoria = request.getParameter("categoria_suministrada");
                String telefono = request.getParameter("telefono");
                String email = request.getParameter("email");
                String estado = request.getParameter("estado");

                ProveedorVO vo = new ProveedorVO(id, nombre, categoria, telefono, email, estado);
                dao.actualizarProveedor(vo);
                response.sendRedirect("proveedores.jsp?registro=actualizado");
                return;

            } else if (accion.equals("eliminar")) {
                int id = Integer.parseInt(request.getParameter("id"));
                dao.eliminarProveedor(id);
                response.sendRedirect("proveedores.jsp?registro=eliminado");
                return;
            }
        }

        response.sendRedirect("proveedores.jsp");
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
}