<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>
        <c:choose>
            <c:when test="${step == 1}">Thông tin giao hàng</c:when>
            <c:when test="${step == 2}">Thanh toán</c:when>
            <c:otherwise>Xác nhận đơn hàng</c:otherwise>
        </c:choose>
        – Sách Lane
    </title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap"
        rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/home.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/cart.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/checkout.css">
</head>

<body>
    <c:set var="ctx" value="${pageContext.request.contextPath}" />

    <%-- HEADER --%>
    <%@ include file="/header_fragment.jsp" %>

    <div class="checkout-page">
        <div class="checkout-body">

            <%-- BREADCRUMB --%>
            <nav class="checkout-breadcrumb">
                <a href="${ctx}/cart">Giỏ hàng</a>
                <span class="sep">/</span>
                <c:choose>
                    <c:when test="${step == 1}"><span class="current">Giao hàng</span></c:when>
                    <c:when test="${step == 2}">
                        <a href="${ctx}/checkout">Giao hàng</a>
                        <span class="sep">/</span>
                        <span class="current">Thanh toán</span>
                    </c:when>
                    <c:otherwise>
                        <span style="color:#9a8a7a">Giao hàng</span>
                        <span class="sep">/</span>
                        <span style="color:#9a8a7a">Thanh toán</span>
                        <span class="sep">/</span>
                        <span class="current">Xác nhận</span>
                    </c:otherwise>
                </c:choose>
            </nav>

            <%-- STEPPER --%>
            <div class="checkout-stepper">
                <%-- Step 1 --%>
                <div class="step-item">
                    <div class="step-circle ${step == 1 ? 'active' : 'done'}">
                        <c:choose>
                            <c:when test="${step > 1}">
                                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                    stroke-width="2.5" stroke-linecap="round">
                                    <polyline points="20 6 9 17 4 12" />
                                </svg>
                            </c:when>
                            <c:otherwise>1</c:otherwise>
                        </c:choose>
                    </div>
                    <span class="step-label ${step == 1 ? 'active' : 'done'}">Giao hàng</span>
                </div>
                <div class="step-connector ${step > 1 ? 'done' : ''}"></div>
                
                <%-- Step 2 --%>
                <div class="step-item">
                    <div class="step-circle ${step == 2 ? 'active' : (step > 2 ? 'done' : '')}">
                        <c:choose>
                            <c:when test="${step > 2}">
                                <svg viewBox="0 0 24 24" fill="none"
                                    stroke="currentColor" stroke-width="2.5"
                                    stroke-linecap="round">
                                    <polyline points="20 6 9 17 4 12" />
                                </svg>
                            </c:when>
                            <c:otherwise>2</c:otherwise>
                        </c:choose>
                    </div>
                    <span class="step-label ${step == 2 ? 'active' : (step > 2 ? 'done' : '')}">Thanh toán</span>
                </div>
                <div class="step-connector ${step > 2 ? 'done' : ''}"></div>
                
                <%-- Step 3 --%>
                <div class="step-item">
                    <div class="step-circle ${step == 3 ? 'active' : ''}">3</div>
                    <span class="step-label ${step == 3 ? 'active' : ''}">Xác nhận</span>
                </div>
            </div>

            <%--=====================BƯỚC 3: SUCCESS=====================--%>
            <c:if test="${step == 3}">
                <div class="checkout-success-wrap">
                    <div class="success-icon">
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                            stroke-width="2.5" stroke-linecap="round">
                            <polyline points="20 6 9 17 4 12" />
                        </svg>
                    </div>
                    <div class="success-title">Đặt hàng thành công!</div>
                    <div class="success-subtitle">Cảm ơn bạn đã tin tưởng Sách Lane.</div>
                    <div class="success-order-code">Mã đơn hàng:
                        <strong>${order.orderCode}</strong>
                    </div>

                    <div class="success-info-card">
                        <div class="success-info-row">
                            <span class="success-info-label">Người nhận</span>
                            <span class="success-info-value">${order.customerName}</span>
                        </div>
                        <div class="success-info-row">
                            <span class="success-info-label">Số điện thoại</span>
                            <span class="success-info-value">${order.customerPhone}</span>
                        </div>
                        <div class="success-info-row">
                            <span class="success-info-label">Địa chỉ</span>
                            <span class="success-info-value">${order.shippingAddress}</span>
                        </div>
                        <div class="success-info-row">
                            <span class="success-info-label">Thanh toán</span>
                            <span class="success-info-value">Thanh toán khi nhận hàng (COD)</span>
                        </div>
                        <c:if test="${not empty order.note}">
                            <div class="success-info-row">
                                <span class="success-info-label">Ghi chú</span>
                                <span class="success-info-value">${order.note}</span>
                            </div>
                        </c:if>
                        <div class="success-info-row" style="border-bottom:none;padding-top:12px;margin-top:4px">
                            <span class="success-total-label">Tổng thanh toán</span>
                            <span class="success-total-value">${order.totalAmountDisplay}</span>
                        </div>
                    </div>

                    <div class="success-actions">
                        <a href="${ctx}/" class="btn-success-home">
                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                stroke-width="2" stroke-linecap="round" width="16" height="16">
                                <path d="M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z" />
                                <polyline points="9 22 9 12 15 12 15 22" />
                            </svg>
                            Về trang chủ
                        </a>
                        <a href="${ctx}/account" class="btn-success-orders">
                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                stroke-width="2" stroke-linecap="round" width="16" height="16">
                                <path d="M6 2L3 6v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2V6l-3-4z" />
                                <line x1="3" y1="6" x2="21" y2="6" />
                                <path d="M16 10a4 4 0 0 1-8 0" />
                            </svg>
                            Xem đơn hàng
                        </a>
                    </div>
                </div>
            </c:if>

            <%--=====================BƯỚC 1 & 2: Layout 2 cột=====================--%>
            <c:if test="${step == 1 || step == 2}">
                <div class="checkout-layout">
                    <%-- Cột trái --%>
                    <div>
                        <%--==========BƯỚC 1: Form giao hàng==========--%>
                        <c:if test="${step == 1}">
                            <div class="checkout-card">
                                <div class="checkout-card-title">Thông tin giao hàng</div>

                                <c:if test="${not empty errorMsg}">
                                    <div class="form-alert">${errorMsg}</div>
                                </c:if>

                                <form method="post" action="${ctx}/checkout/confirm"
                                    onsubmit="return validateCheckoutForm()">
                                    <div class="form-row">
                                        <div class="form-field">
                                            <label class="form-label" for="fullName">HỌ VÀ TÊN <span class="req">*</span></label>
                                            <input class="form-input" type="text" id="fullName" name="fullName"
                                                placeholder="Nguyễn Văn An"
                                                value="${not empty fFullName ? fFullName : (not empty sessionScope.user ? sessionScope.user.fullName : '')}"
                                                required>
                                            <span class="field-error" id="errFullName">Họ tên tối thiểu 2 ký tự.</span>
                                        </div>
                                        <div class="form-field">
                                            <label class="form-label" for="phone">SỐ ĐIỆN THOẠI <span class="req">*</span></label>
                                            <input class="form-input" type="tel" id="phone" name="phone"
                                                placeholder="0901 234 567"
                                                value="${not empty fPhone ? fPhone : (not empty sessionScope.user ? sessionScope.user.phoneNum : '')}"
                                                required>
                                            <span class="field-error" id="errPhone">Số điện thoại không hợp lệ.</span>
                                        </div>
                                    </div>

                                    <div class="form-row single">
                                        <div class="form-field">
                                            <label class="form-label" for="email">EMAIL <span class="req">*</span></label>
                                            <input class="form-input" type="email" id="email" name="email"
                                                placeholder="email@example.com"
                                                value="${not empty fEmail ? fEmail : (not empty sessionScope.user ? sessionScope.user.email : '')}"
                                                required>
                                            <span class="field-error" id="errEmail">Email không hợp lệ.</span>
                                        </div>
                                    </div>

                                    <div class="form-row">
                                        <div class="form-field">
                                            <label class="form-label" for="city">TỈNH / THÀNH PHỐ <span class="req">*</span></label>
                                            <select class="form-select" id="city" name="city" required>
                                                <option value="">-- Chọn tỉnh/thành phố --</option>
                                                <c:set var="selectedCity" value="${not empty fCity ? fCity : ''}" />
                                                <c:forEach var="p" items="${provinces}">
                                                    <option value="${p}" ${p==selectedCity ? 'selected' : ''}>${p}</option>
                                                </c:forEach>
                                            </select>
                                            <span class="field-error" id="errCity">Vui lòng chọn tỉnh/thành phố.</span>
                                        </div>
                                        <div class="form-field">
                                            <label class="form-label" for="address">ĐỊA CHỈ CỤ THỂ <span class="req">*</span></label>
                                            <input class="form-input" type="text" id="address" name="address"
                                                placeholder="VD: Số 32, Ngõ 107/214, Phố Tân Khai, Lĩnh Nam"
                                                value="${not empty fAddress ? fAddress : ''}">
                                            <span class="field-error" id="errAddress">Địa chỉ chỉ được chứa chữ, số, dấu phẩy (,) và dấu gạch chéo (/) và tối thiểu 5 ký tự.</span>
                                        </div>
                                    </div>

                                    <div class="form-row single">
                                        <div class="form-field">
                                            <label class="form-label" for="note">GHI CHÚ CHO ĐƠN HÀNG</label>
                                            <textarea class="form-textarea" id="note" name="note"
                                                placeholder="Giao giờ hành chính, để ở bảo vệ...">${not empty fNote ? fNote : ''}</textarea>
                                        </div>
                                    </div>

                                    <div class="checkout-footer">
                                        <a href="${ctx}/cart" class="btn-back-link">
                                            <svg width="14" height="14" viewBox="0 0 24 24" fill="none"
                                                stroke="currentColor" stroke-width="2" stroke-linecap="round">
                                                <polyline points="15 18 9 12 15 6" />
                                            </svg>
                                            Quay lại giỏ hàng
                                        </a>
                                        <button type="submit" class="btn-next">
                                            Tiếp tục
                                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                                stroke-width="2" stroke-linecap="round">
                                                <polyline points="9 18 15 12 9 6" />
                                            </svg>
                                        </button>
                                    </div>
                                </form>
                            </div>
                        </c:if>

                        <%--==========BƯỚC 2: Thanh toán==========--%>
                        <c:if test="${step == 2}">
                            <div class="checkout-card">
                                <%-- Tóm tắt địa chỉ giao hàng --%>
                                <div class="delivery-review">
                                    <div class="delivery-review-info">
                                        <div class="delivery-review-name">
                                            ${checkout_fullName} · ${checkout_phone}
                                        </div>
                                        <div class="delivery-review-addr">
                                            ${checkout_fullAddress}
                                        </div>
                                    </div>
                                    <a href="${ctx}/checkout" class="btn-review-edit">Sửa</a>
                                </div>

                                <div class="checkout-card-title">Phương thức thanh toán</div>

                                <form method="post" action="${ctx}/checkout/place" id="placeForm">
                                    <%-- COD — duy nhất --%>
                                    <div class="payment-option selected">
                                        <input class="payment-radio" type="radio" name="paymentMethod"
                                            value="COD" id="payCOD" checked>
                                        <div class="payment-icon cod">💵</div>
                                        <div>
                                            <div class="payment-label">Thanh toán khi nhận hàng (COD)</div>
                                            <div class="payment-hint">Trả tiền mặt khi nhận hàng</div>
                                        </div>
                                        <div class="payment-check">
                                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                                stroke-width="2.5" stroke-linecap="round" width="18" height="18">
                                                <polyline points="20 6 9 17 4 12" />
                                            </svg>
                                        </div>
                                    </div>

                                    <%-- Info bar --%>
                                    <div class="payment-info-bar">
                                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                            stroke-width="2" stroke-linecap="round" width="16" height="16">
                                            <circle cx="12" cy="12" r="10" />
                                            <line x1="12" y1="8" x2="12" y2="12" />
                                            <line x1="12" y1="16" x2="12.01" y2="16" />
                                        </svg>
                                        Bạn sẽ thanh toán <strong><span id="payTotalBar"></span></strong> khi nhận hàng. Vui lòng chuẩn bị đủ tiền mặt.
                                    </div>

                                    <div class="checkout-footer">
                                        <a href="${ctx}/checkout" class="btn-back-link">
                                            <svg width="14" height="14" viewBox="0 0 24 24" fill="none"
                                                stroke="currentColor" stroke-width="2" stroke-linecap="round">
                                                <polyline points="15 18 9 12 15 6" />
                                            </svg>
                                            Quay lại
                                        </a>
                                        <button type="submit" class="btn-next">
                                            Đặt hàng
                                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                                stroke-width="2" stroke-linecap="round">
                                                <polyline points="9 18 15 12 9 6" />
                                            </svg>
                                        </button>
                                    </div>
                                </form>
                            </div>
                        </c:if>
                    </div><%-- end left col --%>

                    <%-- Cột phải: order summary --%>
                    <div class="checkout-summary">
                        <div class="summary-title">Đơn hàng (${cartItems.size()} sản phẩm)</div>

                        <c:forEach var="item" items="${cartItems}">
                            <div class="summary-item">
                                <div class="summary-item-img">
                                    <c:choose>
                                        <c:when test="${not empty item.coverImage}">
                                            <img src="${ctx}/uploads/${item.coverImage}" alt="${item.title}"
                                                onerror="this.style.display='none';this.nextElementSibling.style.display='flex'">
                                            <div style="display:none;width:100%;height:100%;align-items:center;justify-content:center">
                                                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                                    stroke-width="1.5" width="20" height="20">
                                                    <path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20" />
                                                    <path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z" />
                                                </svg>
                                            </div>
                                        </c:when>
                                        <c:otherwise>
                                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                                stroke-width="1.5" width="20" height="20">
                                                <path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20" />
                                                <path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z" />
                                            </svg>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                                <div class="summary-item-info">
                                    <div class="summary-item-title">${item.title}</div>
                                    <div class="summary-item-qty">x${item.quantity}</div>
                                </div>
                                <div class="summary-item-price" data-price="${item.price}" data-qty="${item.quantity}">
                                    <!-- set by JS -->
                                </div>
                            </div>
                        </c:forEach>

                        <hr class="summary-divider">
                        <div class="summary-row">
                            <span>Tạm tính</span>
                            <span id="summarySubtotal">—</span>
                        </div>
                        <div class="summary-row">
                            <span>Phí vận chuyển</span>
                            <span class="summary-free">Miễn phí</span>
                        </div>
                        <hr class="summary-divider">
                        <div class="summary-row total">
                            <span>Tổng cộng</span>
                            <span class="summary-total-val" id="summaryTotal">—</span>
                        </div>
                    </div>
                </div><%-- end checkout-layout --%>
            </c:if>

        </div><%-- end checkout-body --%>
    </div><%-- end checkout-page --%>

    <%@ include file="/scripts_common.jsp" %>
    <script>
        window._checkoutSubtotal = ${not empty subtotal ? subtotal : 0};
    </script>
    <script src="${pageContext.request.contextPath}/js/checkout.js"></script>
</body>

</html>