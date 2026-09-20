package Controladores;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import Modelos.InventarioDAO;
import Modelos.InventarioVO;

public class InventarioServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        String mensaje = "";
        String error = "";
        
        // Identificamos la acción a realizar (registrar, actualizar o eliminar)
        String accion = request.getParameter("accion");
        if (accion == null) {
            accion = "registrar";
        }

        InventarioDAO invDAO = new InventarioDAO();

        try {
            if (accion.equals("eliminar")) {
                String codigo = request.getParameter("codigo");
                if (codigo != null && !codigo.trim().isEmpty()) {
                    mensaje = invDAO.eliminarProducto(codigo);
                    response.sendRedirect("Inventario.jsp?registro=eliminado");
                    return;
                }
            } else {
                // Captura de datos del formulario modal
                String codigo = request.getParameter("codigo");
                String nombre = request.getParameter("nombre");
                String categoriaStr = request.getParameter("categoria");
                String precioCompraStr = request.getParameter("precioCompra");
                String precioVentaStr = request.getParameter("precioVenta");
                String stockStr = request.getParameter("stock");
                String stockMinimoStr = request.getParameter("stockMinimo");

                if (codigo != null && nombre != null && !codigo.trim().isEmpty() && !nombre.trim().isEmpty()) {
                    int categoria_id = 1;
                    try {
                        categoria_id = Integer.parseInt(categoriaStr);
                    } catch (NumberFormatException e) {
                        categoria_id = 1;
                    }

                    double precio_compra = (precioCompraStr != null && !precioCompraStr.trim().isEmpty()) ? Double.parseDouble(precioCompraStr) : 0.0;
                    double precio_venta = (precioVentaStr != null && !precioVentaStr.trim().isEmpty()) ? Double.parseDouble(precioVentaStr) : 0.0;
                    int stock = (stockStr != null && !stockStr.trim().isEmpty()) ? Integer.parseInt(stockStr) : 0;
                    int stock_minimo = (stockMinimoStr != null && !stockMinimoStr.trim().isEmpty()) ? Integer.parseInt(stockMinimoStr) : 5;

                    InventarioVO invVO = new InventarioVO();
                    invVO.setCodigo_sku(codigo);
                    invVO.setNombre(nombre);
                    invVO.setCategoria_id(categoria_id);
                    invVO.setPrecio_compra(precio_compra);
                    invVO.setPrecio_venta(precio_venta);
                    invVO.setStock(stock);
                    invVO.setStock_minimo(stock_minimo);

                    if (accion.equals("actualizar")) {
                        mensaje = invDAO.actualizarProducto(invVO);
                        response.sendRedirect("Inventario.jsp?registro=actualizado");
                        return;
                    } else {
                        // Registrar nuevo producto
                        InventarioVO existe = invDAO.findBySku(codigo);
                        if (existe == null) {
                            mensaje = invDAO.registrarProducto(invVO);
                            response.sendRedirect("Inventario.jsp?registro=exito");
                            return;
                        } else {
                            error = "El código SKU (" + codigo + ") ya se encuentra registrado.";
                        }
                    }
                } else {
                    error = "Por favor complete los campos obligatorios.";
                }
            }
        } catch (Exception e) {
            error = "Ocurrió un error en el servidor: " + e.getMessage();
            e.printStackTrace();
        }

        request.setAttribute("error", error);
        request.setAttribute("mensaje", mensaje);
        request.getRequestDispatcher("Inventario.jsp").forward(request, response);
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
        return "InventarioServlet Completo para Lagos H";
    }
}