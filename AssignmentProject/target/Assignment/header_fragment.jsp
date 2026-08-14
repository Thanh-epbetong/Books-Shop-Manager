<%@page pageEncoding="UTF-8" %>
<%-- header_fragment.jsp Dùng chung cho tất cả trang người dùng. Include bằng: <%@ include file="/header_fragment.jsp"
    %>
    --%>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <header class="site-header">
            <div class="header-inner">
                <a class="logo" href="${pageContext.request.contextPath}/">
                    <div class="logo-icon">
                        <svg viewBox="0 0 24 24" fill="none" stroke="#fff" stroke-width="2" stroke-linecap="round">
                            <path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20" />
                            <path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z" />
                        </svg>
                    </div>
                    Sách Lane
                </a>

                <form class="search-form" action="${pageContext.request.contextPath}/books" method="get">
                    <input type="text" name="q" placeholder="Tìm kiếm tên sách, tác giả, NXB...">
                    <button type="submit">
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"
                            stroke-linecap="round">
                            <circle cx="11" cy="11" r="8" />
                            <line x1="21" y1="21" x2="16.65" y2="16.65" />
                        </svg>
                    </button>
                </form>

                <div class="header-actions">
                    <a href="${pageContext.request.contextPath}/cart" class="btn-cart" id="btnCart" title="Giỏ hàng"
                        aria-label="Giỏ hàng">
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"
                            stroke-linecap="round">
                            <circle cx="9" cy="21" r="1" />
                            <circle cx="20" cy="21" r="1" />
                            <path d="M1 1h4l2.68 13.39a2 2 0 0 0 2 1.61h9.72a2 2 0 0 0 2-1.61L23 6H6" />
                        </svg>
                        <span class="cart-badge" id="cartBadge" style="display:none">0</span>
                    </a>

                    <c:choose>
                        <c:when test="${not empty sessionScope.user}">
                            <a href="${pageContext.request.contextPath}/account" class="user-chip">
                                <span class="avatar-circle">${sessionScope.user.avatarLetter}</span>
                                <span class="user-chip-name">${sessionScope.user.fullName}</span>
                            </a>
                            <form method="post" action="${pageContext.request.contextPath}/auth/logout"
                                style="margin:0">
                                <button type="submit" class="btn-logout-icon" title="Đăng xuất">
                                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                        stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                        <path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4" />
                                        <polyline points="16 17 21 12 16 7" />
                                        <line x1="21" y1="12" x2="9" y2="12" />
                                    </svg>
                                </button>
                            </form>
                        </c:when>
                        <c:otherwise>
                            <button class="btn-login" id="btnOpenLogin" onclick="openAuthModal('login')">Đăng
                                nhập</button>
                            <button class="btn-register" id="btnOpenRegister" onclick="openAuthModal('register')">Đăng
                                ký</button>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </header>