<%-- File : admin_dashboard.jsp Author : ADMIN Desc : Trang Dashboard quản trị - Sách Lane Admin --%>
    <%@page contentType="text/html" pageEncoding="UTF-8" %>
        <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
            <!DOCTYPE html>
            <html lang="vi">

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>Dashboard | Sách Lane Admin</title>
                <link rel="preconnect" href="https://fonts.googleapis.com">
                <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
                <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap"
                    rel="stylesheet">
                <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin-dashboard.css">
                <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin-sidebar-toggle.css">
            </head>

            <body>
                <c:set var="activeMenu" value="dashboard" scope="request" />
                <%@ include file="/admin_sidebar_fragment.jsp" %>

                    <div class="main-content">

                        <div class="topbar">
                            <div class="topbar-title">
                                Dashboard
                            </div>
                            <div class="topbar-user">
                                <div class="user-avatar">A</div>
                                Administrator
                            </div>
                        </div>

                        <div class="page-body">

                            <%--=====STAT CARDS=====--%>
                                <div class="stat-grid">
                                    <div class="stat-card">
                                        <div class="stat-card-header">
                                            <div class="stat-icon icon-green">
                                                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                                    stroke-width="2" stroke-linecap="round">
                                                    <line x1="12" y1="1" x2="12" y2="23" />
                                                    <path d="M17 5H9.5a3.5 3.5 0 0 0 0 7h5a3.5 3.5 0 0 1 0 7H6" />
                                                </svg>
                                            </div>
                                        </div>
                                        <div class="stat-value">${totalRevenue}</div>
                                        <div class="stat-label">Tổng doanh thu</div>
                                    </div>

                                    <div class="stat-card">
                                        <div class="stat-card-header">
                                            <div class="stat-icon icon-blue">
                                                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                                    stroke-width="2" stroke-linecap="round">
                                                    <path d="M6 2L3 6v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2V6l-3-4z" />
                                                    <line x1="3" y1="6" x2="21" y2="6" />
                                                    <path d="M16 10a4 4 0 0 1-8 0" />
                                                </svg>
                                            </div>
                                        </div>
                                        <div class="stat-value">${totalOrders}</div>
                                        <div class="stat-label">Tổng đơn hàng</div>
                                    </div>

                                    <div class="stat-card">
                                        <div class="stat-card-header">
                                            <div class="stat-icon icon-orange">
                                                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                                    stroke-width="2" stroke-linecap="round">
                                                    <circle cx="12" cy="12" r="10" />
                                                    <polyline points="12 6 12 12 16 14" />
                                                </svg>
                                            </div>
                                        </div>
                                        <div class="stat-value">${pendingOrders}</div>
                                        <div class="stat-label">Chờ xử lý</div>
                                    </div>

                                    <div class="stat-card">
                                        <div class="stat-card-header">
                                            <div class="stat-icon icon-brown">
                                                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                                    stroke-width="2" stroke-linecap="round">
                                                    <path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2" />
                                                    <circle cx="9" cy="7" r="4" />
                                                    <path d="M23 21v-2a4 4 0 0 0-3-3.87" />
                                                    <path d="M16 3.13a4 4 0 0 1 0 7.75" />
                                                </svg>
                                            </div>
                                        </div>
                                        <div class="stat-value">${totalUsers}</div>
                                        <div class="stat-label">Người dùng</div>
                                    </div>

                                    <div class="stat-card">
                                        <div class="stat-card-header">
                                            <div class="stat-icon icon-purple">
                                                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                                    stroke-width="2" stroke-linecap="round">
                                                    <path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20" />
                                                    <path
                                                        d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z" />
                                                </svg>
                                            </div>
                                        </div>
                                        <div class="stat-value">${totalBooks}</div>
                                        <div class="stat-label">Đầu sách</div>
                                    </div>
                                </div>

                                <%--=====CHARTS=====--%>
                                    <div class="charts-row">
                                        <div class="chart-card">
                                            <div class="chart-title">Doanh thu theo tháng (đ)</div>
                                            <canvas id="revenueChart" height="180"></canvas>
                                        </div>

                                        <div class="chart-card">
                                            <div class="chart-title">Danh mục bán chạy</div>
                                            <div class="donut-wrap">
                                                <div class="donut-canvas-wrap">
                                                    <canvas id="categoryChart" width="160" height="160"></canvas>
                                                </div>
                                                <ul class="legend-list">
                                                    <li class="legend-item">
                                                        <span class="legend-left"><span class="legend-dot"
                                                                style="background:#7b1f35"></span>Văn học</span>
                                                        <span class="legend-pct">28%</span>
                                                    </li>
                                                    <li class="legend-item">
                                                        <span class="legend-left"><span class="legend-dot"
                                                                style="background:#d97706"></span>Tâm lý</span>
                                                        <span class="legend-pct">22%</span>
                                                    </li>
                                                    <li class="legend-item">
                                                        <span class="legend-left"><span class="legend-dot"
                                                                style="background:#2563eb"></span>Khoa học</span>
                                                        <span class="legend-pct">18%</span>
                                                    </li>
                                                    <li class="legend-item">
                                                        <span class="legend-left"><span class="legend-dot"
                                                                style="background:#16a34a"></span>Kinh tế</span>
                                                        <span class="legend-pct">14%</span>
                                                    </li>
                                                    <li class="legend-item">
                                                        <span class="legend-left"><span class="legend-dot"
                                                                style="background:#7c3aed"></span>Lịch sử</span>
                                                        <span class="legend-pct">10%</span>
                                                    </li>
                                                    <li class="legend-item">
                                                        <span class="legend-left"><span class="legend-dot"
                                                                style="background:#f59e0b"></span>Khác</span>
                                                        <span class="legend-pct">8%</span>
                                                    </li>
                                                </ul>
                                            </div>
                                        </div>
                                    </div>

                                    <%--=====PILL CARDS=====--%>
                                        <div class="pills-row">
                                            <div class="pill-card">
                                                <span class="pill-badge pill-shipping">Đang giao</span>
                                                <span class="pill-count">${shippingOrders}</span>
                                                <span class="pill-label">đơn hàng</span>
                                            </div>
                                            <div class="pill-card">
                                                <span class="pill-badge pill-packing">Đang đóng gói</span>
                                                <span class="pill-count">${packingOrders}</span>
                                                <span class="pill-label">đơn hàng</span>
                                            </div>
                                            <div class="pill-card">
                                                <span class="pill-badge pill-confirmed">Đã xác nhận</span>
                                                <span class="pill-count">${confirmedOrders}</span>
                                                <span class="pill-label">đơn hàng</span>
                                            </div>
                                        </div>

                                        <%--=====RECENT ORDERS TABLE=====--%>
                                            <div class="orders-card">
                                                <div class="orders-header">
                                                    <span class="orders-title">Đơn hàng gần đây</span>
                                                    <a class="orders-link"
                                                        href="${pageContext.request.contextPath}/admin/orders">Xem tất
                                                        cả</a>
                                                </div>
                                                <table class="orders-table">
                                                    <thead>
                                                        <tr>
                                                            <th>Mã đơn</th>
                                                            <th>Khách hàng</th>
                                                            <th>Tổng tiền</th>
                                                            <th>Ngày</th>
                                                            <th>Trạng thái</th>
                                                        </tr>
                                                    </thead>
                                                    <tbody>
                                                        <c:choose>
                                                            <c:when test="${not empty recentOrders}">
                                                                <c:forEach var="o" items="${recentOrders}">
                                                                    <tr>
                                                                        <td class="order-id">${o.orderCode}</td>
                                                                        <td>${o.customerName}</td>
                                                                        <td class="order-amount">${o.totalAmountDisplay}
                                                                        </td>
                                                                        <td>${o.orderDateDisplay}</td>
                                                                        <td><span
                                                                                class="status-tag ${o.statusCss}">${o.statusLabel}</span>
                                                                        </td>
                                                                    </tr>
                                                                </c:forEach>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <tr>
                                                                    <td colspan="5"
                                                                        style="text-align:center;color:#9a8a7a;padding:24px">
                                                                        Chưa có đơn hàng nào.
                                                                    </td>
                                                                </tr>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </tbody>
                                                </table>
                                            </div>

                        </div><%-- /page-body --%>
                    </div><%-- /main-content --%>

                        <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.0/dist/chart.umd.min.js"></script>
                        <script>
                            // Truyền dữ liệu thực từ server sang JS
                            var _monthlyRevenue = ${ monthlyRevenueJson };
                            var _catLabels = ${ catLabels };
                            var _catData = ${ catData };
                        </script>
                        <script src="${pageContext.request.contextPath}/js/admin-dashboard.js"></script>
                        <script src="${pageContext.request.contextPath}/js/admin-sidebar.js"></script>
            </body>

            </html>