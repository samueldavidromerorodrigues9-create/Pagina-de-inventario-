<%@page import="java.util.List"%>
<%@page import="Modelos.InventarioVO"%>
<%@page import="Modelos.InventarioDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Inventario | Lagos H</title>
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Cinzel:wght@500;700&family=Inter:wght@300;400;500;600&display=swap" rel="stylesheet">
    <!-- FontAwesome para iconos -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Enlace a tu archivo CSS separado -->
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
                <li class="active"><a href="Inventario.jsp"><i class="fa-solid fa-boxes-stacked"></i> Inventario</a></li>
                <li><a href="catalogo.jsp"><i class="fa-solid fa-wand-magic-sparkles"></i> Categorías</a></li>
                <li><a href="proveedores.jsp"><i class="fa-solid fa-truck-field"></i> Proveedores</a></li>
                <li><a href="ventas.jsp"><i class="fa-solid fa-scroll"></i> Ventas</a></li>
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
                <h2>Control de Inventario Místico</h2>
                <p>Gestión de artefactos, esencias e implementos mágicos</p>
            </div>
            <div class="user-profile">
                <img src="https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=100&auto=format&fit=crop&q=80" alt="Avatar">
                <span>Maestra Bruja</span>
            </div>
        </header>

        <!-- Mensajes de Alerta -->
        <% 
            String mensaje = (String) request.getAttribute("mensaje");
            String error = (String) request.getAttribute("error");
            String registro = request.getParameter("registro");
            
            if (mensaje != null) { 
        %>
            <div style="background: rgba(46, 204, 113, 0.2); border: 1px solid #2ecc71; color: #2ecc71; padding: 1rem; border-radius: 8px; margin-bottom: 1.5rem;">
                <%= mensaje %>
            </div>
        <% } %>
        
        <% if (registro != null) { %>
            <% if (registro.equals("exito")) { %>
                <div style="background: rgba(46, 204, 113, 0.2); border: 1px solid #2ecc71; color: #2ecc71; padding: 1rem; border-radius: 8px; margin-bottom: 1.5rem;">
                    ¡Artefacto registrado y guardado exitosamente en el inventario!
                </div>
            <% } else if (registro.equals("actualizado")) { %>
                <div style="background: rgba(52, 152, 219, 0.2); border: 1px solid #3498db; color: #3498db; padding: 1rem; border-radius: 8px; margin-bottom: 1.5rem;">
                    ¡Artefacto actualizado exitosamente!
                </div>
            <% } else if (registro.equals("eliminado")) { %>
                <div style="background: rgba(231, 76, 60, 0.2); border: 1px solid #e74c3c; color: #e74c3c; padding: 1rem; border-radius: 8px; margin-bottom: 1.5rem;">
                    ¡Artefacto eliminado del inventario correctamente!
                </div>
            <% } %>
        <% } %>

        <% if (error != null) { %>
            <div style="background: rgba(231, 76, 60, 0.2); border: 1px solid #e74c3c; color: #e74c3c; padding: 1rem; border-radius: 8px; margin-bottom: 1.5rem;">
                <%= error %>
            </div>
        <% } %>

        <!-- Tarjetas de Métricas Dinámicas -->
        <%
            InventarioDAO metricasDao = new InventarioDAO();
            int totalProductos = metricasDao.contarTotalProductos();
            int stockBajo = metricasDao.contarStockBajo();
            double valorInventario = metricasDao.calcularValorInventario();
        %>
        <div class="metrics-grid">
            <div class="metric-card">
                <div class="metric-icon"><i class="fa-solid fa-gem"></i></div>
                <div class="metric-info">
                    <h3><%= totalProductos %></h3>
                    <span>Artículos en Sistema</span>
                </div>
            </div>
            <div class="metric-card">
                <div class="metric-icon warning-icon"><i class="fa-solid fa-triangle-exclamation"></i></div>
                <div class="metric-info">
                    <h3><%= stockBajo %></h3>
                    <span>Control de Alertas</span>
                </div>
            </div>
            <div class="metric-card">
                <div class="metric-icon success-icon"><i class="fa-solid fa-wallet"></i></div>
                <div class="metric-info">
                    <h3>$<%= String.format("%,.1f", valorInventario) %></h3>
                    <span>Valor Inventario Lagos H</span>
                </div>
            </div>
        </div>

        <!-- Tabla de Inventario -->
        <div class="card-container">
            <div class="table-actions">
                <div class="search-box">
                    <i class="fa-solid fa-magnifying-glass"></i>
                    <input type="text" id="searchInput" placeholder="Buscar artefacto mágico...">
                </div>
                <button class="btn-primary" onclick="openModal()">
                    <i class="fa-solid fa-plus"></i> Nuevo Artefacto
                </button>
            </div>

            <div class="table-responsive">
                <table>
                    <thead>
                        <tr>
                            <th>Código</th>
                            <th>Nombre del Producto</th>
                            <th>Categoría ID</th>
                            <th>Precio Compra</th>
                            <th>Precio Venta</th>
                            <th>Stock</th>
                            <th>Estado</th>
                            <th>Acciones</th>
                        </tr>
                    </thead>
                    <tbody id="productTableBody">
                        <%
                            List<InventarioVO> listaProductos = metricasDao.listarProductos();
                            if (listaProductos != null && !listaProductos.isEmpty()) {
                                for (InventarioVO prod : listaProductos) {
                        %>
                        <tr>
                            <td><strong><%= prod.getCodigo_sku() %></strong></td>
                            <td><%= prod.getNombre() %></td>
                            <td><%= prod.getCategoria_id() %></td>
                            <td>$<%= prod.getPrecio_compra() %></td>
                            <td>$<%= prod.getPrecio_venta() %></td>
                            <td><%= prod.getStock() %></td>
                            <td>
                                <span class="badge <%= prod.getStock() <= prod.getStock_minimo() ? "badge-low" : "badge-stock" %>">
                                    <%= prod.getStock() <= prod.getStock_minimo() ? "Stock Bajo" : "Óptimo" %>
                                </span>
                            </td>
                            <td>
                                <div class="action-btns">
                                    <!-- Botón Editar -->
                                    <button class="btn-icon edit" title="Editar" onclick="editarProducto('<%= prod.getCodigo_sku() %>', '<%= prod.getNombre() %>', '<%= prod.getCategoria_id() %>', '<%= prod.getPrecio_compra() %>', '<%= prod.getPrecio_venta() %>', '<%= prod.getStock() %>', '<%= prod.getStock_minimo() %>')">
                                        <i class="fa-solid fa-pen"></i>
                                    </button>
                                    <!-- Botón Eliminar -->
                                    <a href="InventarioServlet?accion=eliminar&codigo=<%= prod.getCodigo_sku() %>" class="btn-icon delete" title="Eliminar" onclick="return confirm('¿Estás seguro de eliminar este artefacto del inventario?');">
                                        <i class="fa-solid fa-trash"></i>
                                    </a>
                                </div>
                            </td>
                        </tr>
                        <% 
                                }
                            } else { 
                        %>
                        <tr>
                            <td colspan="8" style="text-align: center; color: var(--text-secondary); padding: 2rem;">No hay artefactos registrados en el sistema todavía.</td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </main>

    <!-- Modal para Nuevo / Editar Artefacto -->
    <div class="modal-overlay" id="productModal">
        <div class="modal-card">
            <div class="modal-header">
                <h3 id="modalTitle">Registrar Nuevo Artefacto</h3>
                <button class="close-modal" onclick="closeModal()"><i class="fa-solid fa-xmark"></i></button>
            </div>
            <!-- Formulario apuntando limpiamente al Servlet con input hidden de acción -->
            <form id="productForm" action="InventarioServlet" method="POST">
                <input type="hidden" name="accion" id="accion" value="registrar">

                <div class="form-row">
                    <div class="form-group">
                        <label for="codigo">Código (SKU)</label>
                        <input type="text" id="codigo" name="codigo" required placeholder="Ej: VEL-002">
                    </div>
                    <div class="form-group">
                        <label for="nombre">Nombre del Producto</label>
                        <input type="text" id="nombre" name="nombre" required placeholder="Ej: Velón de Miel">
                    </div>
                </div>
                <div class="form-group">
                    <label for="categoria">ID de Categoría Mística</label>
                    <input type="number" id="categoria" name="categoria" required placeholder="Ej: 1">
                </div>
                <div class="form-row">
                    <div class="form-group">
                        <label for="precioCompra">Precio Compra (COP)</label>
                        <input type="number" id="precioCompra" name="precioCompra" step="any" required placeholder="Ej: 5000">
                    </div>
                    <div class="form-group">
                        <label for="precioVenta">Precio Venta (COP)</label>
                        <input type="number" id="precioVenta" name="precioVenta" step="any" required placeholder="Ej: 12000">
                    </div>
                </div>
                <div class="form-row">
                    <div class="form-group">
                        <label for="stock">Stock Actual</label>
                        <input type="number" id="stock" name="stock" required placeholder="Ej: 15">
                    </div>
                    <div class="form-group">
                        <label for="stockMinimo">Stock Mínimo</label>
                        <input type="number" id="stockMinimo" name="stockMinimo" required placeholder="Ej: 5">
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn-secondary" onclick="closeModal()">Cancelar</button>
                    <button type="submit" class="btn-primary" id="btnSubmitText">Guardar Artefacto</button>
                </div>
            </form>
        </div>
    </div>

    <!-- Script de interacción, buscador y control de modal -->
    <script>
        const modal = document.getElementById('productModal');
        const form = document.getElementById('productForm');
        const modalTitle = document.getElementById('modalTitle');
        const btnSubmitText = document.getElementById('btnSubmitText');
        const inputCodigo = document.getElementById('codigo');
        const inputAccion = document.getElementById('accion'); // Referencia al input oculto

        function openModal() {
            form.reset();
            inputCodigo.readOnly = false;
            modalTitle.innerText = "Registrar Nuevo Artefacto";
            btnSubmitText.innerText = "Guardar Artefacto";
            inputAccion.value = "registrar"; // Configura la acción para registrar
            modal.classList.add('active');
        }

        function editarProducto(codigo, nombre, categoria, pCompra, pVenta, stock, stockMin) {
            inputCodigo.value = codigo;
            inputCodigo.readOnly = true;
            document.getElementById('nombre').value = nombre;
            document.getElementById('categoria').value = categoria;
            document.getElementById('precioCompra').value = pCompra;
            document.getElementById('precioVenta').value = pVenta;
            document.getElementById('stock').value = stock;
            document.getElementById('stockMinimo').value = stockMin;
            
            modalTitle.innerText = "Modificar Artefacto";
            btnSubmitText.innerText = "Actualizar Artefacto";
            inputAccion.value = "actualizar"; // Configura la acción para actualizar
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

        // Buscador dinámico en tiempo real
        const searchInput = document.getElementById('searchInput');
        searchInput.addEventListener('keyup', (e) => {
            const term = e.target.value.toLowerCase();
            const rows = document.querySelectorAll('#productTableBody tr');
            rows.forEach(row => {
                const text = row.innerText.toLowerCase();
                row.style.display = text.includes(term) ? '' : 'none';
            });
        });
    </script>
</body>
</html>