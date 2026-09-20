<%@page import="java.util.List"%>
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
                <li class="active"><a href="ProductoServlet?accion=listar"><i class="fa-solid fa-boxes-stacked"></i> Inventario</a></li>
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
            if (mensaje != null) { 
        %>
            <div style="background: rgba(46, 204, 113, 0.2); border: 1px solid #2ecc71; color: #2ecc71; padding: 1rem; border-radius: 8px; margin-bottom: 1.5rem;">
                <%= mensaje %>
            </div>
        <% } %>
        <% if (error != null) { %>
            <div style="background: rgba(231, 76, 60, 0.2); border: 1px solid #e74c3c; color: #e74c3c; padding: 1rem; border-radius: 8px; margin-bottom: 1.5rem;">
                <%= error %>
            </div>
        <% } %>

        <!-- Tarjetas de Métricas -->
        <div class="metrics-grid">
            <div class="metric-card">
                <div class="metric-icon"><i class="fa-solid fa-gem"></i></div>
                <div class="metric-info">
                    <h3>Total Productos</h3>
                    <span>Artículos en Sistema</span>
                </div>
            </div>
            <div class="metric-card">
                <div class="metric-icon warning-icon"><i class="fa-solid fa-triangle-exclamation"></i></div>
                <div class="metric-info">
                    <h3>Stock Bajo</h3>
                    <span>Control de Alertas</span>
                </div>
            </div>
            <div class="metric-card">
                <div class="metric-icon success-icon"><i class="fa-solid fa-wallet"></i></div>
                <div class="metric-info">
                    <h3>Valor Inventario</h3>
                    <span>Lagos H</span>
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
                            <th>Categoría</th>
                            <th>Precio Compra</th>
                            <th>Precio Venta</th>
                            <th>Stock</th>
                            <th>Estado</th>
                            <th>Acciones</th>
                        </tr>
                    </thead>
                    
                </table>
            </div>
        </div>
    </main>

    <!-- Modal para Nuevo Artefacto -->
    <div class="modal-overlay" id="productModal">
        <div class="modal-card">
            <div class="modal-header">
                <h3>Registrar Nuevo Artefacto</h3>
                <button class="close-modal" onclick="closeModal()"><i class="fa-solid fa-xmark"></i></button>
            </div>
            <form id="productForm" action="ProductoServlet?accion=registrar" method="POST">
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
                    <label for="categoria">Categoría Mística</label>
                    <select id="categoria" name="categoria" required>
                        <option value="">Seleccione una categoría</option>
                        <option value="Velas y Veladoras">Velas y Veladoras</option>
                        <option value="Especias">Especias</option>
                        <option value="Esencias">Esencias</option>
                        <option value="Imágenes en cerámica">Imágenes en cerámica</option>
                        <option value="Jabones chinos">Jabones chinos</option>
                        <option value="Feng shui">Feng shui</option>
                    </select>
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
                    <button type="submit" class="btn-primary">Guardar Artefacto</button>
                </div>
            </form>
        </div>
    </div>

    <!-- Script de interacción y buscador -->
    <script>
        const modal = document.getElementById('productModal');

        function openModal() {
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