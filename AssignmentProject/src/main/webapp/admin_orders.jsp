<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html lang="vi">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Quản lý đơn hàng | Sách Lane Admin</title>
            <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap"
                rel="stylesheet">
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin-orders.css">
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin-sidebar-toggle.css">
        </head>

        <body>

            <!-- ===== SIDEBAR ===== -->
            <c:set var="activeMenu" value="orders" scope="request" />
            <%@ include file="/admin_sidebar_fragment.jsp" %>

                <!-- ===== MAIN ===== -->
                <div class="main-content">
                    <div class="topbar">
                        <div class="topbar-title">
                            Đơn hàng
                        </div>
                        <div class="topbar-user">
                            <div class="user-avatar">A</div>
                            Administrator
                        </div>
                    </div>

                    <div class="page-body">

                        <!-- Filter tabs -->
                        <div class="filter-bar">
                            <a class="filter-btn ${empty statusFilter ? 'active' : ''}"
                                href="${pageContext.request.contextPath}/admin/orders?keyword=${keyword}">
                                Tất cả <span class="cnt">${cntAll}</span>
                            </a>
                            <a class="filter-btn ${'PENDING' == statusFilter ? 'active' : ''}"
                                href="${pageContext.request.contextPath}/admin/orders?keyword=${keyword}&status=PENDING">
                                Chờ xác nhận <span class="cnt">${cntPending}</span>
                            </a>
                            <a class="filter-btn ${'CONFIRMED' == statusFilter ? 'active' : ''}"
                                href="${pageContext.request.contextPath}/admin/orders?keyword=${keyword}&status=CONFIRMED">
                                Đã xác nhận <span class="cnt">${cntConfirmed}</span>
                            </a>
                            <a class="filter-btn ${'PROCESSING' == statusFilter ? 'active' : ''}"
                                href="${pageContext.request.contextPath}/admin/orders?keyword=${keyword}&status=PROCESSING">
                                Đang đóng gói <span class="cnt">${cntProcessing}</span>
                            </a>
                            <a class="filter-btn ${'DELIVERING' == statusFilter ? 'active' : ''}"
                                href="${pageContext.request.contextPath}/admin/orders?keyword=${keyword}&status=DELIVERING">
                                Đang giao <span class="cnt">${cntDelivering}</span>
                            </a>
                            <a class="filter-btn ${'DELIVERED' == statusFilter ? 'active' : ''}"
                                href="${pageContext.request.contextPath}/admin/orders?keyword=${keyword}&status=DELIVERED">
                                Đã giao <span class="cnt">${cntDelivered}</span>
                            </a>
                            <a class="filter-btn ${'CANCELLED' == statusFilter ? 'active' : ''}"
                                href="${pageContext.request.contextPath}/admin/orders?keyword=${keyword}&status=CANCELLED">
                                Đã hủy <span class="cnt">${cntCancelled}</span>
                            </a>
                        </div>

                        <!-- Search -->
                        <form method="get" action="${pageContext.request.contextPath}/admin/orders" class="search-wrap">
                            <input type="hidden" name="status" value="${statusFilter}">
                            <div class="search-box">
                                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"
                                    stroke-linecap="round">
                                    <circle cx="11" cy="11" r="8" />
                                    <line x1="21" y1="21" x2="16.65" y2="16.65" />
                                </svg>
                                <input type="text" name="keyword" placeholder="Mã đơn, khách hàng..." value="${keyword}"
                                    onkeydown="if(event.key==='Enter'){event.preventDefault();this.form.submit();}">
                                <button type="submit" class="btn-search">
                                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"
                                        stroke-linecap="round">
                                        <circle cx="11" cy="11" r="8" />
                                        <line x1="21" y1="21" x2="16.65" y2="16.65" />
                                    </svg>
                                </button>
                            </div>
                        </form>

                        <!-- Table -->
                        <div class="order-card">
                            <table class="order-table">
                                <thead>
                                    <tr>
                                        <th>MÃ ĐƠN</th>
                                        <th>KHÁCH HÀNG</th>
                                        <th>SL SẢN PHẨM</th>
                                        <th>TỔNG TIỀN</th>
                                        <th>NGÀY ĐẶT</th>
                                        <th>TRẠNG THÁI</th>
                                        <th>THAO TÁC</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="o" items="${orders}">
                                        <c:url var="detailUrl" value="/admin/orders/${o.id}">
                                            <c:param name="keyword" value="${keyword}" />
                                            <c:param name="status" value="${statusFilter}" />
                                            <c:param name="page" value="${currentPage}" />
                                        </c:url>
                                        <tr class="order-row" onclick="navigateToOrder(event,'${detailUrl}')">
                                            <td><span class="order-code">${o.orderCode}</span></td>
                                            <td>
                                                <div class="customer-cell">
                                                    <div class="c-name">${o.customerName}</div>
                                                    <div class="c-email">${o.customerEmail}</div>
                                                </div>
                                            </td>
                                            <td style="color:#6b7a99">${o.itemCount} sản phẩm</td>
                                            <td><span class="amount">${o.totalAmountDisplay}</span></td>
                                            <td style="color:#6b7a99;font-size:.82rem;white-space:nowrap">
                                                ${o.orderDateDisplay}</td>
                                            <td>
                                                <span class="badge ${o.statusCss}">${o.statusLabel}</span>
                                            </td>
                                            <td>
                                                <div class="action-cell">
                                                    <!-- Nút chuyển trạng thái tiếp theo -->
                                                    <c:if test="${not empty o.nextActionLabel}">
                                                        <form method="post"
                                                            action="${pageContext.request.contextPath}/admin/orders/update-status"
                                                            style="display:inline">
                                                            <input type="hidden" name="id" value="${o.id}">
                                                            <input type="hidden" name="newStatus"
                                                                value="${o.nextStatus}">
                                                            <input type="hidden" name="keyword" value="${keyword}">
                                                            <input type="hidden" name="status" value="${statusFilter}">
                                                            <input type="hidden" name="page" value="${currentPage}">
                                                            <button type="submit" class="btn-next"
                                                                onclick="event.stopPropagation()">
                                                                <svg viewBox="0 0 24 24" fill="none"
                                                                    stroke="currentColor" stroke-width="2.5"
                                                                    stroke-linecap="round">
                                                                    <line x1="22" y1="2" x2="11" y2="13" />
                                                                    <polygon points="22 2 15 22 11 13 2 9 22 2" />
                                                                </svg>
                                                                ${o.nextActionLabel}
                                                            </button>
                                                        </form>
                                                    </c:if>

                                                    <!-- Nút hủy (dấu X tròn) -->
                                                    <c:if test="${o.cancellable}">
                                                        <button class="btn-cancel-order" data-id="${o.id}"
                                                            data-code="${o.orderCode}" title="Hủy đơn hàng"
                                                            onclick="event.stopPropagation();openCancelModal(this)">
                                                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                                                stroke-width="2.5" stroke-linecap="round">
                                                                <line x1="18" y1="6" x2="6" y2="18" />
                                                                <line x1="6" y1="6" x2="18" y2="18" />
                                                            </svg>
                                                        </button>
                                                    </c:if>
                                                </div>
                                            </td>
                                        </tr>
                                    </c:forEach>

                                    <c:if test="${empty orders}">
                                        <tr class="empty-row">
                                            <td colspan="7">Không tìm thấy đơn hàng nào.</td>
                                        </tr>
                                    </c:if>
                                </tbody>
                            </table>
                        </div>

                        <!-- Pagination -->
                        <c:if test="${totalPages > 1}">
                            <nav class="pagination">
                                <c:choose>
                                    <c:when test="${currentPage <= 1}">
                                        <span class="page-btn disabled">&#8249;</span>
                                    </c:when>
                                    <c:otherwise>
                                        <a class="page-btn"
                                            href="${pageContext.request.contextPath}/admin/orders?page=${currentPage-1}&keyword=${keyword}&status=${statusFilter}">&#8249;</a>
                                    </c:otherwise>
                                </c:choose>
                                <c:forEach begin="1" end="${totalPages}" var="i">
                                    <a class="page-btn ${i == currentPage ? 'active' : ''}"
                                        href="${pageContext.request.contextPath}/admin/orders?page=${i}&keyword=${keyword}&status=${statusFilter}">${i}</a>
                                </c:forEach>
                                <c:choose>
                                    <c:when test="${currentPage >= totalPages}">
                                        <span class="page-btn disabled">&#8250;</span>
                                    </c:when>
                                    <c:otherwise>
                                        <a class="page-btn"
                                            href="${pageContext.request.contextPath}/admin/orders?page=${currentPage+1}&keyword=${keyword}&status=${statusFilter}">&#8250;</a>
                                    </c:otherwise>
                                </c:choose>
                            </nav>
                        </c:if>

                    </div><!-- /page-body -->
                </div><!-- /main-content -->

                <!-- ===== MODAL: Xác nhận hủy đơn ===== -->
                <div class="modal-overlay" id="cancelModal">
                    <div class="modal-box">
                        <div class="modal-icon">
                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"
                                stroke-linecap="round">
                                <circle cx="12" cy="12" r="10" />
                                <line x1="15" y1="9" x2="9" y2="15" />
                                <line x1="9" y1="9" x2="15" y2="15" />
                            </svg>
                        </div>
                        <div class="modal-title-text">Hủy đơn hàng?</div>
                        <p class="modal-desc">Đơn hàng <b id="cancelOrderCode"></b> sẽ bị hủy và không thể hoàn tác.</p>
                        <form method="post" action="${pageContext.request.contextPath}/admin/orders/update-status">
                            <input type="hidden" name="id" id="cancelOrderId">
                            <input type="hidden" name="newStatus" value="CANCELLED">
                            <input type="hidden" name="keyword" value="${keyword}">
                            <input type="hidden" name="status" value="${statusFilter}">
                            <input type="hidden" name="page" value="${currentPage}">
                            <div class="modal-footer">
                                <button type="button" class="btn-modal-cancel" onclick="closeModal()">Giữ lại</button>
                                <button type="submit" class="btn-modal-confirm">Hủy đơn</button>
                            </div>
                        </form>
                    </div>
                </div>

                <script src="${pageContext.request.contextPath}/js/admin-orders.js"></script>

                <script src="${pageContext.request.contextPath}/js/admin-sidebar.js"></script>
        </body>

        </html>