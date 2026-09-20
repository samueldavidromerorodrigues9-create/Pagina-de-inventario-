package Controladores;

import Modelos.CategoriaDAO;
import Modelos.CategoriaVO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "CategoriaServlet", urlPatterns = {"/CategoriaServlet"})
public class CategoriaServlet extends HttpServlet {

    CategoriaDAO catDao = new CategoriaDAO();

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        
        String accion = request.getParameter("accion");
        
        if (accion == null) {
            // Si no hay acción definida, redirigir al catálogo por defecto
            listarCatalogo(request, response);
            return;
        }

        switch (accion) {
            case "listar":
                listarCatalogo(request, response);
                break;
            case "registrar":
                registrar(request, response);
                break;
            case "actualizar":
                actualizar(request, response);
                break;
            case "eliminar":
                eliminar(request, response);
                break;
            default:
                listarCatalogo(request, response);
                break;
        }
    }

    private void listarCatalogo(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        List<CategoriaVO> lista = catDao.listarCategorias();
        request.setAttribute("listaCategorias", lista);
        // Redirige a tu página JSP del catálogo
        request.getRequestDispatcher("catalogo.jsp").forward(request, response);
    }

    private void registrar(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        String nombre = request.getParameter("txtNombre");
        String descripcion = request.getParameter("txtDescripcion");
        String imagen = request.getParameter("txtImagen");

        CategoriaVO catVO = new CategoriaVO();
        catVO.setNombre(nombre);
        catVO.setDescripcion(descripcion);
        catVO.setImagen(imagen);

        catDao.registrarCategoria(catVO);
        response.sendRedirect("CategoriaServlet?accion=listar");
    }

    private void actualizar(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        int id = Integer.parseInt(request.getParameter("txtId"));
        String nombre = request.getParameter("txtNombre");
        String descripcion = request.getParameter("txtDescripcion");
        String imagen = request.getParameter("txtImagen");

        CategoriaVO catVO = new CategoriaVO();
        catVO.setId(id);
        catVO.setNombre(nombre);
        catVO.setDescripcion(descripcion);
        catVO.setImagen(imagen);

        catDao.actualizarCategoria(catVO);
        response.sendRedirect("CategoriaServlet?accion=listar");
    }

    private void eliminar(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        catDao.eliminarCategoria(id);
        response.sendRedirect("CategoriaServlet?accion=listar");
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
        return "Servlet para la gestión de categorías del catálogo";
    }
}