<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html lang="vi">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Chi tiết đơn hàng ${order.orderCode} | Sách Lane Admin</title>
            <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap"
                rel="stylesheet">
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin-order-detail.css">
        </head>

        <body>

            <!-- ===== SIDEBAR ===== -->
            <c:set var="activeMenu" value="orders" scope="request" />
                <%@ include file="/admin_sidebar_fragment.jsp" %>

            <!-- ===== MAIN ===== -->
            <div class="main-content">
                <div class="topbar">
                    <div class="topbar-title">
                        <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="#6b7a99" stroke-width="2"
                            stroke-linecap="round">
                            <line x1="3" y1="6" x2="21" y2="6" />
                            <line x1="3" y1="12" x2="21" y2="12" />
                            <line x1="3" y1="18" x2="21" y2="18" />
                        </svg>
                        Đơn hàng
                    </div>
                    <div class="topbar-user">
                        <div class="user-avatar-top">A</div>
                        Administrator
                    </div>
                </div>

                <div class="page-body">

                    <!-- Breadcrumb -->
                    <nav class="breadcrumb">
                        <a
                            href="${pageContext.request.contextPath}/admin/orders?keyword=${keyword}&status=${statusFilter}&page=${currentPage}">
                            <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                stroke-width="2" stroke-linecap="round" style="vertical-align:-2px;margin-right:3px">
                                <polyline points="15 18 9 12 15 6" />
                            </svg>
                            Danh sách đơn hàng
                        </a>
                        <span class="sep">/</span>
                        <span class="bc-code">#${order.orderCode}</span>
                        <span class="sep">/</span>
                        <span class="badge ${order.statusCss}">${order.statusLabel}</span>
                    </nav>

                    <!-- Two-column layout -->
                    <div class="detail-layout">

                        <!-- ===== LEFT COLUMN ===== -->
                        <div>
                            <!-- Progress bar -->
                            <div class="card">
                                <div class="card-inner">
                                    <div class="card-title">Tiến trình vận chuyển</div>

                                    <c:choose>
                                        <c:when test="${order.status == 'CANCELLED'}">
                                            <!-- Cancelled state -->
                                            <div style="text-align:center;padding:16px 0">
                                                <div
                                                    style="display:inline-flex;flex-direction:column;align-items:center;gap:8px">
                                                    <div class="step-circle cancelled" style="width:52px;height:52px">
                                                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                                            stroke-width="2.5" stroke-linecap="round">
                                                            <line x1="18" y1="6" x2="6" y2="18" />
                                                            <line x1="6" y1="6" x2="18" y2="18" />
                                                        </svg>
                                                    </div>
                                                    <span class="step-label cancelled-label">Đã hủy</span>
                                                </div>
                                            </div>
                                        </c:when>
                                        <c:otherwise>
                                            <%-- 5-step progress bar --%>
                                                <c:set var="steps" value="${order.progressSteps}" />
                                                <div class="progress-wrap">
                                                    <div class="progress-line"></div>
                                                    <c:forEach var="step" items="${steps}" varStatus="vs">
                                                        <c:set var="isDone" value="${order.isStepDone(vs.index)}" />
                                                        <div class="progress-step">
                                                            <div class="step-circle ${isDone ? 'done' : ''}">
                                                                <c:choose>
                                                                    <c:when test="${isDone}">
                                                                        <svg viewBox="0 0 24 24" fill="none"
                                                                            stroke="currentColor" stroke-width="2.5"
                                                                            stroke-linecap="round">
                                                                            <polyline points="20 6 9 17 4 12" />
                                                                        </svg>
                                                                    </c:when>
                                                                    <c:otherwise>
                                                                        <svg viewBox="0 0 24 24" fill="none"
                                                                            stroke="currentColor" stroke-width="2"
                                                                            stroke-linecap="round">
                                                                            <circle cx="12" cy="12" r="4" />
                                                                        </svg>
                                                                    </c:otherwise>
                                                                </c:choose>
                                                            </div>
                                                            <span
                                                                class="step-label ${isDone ? 'done' : ''}">${order.getStepLabel(step)}</span>
                                                        </div>
                                                    </c:forEach>
                                                </div>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </div>

                            <!-- Items table -->
                            <div class="card">
                                <div class="card-inner" style="padding-bottom:0">
                                    <div class="card-title">Chi tiết sản phẩm</div>
                                </div>
                                <table class="items-table">
                                    <thead>
                                        <tr>
                                            <th style="width:36px">#</th>
                                            <th>TÊN SÁCH</th>
                                            <th>TÁC GIẢ</th>
                                            <th style="text-align:center">SỐ LƯỢNG</th>
                                            <th style="text-align:right">THÀNH TIỀN</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach var="item" items="${order.items}">
                                            <tr>
                                                <td class="row-num">${item.rowNum}</td>
                                                <td>
                                                    <div class="book-cell">
                                                        <c:choose>
                                                            <c:when test="${not empty item.coverImage}">
                                                                <img class="book-thumb"
                                                                    src="${pageContext.request.contextPath}/uploads/${item.coverImage}"
                                                                    alt="${item.bookTitle}"
                                                                    onerror="this.style.display='none';this.nextElementSibling.style.display='flex'">
                                                                <div class="book-thumb-placeholder"
                                                                    style="display:none">
                                                                    <svg width="14" height="14" viewBox="0 0 24 24"
                                                                        fill="none" stroke="currentColor"
                                                                        stroke-width="2">
                                                                        <rect x="3" y="3" width="18" height="18"
                                                                            rx="2" />
                                                                    </svg>
                                                                </div>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <div class="book-thumb-placeholder">
                                                                    <svg width="14" height="14" viewBox="0 0 24 24"
                                                                        fill="none" stroke="currentColor"
                                                                        stroke-width="2">
                                                                        <path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20" />
                                                                        <path
                                                                            d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z" />
                                                                    </svg>
                                                                </div>
                                                            </c:otherwise>
                                                        </c:choose>
                                                        <span class="book-name">${item.bookTitle}</span>
                                                    </div>
                                                </td>
                                                <td class="author-cell">${item.authorName}</td>
                                                <td style="text-align:center"><span
                                                        class="qty-badge">${item.quantity}</span></td>
                                                <td style="text-align:right" class="subtotal-cell">
                                                    ${item.subtotalDisplay}</td>
                                            </tr>
                                        </c:forEach>
                                    </tbody>
                                    <tfoot>
                                        <tr class="total-row">
                                            <td colspan="3"></td>
                                            <td style="text-align:right" class="grand-total-label">Tổng cộng</td>
                                            <td style="text-align:right" class="grand-total-amount">
                                                ${order.totalAmountDisplay}</td>
                                        </tr>
                                    </tfoot>
                                </table>
                            </div>
                        </div>

                        <!-- ===== RIGHT COLUMN ===== -->
                        <div>
                            <!-- Customer card -->
                            <div class="card">
                                <div class="card-inner">
                                    <div class="card-title">Khách hàng</div>
                                    <div class="customer-header">
                                        <div class="customer-avatar">${order.customerInitial}</div>
                                        <div>
                                            <div class="customer-name">${order.customerName}</div>
                                            <div class="customer-email">${order.customerEmail}</div>
                                        </div>
                                    </div>
                                    <div class="info-row">
                                        <span class="info-label">Số điện thoại</span>
                                        <span class="info-value">${empty order.customerPhone ? '—' :
                                            order.customerPhone}</span>
                                    </div>
                                    <div class="info-row">
                                        <span class="info-label">Ngày đặt hàng</span>
                                        <span class="info-value">${order.orderDateDisplay}</span>
                                    </div>
                                    <div class="info-row"
                                        style="align-items:flex-start;margin-top:8px;border-top:1px solid #f0f2f8;padding-top:12px">
                                        <span class="info-label">Địa chỉ giao hàng</span>
                                    </div>
                                    <div class="info-value address" style="margin-top:4px">${order.shippingAddress}
                                    </div>
                                    <c:if test="${not empty order.note}">
                                        <div class="info-row"
                                            style="margin-top:10px;border-top:1px solid #f0f2f8;padding-top:10px">
                                            <span class="info-label">Ghi chú đơn hàng</span>
                                        </div>
                                        <div class="info-value" style="margin-top:4px;font-style:italic;color:#6b7a99">
                                            ${order.note}</div>
                                    </c:if>
                                </div>
                            </div>

                            <!-- Payment card -->
                            <div class="card">
                                <div class="card-inner">
                                    <div class="card-title">Thanh toán</div>
                                    <div class="pay-row">
                                        <span class="pay-label">Tạm tính</span>
                                        <span class="pay-value">${order.subtotalDisplay}</span>
                                    </div>
                                    <div class="pay-row">
                                        <span class="pay-label">Phí vận chuyển</span>
                                        <span class="pay-value free">Miễn phí</span>
                                    </div>
                                    <div class="pay-row">
                                        <span class="pay-label">Giảm giá</span>
                                        <span class="pay-value dash">—</span>
                                    </div>
                                    <hr class="pay-divider">
                                    <div class="pay-total-row">
                                        <span class="pay-total-label">Tổng thanh toán</span>
                                        <span class="pay-total-amount">${order.totalAmountDisplay}</span>
                                    </div>
                                </div>
                            </div>
                        </div>

                    </div><!-- /detail-layout -->
                </div><!-- /page-body -->
            </div><!-- /main-content -->

        </body>

        </html>