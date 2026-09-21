package Controladores;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import Modelos.VentaDAO;
import Modelos.VentaVO;
import java.net.URLEncoder;

@WebServlet(name = "VentaServlet", urlPatterns = {"/VentaServlet"})
public class VentaServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        String accion = request.getParameter("accion");

        if (accion != null) {
            if (accion.equals("registrar")) {
                try {
                    String cliente = request.getParameter("cliente");
                    String skuProducto = request.getParameter("artefactoSku");
                    String cantidadStr = request.getParameter("cantidad");
                    String precioStr = request.getParameter("precioVenta");
                    String metodoPago = request.getParameter("metodoPago");

                    if (cliente == null || cliente.trim().isEmpty() || 
                        skuProducto == null || skuProducto.trim().isEmpty() || 
                        cantidadStr == null || cantidadStr.trim().isEmpty() || 
                        precioStr == null || precioStr.trim().isEmpty()) {
                        
                        response.sendRedirect("ventas.jsp?error=" + URLEncoder.encode("Por favor, complete todos los campos obligatorios.", "UTF-8"));
                        return;
                    }

                    int cantidad = Integer.parseInt(cantidadStr.trim());
                    double precioVenta = Double.parseDouble(precioStr.trim());
                    double totalPagado = precioVenta * cantidad;
                    
                    String nroFactura = "FAC-" + (1000 + (int)(Math.random() * 9000));

                    VentaVO ventaVO = new VentaVO();
                    ventaVO.setNro_factura(nroFactura);
                    ventaVO.setCliente(cliente.trim());
                    ventaVO.setMetodo_pago(metodoPago != null ? metodoPago : "Efectivo");
                    ventaVO.setTotal_pagado(totalPagado);

                    VentaDAO ventaDAO = new VentaDAO();
                    boolean resultado = ventaDAO.registrarVenta(ventaVO, skuProducto, cantidad, precioVenta);

                    if (resultado) {
                        response.sendRedirect("ventas.jsp?registro=exito");
                    } else {
                        response.sendRedirect("ventas.jsp?error=" + URLEncoder.encode("No se pudo registrar la venta. Verifique que el stock sea suficiente.", "UTF-8"));
                    }
                    return;

                } catch (Exception e) {
                    e.printStackTrace();
                    response.sendRedirect("ventas.jsp?error=" + URLEncoder.encode("Error interno: " + e.getMessage(), "UTF-8"));
                    return;
                }
            } 
            else if (accion.equals("eliminar")) {
                try {
                    String idStr = request.getParameter("id");
                    if (idStr != null && !idStr.trim().isEmpty()) {
                        int idVenta = Integer.parseInt(idStr.trim());
                        VentaDAO ventaDAO = new VentaDAO();
                        boolean eliminado = ventaDAO.eliminarVenta(idVenta);

                        if (eliminado) {
                            response.sendRedirect("ventas.jsp?registro=eliminado");
                        } else {
                            response.sendRedirect("ventas.jsp?error=" + URLEncoder.encode("No se pudo eliminar la factura seleccionada.", "UTF-8"));
                        }
                        return;
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                    response.sendRedirect("ventas.jsp?error=" + URLEncoder.encode("Error al eliminar: " + e.getMessage(), "UTF-8"));
                    return;
                }
            }
        }

        response.sendRedirect("ventas.jsp");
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