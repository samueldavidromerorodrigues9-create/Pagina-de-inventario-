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
        
        String accion = request.getParameter("accion");
        if (accion == null) {
            accion = "";
        }

        InventarioDAO invDAO = new InventarioDAO();

        try {
            switch (accion) {
                case "eliminar": {
                    String codigo = request.getParameter("codigo");
                    if (codigo != null && !codigo.trim().isEmpty()) {
                        mensaje = invDAO.eliminarProducto(codigo);
                        response.sendRedirect("Inventario.jsp?registro=eliminado");
                        return;
                    } else {
                        error = "Código de producto no válido para eliminar.";
                    }
                    break;
                }
                case "actualizar": {
                    InventarioVO invVO = capturarDatosFormulario(request);
                    if (invVO != null) {
                        mensaje = invDAO.actualizarProducto(invVO);
                        response.sendRedirect("Inventario.jsp?registro=actualizado");
                        return;
                    } else {
                        error = "Por favor complete los campos obligatorios para actualizar.";
                    }
                    break;
                }
                case "registrar": {
                    InventarioVO invVO = capturarDatosFormulario(request);
                    if (invVO != null) {
                        InventarioVO existe = invDAO.findBySku(invVO.getCodigo_sku());
                        if (existe == null) {
                            mensaje = invDAO.registrarProducto(invVO);
                            response.sendRedirect("Inventario.jsp?registro=exito");
                            return;
                        } else {
                            error = "El código SKU (" + invVO.getCodigo_sku() + ") ya se encuentra registrado.";
                        }
                    } else {
                        error = "Por favor complete los campos obligatorios para registrar.";
                    }
                    break;
                }
                default:
                    error = "Acción no reconocida.";
                    break;
            }
        } catch (Exception e) {
            error = "Ocurrió un error en el servidor: " + e.getMessage();
            e.printStackTrace();
        }

        request.setAttribute("error", error);
        request.setAttribute("mensaje", mensaje);
        request.getRequestDispatcher("Inventario.jsp").forward(request, response);
    }

    private InventarioVO capturarDatosFormulario(HttpServletRequest request) {
        String codigo = request.getParameter("codigo");
        String nombre = request.getParameter("nombre");
        String categoriaStr = request.getParameter("categoria");
        String precioCompraStr = request.getParameter("precioCompra");
        String precioVentaStr = request.getParameter("precioVenta");
        String stockStr = request.getParameter("stock");
        String stockMinimoStr = request.getParameter("stockMinimo");

        // Depuración: Si alguno llega nulo, lo verás en la consola de NetBeans
        System.out.println("DEBUG FORMULARIO -> Codigo: " + codigo + ", Nombre: " + nombre + ", Cat: " + categoriaStr + ", P.Compra: " + precioCompraStr + ", P.Venta: " + precioVentaStr + ", Stock: " + stockStr);

        if (codigo == null || nombre == null || codigo.trim().isEmpty() || nombre.trim().isEmpty()) {
            return null;
        }

        int categoria_id = 1;
        try {
            if (categoriaStr != null && !categoriaStr.trim().isEmpty()) {
                categoria_id = Integer.parseInt(categoriaStr);
            }
        } catch (NumberFormatException e) {
            categoria_id = 1;
        }

        double precio_compra = 0.0;
        try {
            if (precioCompraStr != null && !precioCompraStr.trim().isEmpty()) {
                precio_compra = Double.parseDouble(precioCompraStr);
            }
        } catch (NumberFormatException e) {
            precio_compra = 0.0;
        }

        double precio_venta = 0.0;
        try {
            if (precioVentaStr != null && !precioVentaStr.trim().isEmpty()) {
                precio_venta = Double.parseDouble(precioVentaStr);
            }
        } catch (NumberFormatException e) {
            precio_venta = 0.0;
        }

        int stock = 0;
        try {
            if (stockStr != null && !stockStr.trim().isEmpty()) {
                stock = Integer.parseInt(stockStr);
            }
        } catch (NumberFormatException e) {
            stock = 0;
        }

        int stock_minimo = 5;
        try {
            if (stockMinimoStr != null && !stockMinimoStr.trim().isEmpty()) {
                stock_minimo = Integer.parseInt(stockMinimoStr);
            }
        } catch (NumberFormatException e) {
            stock_minimo = 5;
        }

        InventarioVO invVO = new InventarioVO();
        invVO.setCodigo_sku(codigo.trim());
        invVO.setNombre(nombre.trim());
        invVO.setCategoria_id(categoria_id);
        invVO.setPrecio_compra(precio_compra);
        invVO.setPrecio_venta(precio_venta);
        invVO.setStock(stock);
        invVO.setStock_minimo(stock_minimo);

        return invVO;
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