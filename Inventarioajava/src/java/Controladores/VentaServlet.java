package Controladores;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import Modelos.VentaDAO;
import Modelos.VentaVO;

@WebServlet("/VentaServlet")
public class VentaServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        String accion = request.getParameter("accion");
        VentaDAO dao = new VentaDAO();

        if (accion != null && accion.equals("registrar")) {
            String cliente = request.getParameter("cliente");
            String skuProducto = request.getParameter("artefactoSku");
            String nombreArtefacto = request.getParameter("artefactoNombre");
            
            String cantidadStr = request.getParameter("cantidad");
            String precioStr = request.getParameter("precioVenta");
            
            if (cliente != null && skuProducto != null && cantidadStr != null && precioStr != null && !cantidadStr.isEmpty() && !precioStr.isEmpty()) {
                int cantidad = Integer.parseInt(cantidadStr);
                double precioVenta = Double.parseDouble(precioStr);
                String metodoPago = request.getParameter("metodoPago");
                double totalPagado = precioVenta * cantidad;

                String nroFactura = "FAC-" + (1000 + (int)(Math.random() * 9000));

                VentaVO vo = new VentaVO();
                vo.setNro_factura(nroFactura);
                vo.setCliente(cliente);
                vo.setMetodo_pago(metodoPago != null ? metodoPago : "Efectivo");
                vo.setTotal_pagado(totalPagado);

                boolean registrado = dao.registrarVenta(vo, skuProducto, cantidad, nombreArtefacto);
                if (registrado) {
                    System.out.println("¡Venta registrada con éxito!");
                } else {
                    System.out.println("Error al registrar la venta en la BD.");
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