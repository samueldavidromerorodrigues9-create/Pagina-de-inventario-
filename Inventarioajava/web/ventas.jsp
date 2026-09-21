<%@page import="java.util.List"%>
<%@page import="Modelos.InventarioVO"%>
<%@page import="Modelos.InventarioDAO"%>
<%@page import="Modelos.VentaVO"%>
<%@page import="Modelos.VentaDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ventas | Lagos H</title>
    <link href="https://fonts.googleapis.com/css2?family=Cinzel:wght@500;700&family=Inter:wght@300;400;500;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="Css/Inventario.css">
</head>
<body>

    <!-- Panel Lateral -->
    <aside>
        <div>
            <div class="logo-area">
                <i class="fa-solid fa-moon"></i>
                <h1>Lagos H</h1>
            </div>
            <ul class="nav-links">
                <li><a href="Inventario.jsp"><i class="fa-solid fa-boxes-stacked"></i> Inventario</a></li>
                <li><a href="catalogo.jsp"><i class="fa-solid fa-wand-magic-sparkles"></i> Categorías</a></li>
                <li><a href="proveedores.jsp"><i class="fa-solid fa-truck-field"></i> Proveedores</a></li>
                <li class="active"><a href="ventas.jsp"><i class="fa-solid fa-scroll"></i> Ventas</a></li>
            </ul>
        </div>
        <div class="sidebar-footer">
            <a href="index.jsp"><i class="fa-solid fa-right-from-bracket"></i> Cerrar Sesión</a>
        </div>
    </aside>

    <!-- Contenido Principal -->
    <main>
        <header>
            <div class="header-title">
                <h2>Registro de Ventas y Ritos</h2>
                <p>Historial de transacciones y salida de artefactos místicos</p>
            </div>
            <div class="user-profile">
                <img src="https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=100&auto=format&fit=crop&q=80" alt="Avatar">
                <span>Maestra Bruja</span>
            </div>
        </header>

        <!-- Alertas de Pantalla -->
        <%
            String registro = request.getParameter("registro");
            String errorMsg = request.getParameter("error");

            if (registro != null && registro.equals("exito")) {
        %>
            <div style="background: rgba(46, 204, 113, 0.2); border: 1px solid #2ecc71; color: #2ecc71; padding: 1rem; border-radius: 8px; margin-bottom: 1.5rem; font-weight: 500;">
                ✅ ¡Venta registrada exitosamente y stock descontado del inventario!
            </div>
        <% } else if (registro != null && registro.equals("eliminado")) { %>
            <div style="background: rgba(46, 204, 113, 0.2); border: 1px solid #2ecc71; color: #2ecc71; padding: 1rem; border-radius: 8px; margin-bottom: 1.5rem; font-weight: 500;">
                🗑️ ¡Factura eliminada correctamente del sistema!
            </div>
        <% } %>

        <% if (errorMsg != null && !errorMsg.trim().isEmpty()) { %>
            <div style="background: rgba(231, 76, 60, 0.2); border: 1px solid #e74c3c; color: #e74c3c; padding: 1rem; border-radius: 8px; margin-bottom: 1.5rem; font-weight: 500;">
                ❌ <%= errorMsg %>
            </div>
        <% } %>

        <%
            VentaDAO ventaDao = new VentaDAO();
            double ventasDia = ventaDao.calcularVentasDelDia();
            int totalFacturas = ventaDao.contarTotalFacturas();
            List<VentaVO> listaVentas = ventaDao.listarVentas();
        %>

        <!-- Tarjetas de Métricas de Ventas -->
        <div class="metrics-grid">
            <div class="metric-card">
                <div class="metric-icon success-icon"><i class="fa-solid fa-cash-register"></i></div>
                <div class="metric-info">
                    <h3>Ventas del Día</h3>
                    <span>$<%= String.format("%,.0f", ventasDia) %> COP</span>
                </div>
            </div>
            <div class="metric-card">
                <div class="metric-icon"><i class="fa-solid fa-receipt"></i></div>
                <div class="metric-info">
                    <h3>Transacciones</h3>
                    <span><%= totalFacturas %> Facturas</span>
                </div>
            </div>
        </div>

        <!-- Tabla de Ventas -->
        <div class="card-container">
            <div class="table-actions">
                <div class="search-box">
                    <i class="fa-solid fa-magnifying-glass"></i>
                    <input type="text" id="searchSale" placeholder="Buscar por cliente o factura...">
                </div>
                <button class="btn-primary" onclick="openModal()">
                    <i class="fa-solid fa-plus"></i> Registrar Nueva Venta
                </button>
            </div>

            <div class="table-responsive">
                <table>
                    <thead>
                        <tr>
                            <th>N° Factura</th>
                            <th>Cliente</th>
                            <th>Artefacto / Detalle</th>
                            <th>Cantidad</th>
                            <th>Total Pagado</th>
                            <th>Fecha</th>
                            <th>Acciones</th>
                        </tr>
                    </thead>
                    <tbody id="salesTableBody">
                        <%
                            if (listaVentas != null && !listaVentas.isEmpty()) {
                                for (VentaVO v : listaVentas) {
                        %>
                        <tr>
                            <td><strong><%= v.getNro_factura() %></strong></td>
                            <td><%= v.getCliente() %></td>
                            <td><%= v.getArtefacto() %></td>
                            <td><%= v.getCantidad() %></td>
                            <td>$<%= String.format("%,.0f", v.getTotal_pagado()) %> COP</td>
                            <td><%= v.getFecha() != null ? v.getFecha() : "Reciente" %></td>
                            <td>
                                <div class="action-btns">
                                    <button class="btn-icon edit" title="Ver Detalle" onclick="alert('Factura: <%= v.getNro_factura() %>\nCliente: <%= v.getCliente() %>\nMétodo: <%= v.getMetodo_pago() %>')"><i class="fa-solid fa-eye"></i></button>
                                    
                                    <!-- Botón para Eliminar Factura -->
                                    <a href="VentaServlet?accion=eliminar&id=<%= v.getId() %>" class="btn-icon delete" title="Eliminar Factura" onclick="return confirm('¿Estás seguro de eliminar la factura <%= v.getNro_factura() %>?');" style="background: rgba(231, 76, 60, 0.2); color: #e74c3c; padding: 0.5rem; border-radius: 6px; text-decoration: none; display: inline-flex; align-items: center; justify-content: center;"><i class="fa-solid fa-trash"></i></a>
                                </div>
                            </td>
                        </tr>
                        <% 
                                }
                            } else {
                        %>
                        <tr>
                            <td colspan="7" style="text-align: center; color: var(--text-secondary); padding: 2rem;">No hay ventas registradas en el sistema.</td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </main>

    <!-- Modal para Registrar Venta -->
    <div class="modal-overlay" id="saleModal">
        <div class="modal-card">
            <div class="modal-header">
                <h3>Registrar Nueva Venta</h3>
                <button class="close-modal" onclick="closeModal()"><i class="fa-solid fa-xmark"></i></button>
            </div>
            <form id="saleForm" action="VentaServlet" method="POST">
                <input type="hidden" name="accion" value="registrar">

                <div class="form-group">
                    <label for="cliente">Nombre del Cliente</label>
                    <input type="text" id="cliente" name="cliente" required placeholder="Ej: Marcela Gómez">
                </div>
                <div class="form-group">
                    <label for="artefactoSelect">Artefacto Místico (Inventario)</label>
                    <select id="artefactoSelect" name="artefactoSku" required onchange="actualizarDatos(this)" style="width: 100%; background-color: var(--bg-deep); border: 1px solid #332d42; border-radius: 8px; padding: 0.75rem; color: var(--text-primary); outline: none;">
                        <option value="">Seleccione el producto del inventario</option>
                        <%
                            InventarioDAO invDao = new InventarioDAO();
                            List<InventarioVO> listaInv = invDao.listarProductos();
                            if (listaInv != null) {
                                for (InventarioVO prod : listaInv) {
                        %>
                            <option value="<%= prod.getCodigo_sku() != null ? prod.getCodigo_sku().trim() : "" %>" data-precio="<%= prod.getPrecio_venta() %>">
                                <%= prod.getNombre() %> (SKU: <%= prod.getCodigo_sku() %>) - $<%= String.format("%,.0f", prod.getPrecio_venta()) %> [Stock: <%= prod.getStock() %>]
                            </option>
                        <% 
                                }
                            }
                        %>
                    </select>
                    <!-- Campo oculto para enviar el precio de venta -->
                    <input type="hidden" id="precioVenta" name="precioVenta">
                </div>
                <div class="form-row">
                    <div class="form-group">
                        <label for="cantidadVenta">Cantidad</label>
                        <input type="number" id="cantidadVenta" name="cantidad" required min="1" value="1">
                    </div>
                    <div class="form-group">
                        <label for="metodoPago">Método de Pago</label>
                        <select id="metodoPago" name="metodoPago" required style="width: 100%; background-color: var(--bg-deep); border: 1px solid #332d42; border-radius: 8px; padding: 0.75rem; color: var(--text-primary); outline: none;">
                            <option value="Efectivo">Efectivo</option>
                            <option value="Transferencia">Transferencia / Nequi</option>
                        </select>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn-secondary" onclick="closeModal()">Cancelar</button>
                    <button type="submit" class="btn-primary">Registrar Venta</button>
                </div>
            </form>
        </div>
    </div>

    <!-- Script JavaScript -->
    <script>
        const modal = document.getElementById('saleModal');

        function openModal() {
            document.getElementById('saleForm').reset();
            modal.classList.add('active');
        }

        function closeModal() {
            modal.classList.remove('active');
        }

        modal.addEventListener('click', (e) => {
            if (e.target === modal) {
                closeModal();
            }
        });

        function actualizarDatos(select) {
            const selectedOption = select.options[select.selectedIndex];
            const precio = selectedOption.getAttribute('data-precio');
            document.getElementById('precioVenta').value = precio ? precio : "0";
        }

        const searchInput = document.getElementById('searchSale');
        searchInput.addEventListener('keyup', (e) => {
            const term = e.target.value.toLowerCase();
            const rows = document.querySelectorAll('#salesTableBody tr');
            rows.forEach(row => {
                const text = row.innerText.toLowerCase();
                row.style.display = text.includes(term) ? '' : 'none';
            });
        });
    </script>
</body>
</html>