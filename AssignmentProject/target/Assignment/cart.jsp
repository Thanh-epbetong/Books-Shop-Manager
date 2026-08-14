<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <!DOCTYPE html>
        <html lang="vi">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Giỏ hàng – Sách Lane</title>
            <meta name="description" content="Xem và quản lý giỏ hàng sách của bạn tại Sách Lane.">
            <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap"
                rel="stylesheet">
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/home.css">
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/cart.css">
        </head>

        <body>

            <%--=====HEADER=====--%>
                <%@ include file="/header_fragment.jsp" %>

                    <%--=====CART BODY=====--%>
                        <div class="cart-page">
                            <div class="cart-inner">
                                <%-- Breadcrumb --%>
                                    <div class="cart-breadcrumb">
                                        <a href="${pageContext.request.contextPath}/">Trang chủ</a>
                                        <svg width="12" height="12" viewBox="0 0 24 24" fill="none"
                                            stroke="currentColor" stroke-width="2">
                                            <polyline points="9 18 15 12 9 6" />
                                        </svg>
                                        Giỏ hàng
                                    </div>

                                    <h1 class="cart-title">Giỏ hàng của bạn <span id="cartTitleCount"></span></h1>

                                    <div class="cart-layout">
                                        <%-- Bảng sản phẩm --%>
                                            <div>
                                                <div class="cart-table-wrap" id="cartTableWrap">
                                                    <%-- Skeleton loading --%>
                                                        <div class="cart-loading" id="cartLoading">
                                                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                                                stroke-width="2">
                                                                <path
                                                                    d="M12 2v4M12 18v4M4.93 4.93l2.83 2.83M16.24 16.24l2.83 2.83M2 12h4M18 12h4M4.93 19.07l2.83-2.83M16.24 7.76l2.83-2.83" />
                                                            </svg>
                                                            Đang tải giỏ hàng...
                                                        </div>
                                                </div>

                                                <a href="${pageContext.request.contextPath}/books"
                                                    class="cart-back-link">
                                                    <svg width="14" height="14" viewBox="0 0 24 24" fill="none"
                                                        stroke="currentColor" stroke-width="2">
                                                        <polyline points="15 18 9 12 15 6" />
                                                    </svg>
                                                    Tiếp tục mua sắm
                                                </a>
                                            </div>

                                            <%-- Tóm tắt đơn hàng --%>
                                                <div class="cart-summary" id="cartSummary">
                                                    <div class="summary-title">Tóm tắt đơn hàng</div>
                                                    <div class="summary-row">
                                                        <span id="summaryLabel">Tạm tính (0 sản phẩm)</span>
                                                        <span id="summarySubtotal">0đ</span>
                                                    </div>
                                                    <div class="summary-row">
                                                        <span>Phí vận chuyển</span>
                                                        <span>Miễn phí</span>
                                                    </div>
                                                    <div class="summary-row total">
                                                        <span>Tổng cộng</span>
                                                        <span class="summary-total-val" id="summaryTotal">0đ</span>
                                                    </div>
                                                    <button class="btn-checkout" id="btnCheckout"
                                                        onclick="handleCheckout()">
                                                        Tiến hành thanh toán
                                                        <svg width="16" height="16" viewBox="0 0 24 24" fill="none"
                                                            stroke="currentColor" stroke-width="2"
                                                            stroke-linecap="round">
                                                            <polyline points="9 18 15 12 9 6" />
                                                        </svg>
                                                    </button>
                                                    <div class="summary-hints">
                                                        <span class="hint-item">
                                                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                                                stroke-width="2">
                                                                <path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z" />
                                                            </svg>
                                                            Thanh toán an toàn
                                                        </span>
                                                        <span class="hint-item">
                                                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                                                stroke-width="2">
                                                                <polyline points="1 4 1 10 7 10" />
                                                                <path d="M3.51 15a9 9 0 1 0 .49-3.51" />
                                                            </svg>
                                                            Đổi trả 30 ngày
                                                        </span>
                                                    </div>
                                                </div>
                                    </div>
                            </div>
                        </div>

                        <%@ include file="/scripts_common.jsp" %>
                            <script src="${pageContext.request.contextPath}/js/cart-page.js"></script>
        </body>

        </html>