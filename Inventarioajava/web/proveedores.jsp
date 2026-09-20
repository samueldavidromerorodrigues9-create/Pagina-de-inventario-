<%@page import="java.util.List"%>
<%@page import="Modelos.ProveedorVO"%>
<%@page import="Modelos.ProveedorDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Proveedores | Lagos H</title>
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
                <li><a href="Inventario.jsp"><i class="fa-solid fa-boxes-stacked"></i> Inventario</a></li>
                <li><a href="catalogo.jsp"><i class="fa-solid fa-wand-magic-sparkles"></i> Categorías</a></li>
                <li class="active"><a href="proveedores.jsp"><i class="fa-solid fa-truck-field"></i> Proveedores</a></li>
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
                <h2>Gestión de Proveedores Místicos</h2>
                <p>Alianzas con artesanos, mayoristas y distribuidores</p>
            </div>
            <div class="user-profile">
                <img src="https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=100&auto=format&fit=crop&q=80" alt="Avatar">
                <span>Maestra Bruja</span>
            </div>
        </header>

        <!-- Mensajes de Alerta -->
        <% 
            String registro = request.getParameter("registro");
            if (registro != null) { 
                if (registro.equals("exito")) { 
        %>
            <div style="background: rgba(46, 204, 113, 0.2); border: 1px solid #2ecc71; color: #2ecc71; padding: 1rem; border-radius: 8px; margin-bottom: 1.5rem;">
                ¡Proveedor registrado exitosamente en el sistema!
            </div>
        <%      } else if (registro.equals("actualizado")) { %>
            <div style="background: rgba(52, 152, 219, 0.2); border: 1px solid #3498db; color: #3498db; padding: 1rem; border-radius: 8px; margin-bottom: 1.5rem;">
                ¡Proveedor actualizado exitosamente!
            </div>
        <%      } else if (registro.equals("eliminado")) { %>
            <div style="background: rgba(231, 76, 60, 0.2); border: 1px solid #e74c3c; color: #e74c3c; padding: 1rem; border-radius: 8px; margin-bottom: 1.5rem;">
                ¡Proveedor eliminado correctamente!
            </div>
        <%      } 
            } 
        %>

        <!-- Tarjetas de Métricas Dinámicas -->
        <%
            ProveedorDAO provDao = new ProveedorDAO();
            List<ProveedorVO> listaProveedores = provDao.listarProveedores();
            int totalProveedores = (listaProveedores != null) ? listaProveedores.size() : 0;
        %>
        <div class="metrics-grid">
            <div class="metric-card">
                <div class="metric-icon"><i class="fa-solid fa-handshake"></i></div>
                <div class="metric-info">
                    <h3><%= totalProveedores %></h3>
                    <span>Total Proveedores Activos</span>
                </div>
            </div>
            <div class="metric-card">
                <div class="metric-icon success-icon"><i class="fa-solid fa-box-archive"></i></div>
                <div class="metric-info">
                    <h3>2 Envíos</h3>
                    <span>Pedidos en Camino</span>
                </div>
            </div>
        </div>

        <!-- Tabla de Proveedores -->
        <div class="card-container">
            <div class="table-actions">
                <div class="search-box">
                    <i class="fa-solid fa-magnifying-glass"></i>
                    <input type="text" id="searchInput" placeholder="Buscar proveedor o producto...">
                </div>
                <button class="btn-primary" onclick="openModalRegistro()">
                    <i class="fa-solid fa-plus"></i> Nuevo Proveedor
                </button>
            </div>

            <div class="table-responsive">
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Proveedor</th>
                            <th>Categoría Suministrada</th>
                            <th>Teléfono</th>
                            <th>Correo Electrónico</th>
                            <th>Estado</th>
                            <th>Acciones</th>
                        </tr>
                    </thead>
                    <tbody id="providerTableBody">
                        <%
                            if (listaProveedores != null && !listaProveedores.isEmpty()) {
                                for (ProveedorVO p : listaProveedores) {
                        %>
                        <tr>
                            <td><strong>#<%= p.getId() %></strong></td>
                            <td><%= p.getNombre_empresa() %></td>
                            <td><%= p.getCategoria_suministrada() %></td>
                            <td><%= p.getTelefono() %></td>
                            <td><%= p.getEmail() %></td>
                            <td>
                                <span class="badge <%= "Demora Leve".equalsIgnoreCase(p.getEstado()) ? "badge-low" : "badge-stock" %>">
                                    <%= p.getEstado() %>
                                </span>
                            </td>
                            <td>
                                <div class="action-btns">
                                    <!-- Botón Editar -->
                                    <button class="btn-icon edit" title="Editar" onclick="editarProveedor('<%= p.getId() %>', '<%= p.getNombre_empresa() %>', '<%= p.getCategoria_suministrada() %>', '<%= p.getTelefono() %>', '<%= p.getEmail() %>', '<%= p.getEstado() %>')">
                                        <i class="fa-solid fa-pen"></i>
                                    </button>
                                    <!-- Botón Eliminar -->
                                    <a href="ProveedorServlet?accion=eliminar&id=<%= p.getId() %>" class="btn-icon delete" title="Eliminar" onclick="return confirm('¿Estás seguro de eliminar este proveedor?');">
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
                            <td colspan="7" style="text-align: center; color: var(--text-secondary); padding: 2rem;">No hay proveedores registrados en la base de datos.</td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </main>

    <!-- Modal para Nuevo / Editar Proveedor -->
    <div class="modal-overlay" id="providerModal">
        <div class="modal-card">
            <div class="modal-header">
                <h3 id="modalTitle">Registrar Nuevo Proveedor</h3>
                <button class="close-modal" onclick="closeModal()"><i class="fa-solid fa-xmark"></i></button>
            </div>
            <form id="providerForm" action="ProveedorServlet?accion=registrar" method="POST">
                <!-- ID oculto para edición -->
                <input type="hidden" id="id" name="id">

                <div class="form-group">
                    <label for="nombre_empresa">Nombre de la Empresa / Proveedor</label>
                    <input type="text" id="nombre_empresa" name="nombre_empresa" required placeholder="Ej: Aromas del Este">
                </div>
                <div class="form-group">
                    <label for="categoria_suministrada">Categoría Suministrada</label>
                    <input type="text" id="categoria_suministrada" name="categoria_suministrada" required placeholder="Ej: Esencias y Sahumerios">
                </div>
                <div class="form-row">
                    <div class="form-group">
                        <label for="telefono">Teléfono de Contacto</label>
                        <input type="text" id="telefono" name="telefono" required placeholder="Ej: +57 300 123 4567">
                    </div>
                    <div class="form-group">
                        <label for="email">Correo Electrónico</label>
                        <input type="email" id="email" name="email" required placeholder="Ej: ventas@correo.com">
                    </div>
                </div>
                <div class="form-group">
                    <label for="estado">Estado del Proveedor</label>
                    <select id="estado" name="estado" required style="width: 100%; background-color: var(--bg-deep); border: 1px solid #332d42; border-radius: 8px; padding: 0.75rem; color: var(--text-primary); outline: none;">
                        <option value="Confiable">Confiable</option>
                        <option value="Demora Leve">Demora Leve</option>
                    </select>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn-secondary" onclick="closeModal()">Cancelar</button>
                    <button type="submit" class="btn-primary" id="btnSubmitText">Guardar Proveedor</button>
                </div>
            </form>
        </div>
    </div>

    <!-- Script de interacción y control del modal -->
    <script>
        const modal = document.getElementById('providerModal');
        const form = document.getElementById('providerForm');
        const modalTitle = document.getElementById('modalTitle');
        const btnSubmitText = document.getElementById('btnSubmitText');

        function openModalRegistro() {
            form.reset();
            document.getElementById('id').value = "";
            modalTitle.innerText = "Registrar Nuevo Proveedor";
            btnSubmitText.innerText = "Guardar Proveedor";
            form.action = "ProveedorServlet?accion=registrar";
            modal.classList.add('active');
        }

        function editarProveedor(id, nombre, categoria, telefono, email, estado) {
            document.getElementById('id').value = id;
            document.getElementById('nombre_empresa').value = nombre;
            document.getElementById('categoria_suministrada').value = categoria;
            document.getElementById('telefono').value = telefono;
            document.getElementById('email').value = email;
            document.getElementById('estado').value = estado;
            
            modalTitle.innerText = "Modificar Proveedor";
            btnSubmitText.innerText = "Actualizar Proveedor";
            form.action = "ProveedorServlet?accion=actualizar";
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
            const rows = document.querySelectorAll('#providerTableBody tr');
            rows.forEach(row => {
                const text = row.innerText.toLowerCase();
                row.style.display = text.includes(term) ? '' : 'none';
            });
        });
    </script>
</body>
</html>