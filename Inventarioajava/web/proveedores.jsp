<%-- 
    Document   : proveedores
    Created on : 19/09/2026, 4:01:14 p. m.
    Author     : kenny
--%>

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
                <li class="active"><a href="Proveedores.html"><i class="fa-solid fa-truck-field"></i> Proveedores</a></li>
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
                <h2>Gestión de Proveedores</h2>
                <p>Alianzas con artesanos, mayoristas y distribuidores místicos</p>
            </div>
            <div class="user-profile">
                <img src="https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=100&auto=format&fit=crop&q=80" alt="Avatar">
                <span>Maestra Bruja</span>
            </div>
        </header>

        <!-- Tarjetas de Métricas de Proveedores -->
        <div class="metrics-grid">
            <div class="metric-card">
                <div class="metric-icon"><i class="fa-solid fa-handshake"></i></div>
                <div class="metric-info">
                    <h3>Total Proveedores</h3>
                    <span>4 Activos</span>
                </div>
            </div>
            <div class="metric-card">
                <div class="metric-icon success-icon"><i class="fa-solid fa-box-archive"></i></div>
                <div class="metric-info">
                    <h3>Pedidos en Camino</h3>
                    <span>2 Envíos</span>
                </div>
            </div>
        </div>

        <!-- Tabla de Proveedores -->
        <div class="card-container">
            <div class="table-actions">
                <div class="search-box">
                    <i class="fa-solid fa-magnifying-glass"></i>
                    <input type="text" id="searchProvider" placeholder="Buscar proveedor o producto...">
                </div>
                <button class="btn-primary" onclick="openModal()">
                    <i class="fa-solid fa-plus"></i> Nuevo Proveedor
                </button>
            </div>

            <div class="table-responsive">
                <table>
                    <thead>
                        <tr>
                            <th>Proveedor</th>
                            <th>Categoría Suministrada</th>
                            <th>Contacto / Teléfono</th>
                            <th>Correo Electrónico</th>
                            <th>Estado</th>
                            <th>Acciones</th>
                        </tr>
                    </thead>
                    <tbody id="providerTableBody">
                        <tr>
                            <td>
                                <strong style="color: var(--text-primary);">Aromas y Esencias del Este</strong>
                            </td>
                            <td>Esencias y Sahumerios</td>
                            <td>+57 300 123 4567</td>
                            <td>ventas@esenciaseste.com</td>
                            <td><span class="badge badge-stock">Confiable</span></td>
                            <td>
                                <div class="action-btns">
                                    <button class="btn-icon edit" title="Editar"><i class="fa-solid fa-pen"></i></button>
                                    <button class="btn-icon delete" title="Eliminar"><i class="fa-solid fa-trash"></i></button>
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <strong style="color: var(--text-primary);">Cerámicas Sagradas S.A.S</strong>
                            </td>
                            <td>Imágenes en cerámica</td>
                            <td>+57 310 987 6543</td>
                            <td>pedidos@ceramicasagrada.co</td>
                            <td><span class="badge badge-stock">Confiable</span></td>
                            <td>
                                <div class="action-btns">
                                    <button class="btn-icon edit" title="Editar"><i class="fa-solid fa-pen"></i></button>
                                    <button class="btn-icon delete" title="Eliminar"><i class="fa-solid fa-trash"></i></button>
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <strong style="color: var(--text-primary);">Distribuidora Mística Oriental</strong>
                            </td>
                            <td>Feng Shui y Monedas Chinas</td>
                            <td>+57 320 456 7890</td>
                            <td>contacto@misticaoriental.com</td>
                            <td><span class="badge badge-low">Demora Leve</span></td>
                            <td>
                                <div class="action-btns">
                                    <button class="btn-icon edit" title="Editar"><i class="fa-solid fa-pen"></i></button>
                                    <button class="btn-icon delete" title="Eliminar"><i class="fa-solid fa-trash"></i></button>
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <td>
                                <strong style="color: var(--text-primary);">Veladoras y Ceras del Norte</strong>
                            </td>
                            <td>Velas y Veladoras</td>
                            <td>+57 315 654 3210</td>
                            <td>info@velasdelnorte.co</td>
                            <td><span class="badge badge-stock">Confiable</span></td>
                            <td>
                                <div class="action-btns">
                                    <button class="btn-icon edit" title="Editar"><i class="fa-solid fa-pen"></i></button>
                                    <button class="btn-icon delete" title="Eliminar"><i class="fa-solid fa-trash"></i></button>
                                </div>
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>
    </main>

    <!-- Modal para Nuevo Proveedor -->
    <div class="modal-overlay" id="providerModal">
        <div class="modal-card">
            <div class="modal-header">
                <h3>Registrar Nuevo Proveedor</h3>
                <button class="close-modal" onclick="closeModal()"><i class="fa-solid fa-xmark"></i></button>
            </div>
            <form id="providerForm">
                <div class="form-group">
                    <label for="nombreProv">Nombre de la Empresa / Proveedor</label>
                    <input type="text" id="nombreProv" required placeholder="Ej: Esencias Ancestrales">
                </div>
                <div class="form-group">
                    <label for="categoriaProv">Categoría Suministrada</label>
                    <input type="text" id="categoriaProv" required placeholder="Ej: Velas, Esencias, etc.">
                </div>
                <div class="form-row">
                    <div class="form-group">
                        <label for="telefono">Teléfono de Contacto</label>
                        <input type="text" id="telefono" required placeholder="Ej: +57 300 000 0000">
                    </div>
                    <div class="form-group">
                        <label for="email">Correo Electrónico</label>
                        <input type="email" id="email" required placeholder="Ej: contacto@correo.com">
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn-secondary" onclick="closeModal()">Cancelar</button>
                    <button type="submit" class="btn-primary">Guardar Proveedor</button>
                </div>
            </form>
        </div>
    </div>

    <!-- Script de interacción y buscador -->
    <script>
        const modal = document.getElementById('providerModal');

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

        document.getElementById('providerForm').addEventListener('submit', (e) => {
            e.preventDefault();
            alert('¡Proveedor registrado exitosamente!');
            closeModal();
            document.getElementById('providerForm').reset();
        });

        const searchInput = document.getElementById('searchProvider');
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