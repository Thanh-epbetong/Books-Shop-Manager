<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <%-- Fragment: rendered inside the order accordion panel via AJAX --%>

            <c:if test="${not empty errorMsg}">
                <div style="padding:16px;color:#dc2626;font-size:.85rem">${errorMsg}</div>
            </c:if>

            <c:if test="${not empty detail}">

                <%--=====PROGRESS STEPS=====--%>
                    <c:if test="${detail.status != 'CANCELLED'}">
                        <div class="order-progress">
                            <c:set var="stepIndex" value="0" />
                            <c:forEach var="step" items="${detail.progressSteps}" varStatus="vs">
                                <c:set var="isDone" value="${detail.isStepDone(vs.index)}" />
                                <c:set var="isCurrent" value="${detail.currentStepIndex == vs.index}" />
                                <c:set var="stepClass" value="${isDone ? 'done' : (isCurrent ? 'current' : '')}" />
                                <div class="progress-step">
                                    <div class="step-circle ${stepClass}">${vs.index + 1}</div>
                                    <div class="step-label ${stepClass}">${detail.getStepLabel(step)}</div>
                                </div>
                            </c:forEach>
                        </div>
                    </c:if>
                    <c:if test="${detail.status == 'CANCELLED'}">
                        <div style="padding:12px 0 16px;display:flex;align-items:center;gap:8px">
                            <span class="badge badge-cancelled" style="font-size:.8rem;padding:4px 12px">Đơn hàng đã bị
                                hủy</span>
                        </div>
                    </c:if>

                    <%--=====ORDER ITEMS=====--%>
                        <div class="order-items">
                            <c:forEach var="item" items="${detail.items}">
                                <div class="order-item">
                                    <c:choose>
                                        <c:when test="${not empty item.coverImage}">
                                            <img class="order-item-img"
                                                src="${pageContext.request.contextPath}/${item.coverImage}"
                                                alt="${item.bookTitle}"
                                                onerror="this.style.display='none';this.nextElementSibling.style.display='flex'">
                                            <div class="order-item-img-placeholder" style="display:none">
                                                <svg width="20" height="20" viewBox="0 0 24 24" fill="none"
                                                    stroke="#b0a09a" stroke-width="1.5">
                                                    <path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20" />
                                                    <path
                                                        d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z" />
                                                </svg>
                                            </div>
                                        </c:when>
                                        <c:otherwise>
                                            <div class="order-item-img-placeholder">
                                                <svg width="20" height="20" viewBox="0 0 24 24" fill="none"
                                                    stroke="#b0a09a" stroke-width="1.5">
                                                    <path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20" />
                                                    <path
                                                        d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z" />
                                                </svg>
                                            </div>
                                        </c:otherwise>
                                    </c:choose>
                                    <div class="order-item-info">
                                        <div class="order-item-title">${item.bookTitle}</div>
                                        <div class="order-item-author">${item.authorName}</div>
                                        <div class="order-item-qty">Số lượng: ${item.quantity}</div>
                                        <%-- Badge "Viết đánh giá" chỉ hiện khi đơn DELIVERED --%>
                                            <c:if test="${detail.status == 'DELIVERED'}">
                                                <button class="btn-write-review"
                                                    onclick="openReviewModal(${item.bookId}, '${item.bookTitle}', '${detail.orderCode}', '${item.coverImage}')"
                                                    data-book-id="${item.bookId}">
                                                    <svg width="13" height="13" viewBox="0 0 24 24" fill="currentColor"
                                                        stroke="none">
                                                        <path
                                                            d="M12 2l3.09 6.26L22 9.27l-5 4.87 1.18 6.88L12 17.77l-6.18 3.25L7 14.14 2 9.27l6.91-1.01L12 2z" />
                                                    </svg>
                                                    Viết đánh giá
                                                </button>
                                            </c:if>
                                    </div>
                                    <div class="order-item-price">
                                        <div class="unit-price">${item.priceDisplay}</div>
                                        <div class="subtotal">${item.subtotalDisplay}</div>
                                    </div>
                                </div>
                            </c:forEach>
                        </div>

                        <%--=====FOOTER=====--%>
                            <div class="order-footer">
                                <div class="order-footer-left">
                                    Phí vận chuyển: <strong>Miễn phí</strong>
                                </div>
                                <div class="order-footer-right">
                                    <c:if test="${detail.status == 'PENDING'}">
                                        <form method="post"
                                            action="${pageContext.request.contextPath}/account/cancel-order"
                                            onsubmit="return confirm('Bạn có chắc muốn hủy đơn hàng này không?')">
                                            <input type="hidden" name="orderId" value="${detail.id}">
                                            <button type="submit" class="btn-cancel">
                                                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                                    stroke-width="2" stroke-linecap="round">
                                                    <circle cx="12" cy="12" r="10" />
                                                    <line x1="15" y1="9" x2="9" y2="15" />
                                                    <line x1="9" y1="9" x2="15" y2="15" />
                                                </svg>
                                                Hủy đơn
                                            </button>
                                        </form>
                                    </c:if>
                                    <div class="order-grand-total">Tổng: ${detail.totalAmountDisplay}</div>
                                </div>
                            </div>

            </c:if>