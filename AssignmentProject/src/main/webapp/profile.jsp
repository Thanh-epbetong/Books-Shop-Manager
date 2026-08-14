<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Tài khoản của tôi – Sách Lane</title>
        <meta name="description" content="Quản lý thông tin cá nhân, đổi mật khẩu và xem lịch sử đơn hàng trên Sách Lane.">
        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/home.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/cart.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/profile.css">
    </head>
    <body>

        <%-- ===== HEADER ===== --%>
        <%@ include file="/header_fragment.jsp" %>

        <%-- ===== PROFILE BODY ===== --%>
        <div class="profile-page">

            <%-- Sidebar --%>
            <aside class="profile-sidebar">
                <ul class="sidebar-nav">
                    <li>
                        <a href="${pageContext.request.contextPath}/account?tab=info"
                           class="${activeTab == 'info' ? 'active' : ''}">
                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round">
                            <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/>
                            </svg>
                            Thông tin cá nhân
                        </a>
                    </li>
                    <li>
                        <a href="${pageContext.request.contextPath}/account?tab=password"
                           class="${activeTab == 'password' ? 'active' : ''}">
                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round">
                            <rect x="3" y="11" width="18" height="11" rx="2"/><path d="M7 11V7a5 5 0 0 1 10 0v4"/>
                            </svg>
                            Đổi mật khẩu
                        </a>
                    </li>
                    <li>
                        <a href="${pageContext.request.contextPath}/account?tab=orders"
                           class="${activeTab == 'orders' ? 'active' : ''}">
                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round">
                            <path d="M9 5H7a2 2 0 0 0-2 2v12a2 2 0 0 0 2 2h10a2 2 0 0 0 2-2V7a2 2 0 0 0-2-2h-2"/>
                            <rect x="9" y="3" width="6" height="4" rx="1"/><path d="M9 12h6M9 16h4"/>
                            </svg>
                            Đơn hàng
                        </a>
                    </li>
                </ul>
            </aside>

            <%-- Main panel --%>
            <main class="profile-panel">

                <%-- ===== TAB: THÔNG TIN CÁ NHÂN ===== --%>
                <c:if test="${activeTab == 'info'}">
                    <h1 class="panel-title">Thông tin cá nhân</h1>
                    <p class="panel-subtitle">Cập nhật họ và tên và thông tin liên lạc của bạn.</p>

                    <c:if test="${not empty profileSuccess}">
                        <div class="alert alert-success">
                            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="20 6 9 17 4 12"/></svg>
                            ${profileSuccess}
                        </div>
                    </c:if>
                    <c:if test="${not empty profileError}">
                        <div class="alert alert-error">
                            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="10"/><line x1="15" y1="9" x2="9" y2="15"/><line x1="9" y1="9" x2="15" y2="15"/></svg>
                            ${profileError}
                        </div>
                    </c:if>

                    <form action="${pageContext.request.contextPath}/account/update-info" method="post">
                        <div class="form-grid">
                            <div class="form-field">
                                <label class="form-label">Tên đăng nhập</label>
                                <input class="form-input" type="text" value="${profileUser.username}" disabled>
                            </div>
                            <div class="form-field">
                                <label class="form-label">Email<span class="req">*</span></label>
                                <input class="form-input" type="email" name="email" value="${profileUser.email}" required>
                            </div>
                            <div class="form-field">
                                <label class="form-label">Họ và tên<span class="req">*</span></label>
                                <input class="form-input" type="text" name="fullName" value="${profileUser.fullName}" required>
                            </div>
                            <div class="form-field">
                                <label class="form-label">Số điện thoại</label>
                                <input class="form-input" type="tel" name="phoneNum" value="${profileUser.phoneNum}" placeholder="VD: 0901234567">
                            </div>
                        </div>
                        <div class="form-actions">
                            <button type="submit" class="btn-save">
                                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><path d="M19 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h11l5 5v11a2 2 0 0 1-2 2z"/><polyline points="17 21 17 13 7 13 7 21"/><polyline points="7 3 7 8 15 8"/></svg>
                                Lưu thay đổi
                            </button>
                        </div>
                    </form>
                </c:if>

                <%-- ===== TAB: ĐỔI MẬT KHẨU ===== --%>
                <c:if test="${activeTab == 'password'}">
                    <h1 class="panel-title">Đổi mật khẩu</h1>
                    <p class="panel-subtitle">Để bảo mật, hãy sử dụng mật khẩu mạnh và không chia sẻ với ai.</p>

                    <c:if test="${not empty pwSuccess}">
                        <div class="alert alert-success">
                            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="20 6 9 17 4 12"/></svg>
                            ${pwSuccess}
                        </div>
                    </c:if>
                    <c:if test="${not empty pwError}">
                        <div class="alert alert-error">
                            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="10"/><line x1="15" y1="9" x2="9" y2="15"/><line x1="9" y1="9" x2="15" y2="15"/></svg>
                            ${pwError}
                        </div>
                    </c:if>

                    <form action="${pageContext.request.contextPath}/account/change-password" method="post">
                        <div class="form-grid single">
                            <div class="form-field">
                                <label class="form-label">Mật khẩu hiện tại<span class="req">*</span></label>
                                <input class="form-input" type="password" name="currentPassword" required placeholder="••••••••">
                            </div>
                            <div class="form-field">
                                <label class="form-label">Mật khẩu mới<span class="req">*</span></label>
                                <input class="form-input" type="password" name="newPassword" id="newPw" required placeholder="Ít nhất 6 ký tự">
                            </div>
                            <div class="form-field">
                                <label class="form-label">Xác nhận mật khẩu mới<span class="req">*</span></label>
                                <input class="form-input" type="password" name="confirmPassword" id="confirmPw" required placeholder="Nhập lại mật khẩu mới">
                                <span id="pwMatchErr" style="font-size:.76rem;color:#dc2626;display:none">Mật khẩu xác nhận không khớp.</span>
                            </div>
                        </div>
                        <div class="form-actions">
                            <button type="submit" class="btn-save" onclick="return checkPwMatch()">
                                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><rect x="3" y="11" width="18" height="11" rx="2"/><path d="M7 11V7a5 5 0 0 1 10 0v4"/></svg>
                                Đổi mật khẩu
                            </button>
                        </div>
                    </form>
                </c:if>

                <%-- ===== TAB: ĐƠN HÀNG ===== --%>
                <c:if test="${activeTab == 'orders'}">
                    <h1 class="panel-title">Lịch sử đơn hàng</h1>

                    <c:if test="${not empty orderSuccess}">
                        <div class="alert alert-success">
                            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="20 6 9 17 4 12"/></svg>
                            ${orderSuccess}
                        </div>
                    </c:if>
                    <c:if test="${not empty orderError}">
                        <div class="alert alert-error">
                            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="10"/><line x1="15" y1="9" x2="9" y2="15"/><line x1="9" y1="9" x2="15" y2="15"/></svg>
                            ${orderError}
                        </div>
                    </c:if>

                    <div class="orders-stats">
                        <div class="stat-card">
                            <div class="stat-num">${orderTotal}</div>
                            <div class="stat-label">Tổng đơn</div>
                        </div>
                        <div class="stat-card">
                            <div class="stat-num" style="color:#0e7490">${orderDelivering}</div>
                            <div class="stat-label">Đang giao</div>
                        </div>
                        <div class="stat-card">
                            <div class="stat-num" style="color:#6d28d9">${orderProcessing}</div>
                            <div class="stat-label">Đang xử lý</div>
                        </div>
                    </div>

                    <div class="order-total-header">
                        <span class="order-total-count">${orderTotal} đơn hàng</span>
                    </div>

                    <c:choose>
                        <c:when test="${empty orders}">
                            <div class="empty-state">
                                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5"><path d="M9 5H7a2 2 0 0 0-2 2v12a2 2 0 0 0 2 2h10a2 2 0 0 0 2-2V7a2 2 0 0 0-2-2h-2"/><rect x="9" y="3" width="6" height="4" rx="1"/></svg>
                                <p>Bạn chưa có đơn hàng nào.</p>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="order-list">
                                <c:forEach var="o" items="${orders}" varStatus="st">
                                    <div class="order-row" id="orderRow${o.id}">
                                        <%-- Row header (clickable) --%>
                                        <div class="order-row-header" onclick="toggleOrder(${o.id})">
                                            <span class="order-code">#${o.orderCode}</span>
                                            <div class="order-meta">
                                                <div class="order-date">${o.orderDateDisplay}</div>
                                                <div class="order-product-count">${o.itemCount} sản phẩm</div>
                                            </div>
                                            <span class="badge ${o.statusCss}">${o.statusLabel}</span>
                                            <span class="order-total-price">${o.totalAmountDisplay}</span>
                                            <svg class="chevron" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round">
                                            <polyline points="6 9 12 15 18 9"/>
                                            </svg>
                                        </div>

                                        <%-- Detail panel (hidden, loaded on demand) --%>
                                        <div class="order-detail-panel" id="detail${o.id}" data-loaded="false" data-orderid="${o.id}">
                                            <div class="loading-placeholder" style="padding:20px;text-align:center;color:#9a8a7a;font-size:.85rem">Đang tải...</div>
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </c:if>

            </main>
        </div>

        <%@ include file="/scripts_common.jsp" %>

        <%-- ===== REVIEW MODAL ===== --%>

        <div class="review-backdrop" id="reviewBackdrop" onclick="if (event.target === this)closeReviewModal()">
            <div class="review-modal" role="dialog" aria-modal="true" aria-labelledby="reviewModalTitle">
                <button class="review-modal-close" onclick="closeReviewModal()" title="Đóng">✕</button>

                <div class="review-modal-head">
                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="#7b1f35" stroke-width="2" stroke-linecap="round"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/></svg>
                    <span id="reviewModalTitle">Đánh giá sách</span>
                </div>

                <%-- Book preview --%>
                <div class="review-book-preview">
                    <div class="review-book-thumb" id="reviewBookThumb">
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="#9a8a7a" stroke-width="1.5"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/></svg>
                    </div>
                    <div>
                        <div class="review-book-name" id="reviewBookName">—</div>
                        <div class="review-order-code" id="reviewOrderCode"></div>
                    </div>
                </div>

                <%-- Alert --%>
                <div class="review-alert" id="reviewAlert" style="display:none"></div>

                <%-- Stars --%>
                <div class="star-section-label">ĐÁNH GIÁ CỦA BẠN <span style="color:#dc2626">*</span></div>
                <div class="star-picker" id="starPicker">
                    <button class="star-btn" data-star="1" onclick="setStar(1)">★</button>
                    <button class="star-btn" data-star="2" onclick="setStar(2)">★</button>
                    <button class="star-btn" data-star="3" onclick="setStar(3)">★</button>
                    <button class="star-btn" data-star="4" onclick="setStar(4)">★</button>
                    <button class="star-btn" data-star="5" onclick="setStar(5)">★</button>
                    <span class="star-label" id="starLabel"></span>
                </div>

                <%-- Comment --%>
                <div class="review-comment-label">NHẬN XÉT</div>
                <textarea class="review-textarea" id="reviewComment" maxlength="500"
                          placeholder="Chia sẻ cảm nhận của bạn về cuốn sách này — nội dung, văn phong, có nên đọc không?..."
                          oninput="document.getElementById('reviewCharCount').textContent=this.value.length+'/500'"></textarea>
                <div class="review-char-count" id="reviewCharCount">0/500</div>

                <%-- Footer --%>
                <div class="review-modal-footer">
                    <button class="btn-review-cancel" onclick="closeReviewModal()">Hủy</button>
                    <button class="btn-review-submit" id="btnSubmitReview" onclick="submitReview()">
                        <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><line x1="22" y1="2" x2="11" y2="13"/><polygon points="22 2 15 22 11 13 2 9 22 2"/></svg>
                        Gửi đánh giá
                    </button>
                </div>
            </div>
        </div>

        <script src="${pageContext.request.contextPath}/js/profile.js"></script>
</body>
</html>
