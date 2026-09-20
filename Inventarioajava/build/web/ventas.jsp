<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ventas | Lagos H</title>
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
                <li><a href="proveedores.jsp"><i class="fa-solid fa-truck-field"></i> Proveedores</a></li>
                <li class="active"><a href="Ventas.jsp"><i class="fa-solid fa-scroll"></i> Ventas</a></li>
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

        <!-- Tarjetas de Métricas de Ventas -->
        <div class="metrics-grid">
            <div class="metric-card">
                <div class="metric-icon success-icon"><i class="fa-solid fa-cash-register"></i></div>
                <div class="metric-info">
                    <h3>Ventas del Día</h3>
                    <span>$117.000 COP</span>
                </div>
            </div>
            <div class="metric-card">
                <div class="metric-icon"><i class="fa-solid fa-receipt"></i></div>
                <div class="metric-info">
                    <h3>Transacciones</h3>
                    <span>4 Facturas</span>
                </div>
            </div>
        </div>

        <!-- Tabla de Ventas -->
        <div class="card-container">
            <div class="table-actions">
                <div class="search-box">
                    <i class="fa-solid fa-magnifying-glass"></i>
                    <input type="text" id="searchSale" placeholder="Buscar por cliente o código...">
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
                        <tr>
                            <td><strong>FAC-001</strong></td>
                            <td>Camila Torres</td>
                            <td>Velón Abrecaminos Preparado</td>
                            <td>2</td>
                            <td>$24.000 COP</td>
                            <td>19/09/2026</td>
                            <td>
                                <div class="action-btns">
                                    <button class="btn-icon edit" title="Ver Detalle"><i class="fa-solid fa-eye"></i></button>
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <td><strong>FAC-002</strong></td>
                            <td>Andrés Parra</td>
                            <td>Esencia de Sándalo Místico</td>
                            <td>1</td>
                            <td>$15.000 COP</td>
                            <td>19/09/2026</td>
                            <td>
                                <div class="action-btns">
                                    <button class="btn-icon edit" title="Ver Detalle"><i class="fa-solid fa-eye"></i></button>
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <td><strong>FAC-003</strong></td>
                            <td>Lucía Benítez</td>
                            <td>Monedas Chinas de la Abundancia</td>
                            <td>2</td>
                            <td>$40.000 COP</td>
                            <td>18/09/2026</td>
                            <td>
                                <div class="action-btns">
                                    <button class="btn-icon edit" title="Ver Detalle"><i class="fa-solid fa-eye"></i></button>
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <td><strong>FAC-004</strong></td>
                            <td>Mateo Rojas</td>
                            <td>Canela en Rama Sagrada</td>
                            <td>3</td>
                            <td>$25.500 COP</td>
                            <td>18/09/2026</td>
                            <td>
                                <div class="action-btns">
                                    <button class="btn-icon edit" title="Ver Detalle"><i class="fa-solid fa-eye"></i></button>
                                </div>
                            </td>
                        </tr>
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
            <!-- Aquí en un entorno real puedes conectar tu servlet o lógica Java con formularios de JSP -->
            <form id="saleForm">
                <div class="form-group">
                    <label for="cliente">Nombre del Cliente</label>
                    <input type="text" id="cliente" required placeholder="Ej: Marcela Gómez">
                </div>
                <div class="form-group">
                    <label for="artefactoVenta">Artefacto Místico</label>
                    <select id="artefactoVenta" required>
                        <option value="">Seleccione el producto</option>
                        <option value="Velón Abrecaminos">Velón Abrecaminos Preparado ($12.000)</option>
                        <option value="Canela en Rama">Canela en Rama Sagrada ($8.500)</option>
                        <option value="Esencia de Sándalo">Esencia de Sándalo Místico ($15.000)</option>
                        <option value="Monedas Chinas">Monedas Chinas de la Abundancia ($20.000)</option>
                    </select>
                </div>
                <div class="form-row">
                    <div class="form-group">
                        <label for="cantidadVenta">Cantidad</label>
                        <input type="number" id="cantidadVenta" required min="1" value="1">
                    </div>
                    <div class="form-group">
                        <label for="metodoPago">Método de Pago</label>
                        <select id="metodoPago" required>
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

    <!-- Script de interacción y buscador -->
    <script>
        const modal = document.getElementById('saleModal');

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

        document.getElementById('saleForm').addEventListener('submit', (e) => {
            e.preventDefault();
            alert('¡Venta registrada e inventario actualizado exitosamente!');
            closeModal();
            document.getElementById('saleForm').reset();
        });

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