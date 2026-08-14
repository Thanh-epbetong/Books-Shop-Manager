<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <c:set var="ctx" value="${pageContext.request.contextPath}" />
        <!DOCTYPE html>
        <html lang="vi">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Tìm kiếm sách — Sách Lane</title>
            <meta name="description" content="Tìm kiếm và lọc sách theo danh mục, giá, đánh giá tại BookStore.">
            <link rel="stylesheet" href="${ctx}/css/books.css">
            <link rel="stylesheet" href="${ctx}/css/cart.css">
        </head>

        <body>
            <%--===HEADER===--%>
                <%@ include file="/header_fragment.jsp" %>

                    <%--===CATEGORY NAV===--%>
                        <nav class="cat-nav" aria-label="Danh mục sách">
                            <div class="cat-nav-inner">
                                <a class="cat-link ${empty cat ? 'active' : ''}" href="${ctx}/books">Tất cả</a>
                                <c:forEach var="c" items="${categories}">
                                    <a class="cat-link ${''.concat(c.id) == ''.concat(cat) ? 'active' : ''}"
                                        href="${ctx}/books?cat=${c.id}">${c.name}</a>
                                </c:forEach>
                            </div>
                        </nav>

                        <%--===MAIN FILTER FORM (wraps sidebar + results so sort dropdown works)===--%>
                            <form id="filter-form" action="${ctx}/books" method="GET">

                                <%--===BOOKS LAYOUT===--%>
                                    <div class="books-layout">

                                        <%--==========SIDEBAR==========--%>
                                            <aside class="sidebar">
                                                <div class="sidebar-head">
                                                    <span class="sidebar-head-title">
                                                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                                            stroke-width="2.5" stroke-linecap="round">
                                                            <line x1="4" y1="6" x2="20" y2="6" />
                                                            <line x1="8" y1="12" x2="20" y2="12" />
                                                            <line x1="12" y1="18" x2="20" y2="18" />
                                                        </svg>
                                                        Bộ lọc
                                                    </span>
                                                    <a href="${ctx}/books${not empty q ? '?q='.concat(q) : ''}"
                                                        class="btn-reset">Xóa tất cả</a>
                                                </div>



                                                <div class="filter-form-body">

                                                    <%-- DANH MỤC --%>
                                                        <div class="filter-section">
                                                            <div class="filter-section-title">Danh mục</div>
                                                            <label class="filter-opt">
                                                                <input type="radio" name="cat" value="" ${empty cat
                                                                    ? 'checked' : '' } />
                                                                <span class="filter-opt-label">Tất cả danh mục</span>
                                                            </label>
                                                            <c:forEach var="c" items="${categories}">
                                                                <label class="filter-opt">
                                                                    <input type="radio" name="cat" value="${c.id}"
                                                                        ${''.concat(c.id)=='' .concat(cat) ? 'checked'
                                                                        : '' } />
                                                                    <span class="filter-opt-label">${c.name}</span>
                                                                </label>
                                                            </c:forEach>
                                                        </div>

                                                        <%-- GIÁ --%>
                                                            <div class="filter-section">
                                                                <div class="filter-section-title">Mức giá</div>
                                                                <label class="filter-opt">
                                                                    <input type="radio" name="priceRange" value=""
                                                                        ${empty priceRange ? 'checked' : '' } />
                                                                    <span class="filter-opt-label">Tất cả mức giá</span>
                                                                </label>
                                                                <label class="filter-opt">
                                                                    <input type="radio" name="priceRange" value="lt100k"
                                                                        ${priceRange=='lt100k' ? 'checked' : '' } />
                                                                    <span class="filter-opt-label">Dưới 100.000đ</span>
                                                                </label>
                                                                <label class="filter-opt">
                                                                    <input type="radio" name="priceRange"
                                                                        value="100k-200k" ${priceRange=='100k-200k'
                                                                        ? 'checked' : '' } />
                                                                    <span class="filter-opt-label">100.000đ —
                                                                        200.000đ</span>
                                                                </label>
                                                                <label class="filter-opt">
                                                                    <input type="radio" name="priceRange"
                                                                        value="200k-300k" ${priceRange=='200k-300k'
                                                                        ? 'checked' : '' } />
                                                                    <span class="filter-opt-label">200.000đ —
                                                                        300.000đ</span>
                                                                </label>
                                                                <label class="filter-opt">
                                                                    <input type="radio" name="priceRange" value="gt300k"
                                                                        ${priceRange=='gt300k' ? 'checked' : '' } />
                                                                    <span class="filter-opt-label">Trên 300.000đ</span>
                                                                </label>
                                                            </div>

                                                            <%-- TÌNH TRẠNG --%>
                                                                <div class="filter-section">
                                                                    <div class="filter-section-title">Tình trạng</div>
                                                                    <label class="filter-opt">
                                                                        <input type="radio" name="status" value=""
                                                                            ${empty status ? 'checked' : '' } />
                                                                        <span class="filter-opt-label">Tất cả</span>
                                                                    </label>
                                                                    <label class="filter-opt">
                                                                        <input type="radio" name="status"
                                                                            value="AVAILABLE" ${status=='AVAILABLE'
                                                                            ? 'checked' : '' } />
                                                                        <span class="filter-opt-label">Còn hàng</span>
                                                                    </label>
                                                                    <label class="filter-opt">
                                                                        <input type="radio" name="status"
                                                                            value="OUT_OF_STOCK"
                                                                            ${status=='OUT_OF_STOCK' ? 'checked' : ''
                                                                            } />
                                                                        <span class="filter-opt-label">Hết hàng</span>
                                                                    </label>
                                                                    <label class="filter-opt">
                                                                        <input type="radio" name="status"
                                                                            value="COMING_SOON" ${status=='COMING_SOON'
                                                                            ? 'checked' : '' } />
                                                                        <span class="filter-opt-label">Sắp ra mắt</span>
                                                                    </label>
                                                                </div>

                                                                <%-- ĐÁNH GIÁ --%>
                                                                    <div class="filter-section">
                                                                        <div class="filter-section-title">Đánh giá</div>
                                                                        <label class="filter-opt">
                                                                            <input type="radio" name="rating" value=""
                                                                                ${empty rating ? 'checked' : '' } />
                                                                            <span class="filter-opt-label">Tất cả</span>
                                                                        </label>
                                                                        <label class="filter-opt">
                                                                            <input type="radio" name="rating" value="4"
                                                                                ${rating==4 ? 'checked' : '' } />
                                                                            <span class="filter-opt-label"><span
                                                                                    class="stars-mini">★★★★</span> trở
                                                                                lên</span>
                                                                        </label>
                                                                        <label class="filter-opt">
                                                                            <input type="radio" name="rating" value="3"
                                                                                ${rating==3 ? 'checked' : '' } />
                                                                            <span class="filter-opt-label"><span
                                                                                    class="stars-mini">★★★</span> trở
                                                                                lên</span>
                                                                        </label>
                                                                        <label class="filter-opt">
                                                                            <input type="radio" name="rating" value="2"
                                                                                ${rating==2 ? 'checked' : '' } />
                                                                            <span class="filter-opt-label"><span
                                                                                    class="stars-mini">★★</span> trở
                                                                                lên</span>
                                                                        </label>
                                                                    </div>
                                                </div>

                                                <div class="sidebar-footer">
                                                    <button type="submit" class="btn-apply-filter">
                                                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                                            stroke-width="2.5" stroke-linecap="round">
                                                            <polyline points="20 6 9 17 4 12" />
                                                        </svg>
                                                        Lọc kết quả
                                                    </button>
                                                </div>
                                            </aside>

                                            <%--==========MAIN CONTENT==========--%>
                                                <main class="books-main">

                                                    <%-- Sort bar --%>
                                                        <div class="sort-bar">
                                                            <div class="sort-bar-search">
                                                                <input type="text" name="q" value="${q}"
                                                                    placeholder="Tìm theo tên sách, tác giả, NXB...">
                                                                <button type="submit">
                                                                    <svg viewBox="0 0 24 24" fill="none"
                                                                        stroke="currentColor" stroke-width="2.5"
                                                                        stroke-linecap="round">
                                                                        <circle cx="11" cy="11" r="8" />
                                                                        <line x1="21" y1="21" x2="16.65" y2="16.65" />
                                                                    </svg>
                                                                </button>
                                                            </div>
                                                            <div class="sort-bar-right">
                                                                <select class="sort-select" name="sort"
                                                                    onchange="document.getElementById('filter-form').submit()">
                                                                    <option value="newest" ${sort=='newest' || empty
                                                                        sort ? 'selected' : '' }>Sắp xếp: Mới nhất
                                                                    </option>
                                                                    <option value="price_asc" ${sort=='price_asc'
                                                                        ? 'selected' : '' }>Sắp xếp: Giá tăng dần
                                                                    </option>
                                                                    <option value="price_desc" ${sort=='price_desc'
                                                                        ? 'selected' : '' }>Sắp xếp: Giá giảm dần
                                                                    </option>
                                                                    <option value="rating_desc" ${sort=='rating_desc'
                                                                        ? 'selected' : '' }>Sắp xếp: Đánh giá cao nhất
                                                                    </option>
                                                                </select>
                                                            </div>
                                                        </div>

                                                        <div class="results-count">
                                                            Hiển thị <strong>${books != null ? books.size() :
                                                                0}</strong> /
                                                            <strong>${totalCount}</strong> sản phẩm
                                                        </div>

                                                        <%-- Book Cards Grid --%>
                                                            <div class="results-grid">
                                                                <c:choose>
                                                                    <c:when test="${not empty books}">
                                                                        <c:forEach var="b" items="${books}">
                                                                            <article class="book-card"
                                                                                onclick="location.href='${ctx}/books/${b.id}'">
                                                                                <div class="book-card-img">
                                                                                    <c:choose>
                                                                                        <c:when
                                                                                            test="${not empty b.coverImage}">
                                                                                            <img src="${ctx}/uploads/${b.coverImage}"
                                                                                                alt="${b.title}"
                                                                                                onerror="this.style.display='none';this.nextElementSibling.style.display='flex'">
                                                                                            <div class="book-placeholder"
                                                                                                style="display:none">
                                                                                                <svg viewBox="0 0 24 24"
                                                                                                    fill="none"
                                                                                                    stroke="currentColor"
                                                                                                    stroke-width="1.5">
                                                                                                    <path
                                                                                                        d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20" />
                                                                                                    <path
                                                                                                        d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z" />
                                                                                                </svg>
                                                                                                <span>${b.title}</span>
                                                                                            </div>
                                                                                        </c:when>
                                                                                        <c:otherwise>
                                                                                            <div
                                                                                                class="book-placeholder">
                                                                                                <svg viewBox="0 0 24 24"
                                                                                                    fill="none"
                                                                                                    stroke="currentColor"
                                                                                                    stroke-width="1.5">
                                                                                                    <path
                                                                                                        d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20" />
                                                                                                    <path
                                                                                                        d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z" />
                                                                                                </svg>
                                                                                                <span>${b.title}</span>
                                                                                            </div>
                                                                                        </c:otherwise>
                                                                                    </c:choose>
                                                                                    <div class="book-overlay">
                                                                                        <button type="button" class="btn-quick"
                                                                                            onclick="event.stopPropagation();location.href='${ctx}/books/${b.id}'">
                                                                                            <svg viewBox="0 0 24 24"
                                                                                                fill="none"
                                                                                                stroke="currentColor"
                                                                                                stroke-width="2"
                                                                                                stroke-linecap="round">
                                                                                                <circle cx="11" cy="11"
                                                                                                    r="8" />
                                                                                                <line x1="21" y1="21"
                                                                                                    x2="16.65"
                                                                                                    y2="16.65" />
                                                                                            </svg>
                                                                                            Xem nhanh
                                                                                        </button>
                                                                                    </div>
                                                                                </div>
                                                                                <div class="book-info">
                                                                                    <div class="book-author">
                                                                                        ${b.authorName}
                                                                                    </div>
                                                                                    <div class="book-title">${b.title}
                                                                                    </div>
                                                                                    <div class="book-stars">
                                                                                        <span
                                                                                            class="stars">${b.ratingStars}</span>
                                                                                        <c:if
                                                                                            test="${b.reviewCount > 0}">
                                                                                            <span
                                                                                                class="review-count">${b.ratingDisplay}
                                                                                                (${b.reviewCountDisplay})</span>
                                                                                        </c:if>
                                                                                        <c:if
                                                                                            test="${b.reviewCount == 0}">
                                                                                            <span
                                                                                                class="review-count">(Chưa
                                                                                                có)</span>
                                                                                        </c:if>
                                                                                    </div>
                                                                                    <div class="book-price">
                                                                                        ${b.priceDisplay}</div>
                                                                                    <button class="btn-add-cart"
                                                                                        data-book-id="${b.id}"
                                                                                        data-title="${b.title}"
                                                                                        data-price="${b.price}"
                                                                                        data-cover="${b.coverImage}"
                                                                                        data-author="${b.authorName}"
                                                                                        onclick="event.stopPropagation();addToCart(this)">
                                                                                        Thêm vào giỏ
                                                                                    </button>
                                                                                </div>
                                                                            </article>
                                                                        </c:forEach>
                                                                    </c:when>
                                                                    <c:otherwise>
                                                                        <div class="empty-state">
                                                                            <svg viewBox="0 0 24 24" fill="none"
                                                                                stroke="currentColor" stroke-width="1.5"
                                                                                stroke-linecap="round">
                                                                                <circle cx="11" cy="11" r="8" />
                                                                                <line x1="21" y1="21" x2="16.65"
                                                                                    y2="16.65" />
                                                                                <line x1="8" y1="11" x2="14" y2="11" />
                                                                            </svg>
                                                                            <h3>Không tìm thấy sách phù hợp</h3>
                                                                            <p>Thử thay đổi từ khóa hoặc điều chỉnh bộ
                                                                                lọc
                                                                                để tìm được kết quả tốt hơn.</p>
                                                                            <a href="${ctx}/books"><button
                                                                                    class="btn-clear-search">Xóa bộ
                                                                                    lọc</button></a>
                                                                        </div>
                                                                    </c:otherwise>
                                                                </c:choose>
                                                            </div>

                                                            <%-- Pagination --%>
                                                                <c:if test="${totalPages > 1}">
                                                                    <div class="pagination">
                                                                        <%-- Prev --%>
                                                                            <c:choose>
                                                                                <c:when test="${page > 1}">
                                                                                    <button type="submit" name="page"
                                                                                        value="${page - 1}"
                                                                                        class="page-btn">
                                                                                        <svg viewBox="0 0 24 24"
                                                                                            fill="none"
                                                                                            stroke="currentColor"
                                                                                            stroke-width="2.5"
                                                                                            stroke-linecap="round"
                                                                                            width="14" height="14">
                                                                                            <polyline
                                                                                                points="15 18 9 12 15 6" />
                                                                                        </svg>
                                                                                    </button>
                                                                                </c:when>
                                                                                <c:otherwise>
                                                                                    <button type="button"
                                                                                        class="page-btn disabled"
                                                                                        disabled>
                                                                                        <svg viewBox="0 0 24 24"
                                                                                            fill="none"
                                                                                            stroke="currentColor"
                                                                                            stroke-width="2.5"
                                                                                            stroke-linecap="round"
                                                                                            width="14" height="14">
                                                                                            <polyline
                                                                                                points="15 18 9 12 15 6" />
                                                                                        </svg>
                                                                                    </button>
                                                                                </c:otherwise>
                                                                            </c:choose>

                                                                            <%-- Page numbers (show ±2 around current)
                                                                                --%>
                                                                                <c:forEach begin="1" end="${totalPages}"
                                                                                    var="p">
                                                                                    <c:if
                                                                                        test="${p >= page - 2 && p <= page + 2}">
                                                                                        <button type="submit"
                                                                                            name="page" value="${p}"
                                                                                            class="page-btn ${p == page ? 'active' : ''}">${p}</button>
                                                                                    </c:if>
                                                                                </c:forEach>

                                                                                <%-- Next --%>
                                                                                    <c:choose>
                                                                                        <c:when
                                                                                            test="${page < totalPages}">
                                                                                            <button type="submit"
                                                                                                name="page"
                                                                                                value="${page + 1}"
                                                                                                class="page-btn">
                                                                                                <svg viewBox="0 0 24 24"
                                                                                                    fill="none"
                                                                                                    stroke="currentColor"
                                                                                                    stroke-width="2.5"
                                                                                                    stroke-linecap="round"
                                                                                                    width="14"
                                                                                                    height="14">
                                                                                                    <polyline
                                                                                                        points="9 18 15 12 9 6" />
                                                                                                </svg>
                                                                                            </button>
                                                                                        </c:when>
                                                                                        <c:otherwise>
                                                                                            <button type="button"
                                                                                                class="page-btn disabled"
                                                                                                disabled>
                                                                                                <svg viewBox="0 0 24 24"
                                                                                                    fill="none"
                                                                                                    stroke="currentColor"
                                                                                                    stroke-width="2.5"
                                                                                                    stroke-linecap="round"
                                                                                                    width="14"
                                                                                                    height="14">
                                                                                                    <polyline
                                                                                                        points="9 18 15 12 9 6" />
                                                                                                </svg>
                                                                                            </button>
                                                                                        </c:otherwise>
                                                                                    </c:choose>
                                                                    </div>
                                                                </c:if>

                                                </main>
                                    </div><%-- end .books-layout --%>
                            </form><%-- end #filter-form --%>

                                <%--===FOOTER===--%>
                                    <%@ include file="/footer_fragment.jsp" %>

                                        <script src="${pageContext.request.contextPath}/js/books.js"></script>

                                        <%@ include file="/scripts_common.jsp" %>
        </body>

        </html>