<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html lang="vi">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>${book.title} – Sách Lane</title>
            <link
                href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&family=Playfair+Display:ital,wght@0,700;1,600&display=swap"
                rel="stylesheet">
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/book-detail.css">
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/cart.css">
        </head>

        <body>
            <%-- HEADER --%>
                <%@ include file="/header_fragment.jsp" %>

                    <%-- CATEGORY NAV --%>
                        <nav class="cat-nav">
                            <div class="cat-nav-inner">
                                <a class="cat-link" href="${pageContext.request.contextPath}/">Tất cả</a>
                                <c:forEach var="cat" items="${categories}">
                                    <a class="cat-link ${cat.id == book.categoryId ? 'active' : ''}"
                                        href="${pageContext.request.contextPath}/?cat=${cat.id}">${cat.name}</a>
                                </c:forEach>
                            </div>
                        </nav>

                        <%-- BREADCRUMB --%>
                            <div class="breadcrumb">
                                <a href="${pageContext.request.contextPath}/">Trang chủ</a>
                                <span class="sep">›</span>
                                <a
                                    href="${pageContext.request.contextPath}/?cat=${book.categoryId}">${book.categoryName}</a>
                                <span class="sep">›</span>
                                <span class="current">${book.title}</span>
                            </div>

                            <%--=====SECTION 1: BOOK HERO=====--%>
                                <div class="book-hero">
                                    <%-- Cover --%>
                                        <div class="cover-wrap">
                                            <div class="cover-main">
                                                <c:choose>
                                                    <c:when test="${not empty book.coverImage}">
                                                        <img src="${pageContext.request.contextPath}/uploads/${book.coverImage}"
                                                            alt="${book.title}"
                                                            onerror="this.style.display='none';this.nextElementSibling.style.display='flex'">
                                                        <div class="cover-ph" style="display:none">
                                                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                                                stroke-width="1.2">
                                                                <path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20" />
                                                                <path
                                                                    d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z" />
                                                            </svg>
                                                            <span>${book.title}</span>
                                                        </div>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <div class="cover-ph">
                                                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                                                stroke-width="1.2">
                                                                <path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20" />
                                                                <path
                                                                    d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z" />
                                                            </svg>
                                                            <span>${book.title}</span>
                                                        </div>
                                                    </c:otherwise>
                                                </c:choose>
                                            </div>
                                            <c:if test="${book.status == 'AVAILABLE'}">
                                                <span class="cover-badge">Còn hàng</span>
                                            </c:if>
                                        </div>

                                        <%-- Info --%>
                                            <div class="book-info-col">
                                                <span class="info-cat-tag">${book.categoryName}</span>
                                                <h1 class="book-detail-title">${book.title}</h1>
                                                <div class="book-detail-author">
                                                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                                        stroke-width="2" stroke-linecap="round">
                                                        <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2" />
                                                        <circle cx="12" cy="7" r="4" />
                                                    </svg>
                                                    <span>Tác giả: <a href="#">${book.authorName}</a></span>
                                                </div>

                                                <div class="stars-row">
                                                    <c:choose>
                                                        <c:when test="${reviewStats.totalCount > 0}">
                                                            <span class="stars-big">${reviewStats.filledStars}</span>
                                                            <span class="rating-num">${reviewStats.avgDisplay}</span>
                                                            <span class="review-cnt">(${reviewStats.totalDisplay} đánh
                                                                giá)</span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="stars-big">★★★★★</span>
                                                            <span class="rating-num">—</span>
                                                            <span class="review-cnt">(Chưa có đánh giá)</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </div>

                                                <div class="divider"></div>

                                                <div class="price-row">
                                                    <span class="price-main">${book.priceDisplay}</span>
                                                </div>

                                                <div class="qty-row">
                                                    <span class="qty-label">Số lượng:</span>
                                                    <div class="qty-stepper">
                                                        <button class="qty-btn" onclick="changeQty(-1)"
                                                            type="button">−</button>
                                                        <input class="qty-input" id="qtyInput" type="number" value="1"
                                                            min="1" max="999" oninput="clampQty(this)"
                                                            onblur="clampQty(this)">
                                                        <button class="qty-btn" onclick="changeQty(1)"
                                                            type="button">+</button>
                                                    </div>
                                                </div>

                                                <div class="action-btns">
                                                    <button class="btn-add-cart-lg" data-book-id="${book.id}"
                                                        data-title="${book.title}" data-price="${book.price}"
                                                        data-cover="${book.coverImage}" data-author="${book.authorName}"
                                                        onclick="addToCartDetail(this)">
                                                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none"
                                                            stroke="currentColor" stroke-width="2"
                                                            stroke-linecap="round">
                                                            <circle cx="9" cy="21" r="1" />
                                                            <circle cx="20" cy="21" r="1" />
                                                            <path
                                                                d="M1 1h4l2.68 13.39a2 2 0 0 0 2 1.61h9.72a2 2 0 0 0 2-1.61L23 6H6" />
                                                        </svg>
                                                        Thêm vào giỏ
                                                    </button>
                                                    <button class="btn-buy-now" onclick="buyNow(${book.id})">
                                                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none"
                                                            stroke="currentColor" stroke-width="2"
                                                            stroke-linecap="round">
                                                            <polyline points="13 17 18 12 13 7" />
                                                            <polyline points="6 17 11 12 6 7" />
                                                        </svg>
                                                        Mua ngay
                                                    </button>
                                                </div>

                                                <div class="divider"></div>

                                                <div class="quick-specs">
                                                    <c:if test="${book.pageCount > 0}">
                                                        <div class="spec-chip">
                                                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                                                stroke-width="2" stroke-linecap="round">
                                                                <path
                                                                    d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z" />
                                                                <polyline points="14 2 14 8 20 8" />
                                                            </svg>
                                                            <span><strong>${book.pageCount}</strong> trang</span>
                                                        </div>
                                                    </c:if>
                                                    <c:if test="${book.publicationYear != null}">
                                                        <div class="spec-chip">
                                                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                                                stroke-width="2" stroke-linecap="round">
                                                                <rect x="3" y="4" width="18" height="18" rx="2"
                                                                    ry="2" />
                                                                <line x1="16" y1="2" x2="16" y2="6" />
                                                                <line x1="8" y1="2" x2="8" y2="6" />
                                                                <line x1="3" y1="10" x2="21" y2="10" />
                                                            </svg>
                                                            <span>Xuất bản
                                                                <strong>${book.publicationYear}</strong></span>
                                                        </div>
                                                    </c:if>
                                                    <div class="spec-chip">
                                                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                                            stroke-width="2" stroke-linecap="round">
                                                            <path d="M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z" />
                                                            <polyline points="9 22 9 12 15 12 15 22" />
                                                        </svg>
                                                        <span>${book.publisherName}</span>
                                                    </div>
                                                </div>
                                            </div>
                                </div>


                                <%--=====SECTION 2: TABS (Mô tả / Chi tiết sách / Đánh giá)=====--%>
                                    <div class="book-tabs-section">
                                        <div class="tab-container">

                                            <%-- Tab navigation --%>
                                                <nav class="tab-nav" role="tablist">
                                                    <button class="tab-btn active" id="tab-desc"
                                                        onclick="switchTab('desc')" role="tab" aria-selected="true">Mô
                                                        tả</button>
                                                    <button class="tab-btn" id="tab-detail"
                                                        onclick="switchTab('detail')" role="tab"
                                                        aria-selected="false">Chi tiết sách</button>
                                                    <button class="tab-btn" id="tab-review"
                                                        onclick="switchTab('review')" role="tab" aria-selected="false">
                                                        Đánh giá<c:if test="${reviewStats.totalCount > 0}">
                                                            (${reviewStats.totalDisplay})</c:if>
                                                    </button>
                                                </nav>

                                                <%-- Panel 1: Mô tả --%>
                                                    <div class="tab-panel active" id="panel-desc" role="tabpanel">
                                                        <c:choose>
                                                            <c:when test="${not empty book.description}">
                                                                <p class="book-desc-text">${book.description}</p>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <p class="book-desc-text"
                                                                    style="color:#9a8a7a;font-style:italic">Chưa có mô
                                                                    tả cho cuốn sách này.</p>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </div>

                                                    <%-- Panel 2: Chi tiết sách --%>
                                                        <div class="tab-panel" id="panel-detail" role="tabpanel">
                                                            <div class="detail-table">
                                                                <div class="detail-row">
                                                                    <div class="detail-key">Tên sách</div>
                                                                    <div class="detail-val">${book.title}</div>
                                                                </div>
                                                                <div class="detail-row">
                                                                    <div class="detail-key">Tác giả</div>
                                                                    <div class="detail-val">${book.authorName}</div>
                                                                </div>
                                                                <div class="detail-row">
                                                                    <div class="detail-key">Nhà xuất bản</div>
                                                                    <div class="detail-val">${book.publisherName}</div>
                                                                </div>
                                                                <c:if test="${book.pageCount > 0}">
                                                                    <div class="detail-row">
                                                                        <div class="detail-key">Số trang</div>
                                                                        <div class="detail-val">${book.pageCount} trang
                                                                        </div>
                                                                    </div>
                                                                </c:if>
                                                                <div class="detail-row">
                                                                    <div class="detail-key">Ngôn ngữ</div>
                                                                    <div class="detail-val">Tiếng Việt</div>
                                                                </div>
                                                                <div class="detail-row">
                                                                    <div class="detail-key">Thể loại</div>
                                                                    <div class="detail-val">${book.categoryName}</div>
                                                                </div>
                                                                <c:if test="${book.publicationYear != null}">
                                                                    <div class="detail-row">
                                                                        <div class="detail-key">Năm xuất bản</div>
                                                                        <div class="detail-val">${book.publicationYear}
                                                                        </div>
                                                                    </div>
                                                                </c:if>
                                                                <div class="detail-row">
                                                                    <div class="detail-key">Tình trạng</div>
                                                                    <div class="detail-val">
                                                                        <c:choose>
                                                                            <c:when
                                                                                test="${book.status == 'AVAILABLE'}">
                                                                                <span class="status-avail">Còn
                                                                                    hàng</span>
                                                                            </c:when>
                                                                            <c:otherwise>
                                                                                <span
                                                                                    class="status-out">${book.statusDisplay}</span>
                                                                            </c:otherwise>
                                                                        </c:choose>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>

                                                        <%-- Panel 3: Đánh giá --%>
                                                            <div class="tab-panel" id="panel-review" role="tabpanel">

                                                                <%-- Stats box --%>
                                                                    <c:choose>
                                                                        <c:when test="${reviewStats.totalCount > 0}">
                                                                            <div class="review-stats-box">
                                                                                <div class="review-avg-side">
                                                                                    <div class="avg-big">
                                                                                        ${reviewStats.avgDisplay}</div>
                                                                                    <div class="avg-stars">
                                                                                        ${reviewStats.filledStars}</div>
                                                                                    <div class="avg-total">
                                                                                        ${reviewStats.totalDisplay} đánh
                                                                                        giá</div>
                                                                                </div>
                                                                                <div class="review-dist-side">
                                                                                    <div class="dist-row">
                                                                                        <span class="dist-label">5
                                                                                            ★</span>
                                                                                        <div class="dist-bar-wrap">
                                                                                            <div class="dist-bar-fill"
                                                                                                style="width:${reviewStats.getPct(5)}%">
                                                                                            </div>
                                                                                        </div>
                                                                                        <span
                                                                                            class="dist-pct">${reviewStats.getPct(5)}%</span>
                                                                                    </div>
                                                                                    <div class="dist-row">
                                                                                        <span class="dist-label">4
                                                                                            ★</span>
                                                                                        <div class="dist-bar-wrap">
                                                                                            <div class="dist-bar-fill"
                                                                                                style="width:${reviewStats.getPct(4)}%">
                                                                                            </div>
                                                                                        </div>
                                                                                        <span
                                                                                            class="dist-pct">${reviewStats.getPct(4)}%</span>
                                                                                    </div>
                                                                                    <div class="dist-row">
                                                                                        <span class="dist-label">3
                                                                                            ★</span>
                                                                                        <div class="dist-bar-wrap">
                                                                                            <div class="dist-bar-fill"
                                                                                                style="width:${reviewStats.getPct(3)}%">
                                                                                            </div>
                                                                                        </div>
                                                                                        <span
                                                                                            class="dist-pct">${reviewStats.getPct(3)}%</span>
                                                                                    </div>
                                                                                    <div class="dist-row">
                                                                                        <span class="dist-label">2
                                                                                            ★</span>
                                                                                        <div class="dist-bar-wrap">
                                                                                            <div class="dist-bar-fill"
                                                                                                style="width:${reviewStats.getPct(2)}%">
                                                                                            </div>
                                                                                        </div>
                                                                                        <span
                                                                                            class="dist-pct">${reviewStats.getPct(2)}%</span>
                                                                                    </div>
                                                                                    <div class="dist-row">
                                                                                        <span class="dist-label">1
                                                                                            ★</span>
                                                                                        <div class="dist-bar-wrap">
                                                                                            <div class="dist-bar-fill"
                                                                                                style="width:${reviewStats.getPct(1)}%">
                                                                                            </div>
                                                                                        </div>
                                                                                        <span
                                                                                            class="dist-pct">${reviewStats.getPct(1)}%</span>
                                                                                    </div>
                                                                                </div>
                                                                            </div>

                                                                            <%-- Review cards list --%>
                                                                                <div class="review-list">
                                                                                    <c:forEach var="rv"
                                                                                        items="${reviews}">
                                                                                        <div class="review-card">
                                                                                            <div
                                                                                                class="review-card-header">
                                                                                                <span
                                                                                                    class="review-user">${rv.userName}</span>
                                                                                            </div>
                                                                                            <div class="review-meta">
                                                                                                <span
                                                                                                    class="review-stars">${rv.filledStars}${rv.emptyStars}</span>
                                                                                                <span
                                                                                                    class="review-date">${rv.dateDisplay}</span>
                                                                                            </div>
                                                                                            <p class="review-comment">
                                                                                                ${rv.comment}</p>
                                                                                        </div>
                                                                                    </c:forEach>
                                                                                </div>

                                                                                <%-- Phân trang reviews --%>
                                                                                    <c:if
                                                                                        test="${totalReviewPages > 1}">
                                                                                        <div class="review-pagination">
                                                                                            <c:if
                                                                                                test="${reviewPage > 1}">
                                                                                                <a class="rpg-btn"
                                                                                                    href="${pageContext.request.contextPath}/books/${book.id}?reviewPage=${reviewPage - 1}#tab-review">
                                                                                                    <svg width="14"
                                                                                                        height="14"
                                                                                                        viewBox="0 0 24 24"
                                                                                                        fill="none"
                                                                                                        stroke="currentColor"
                                                                                                        stroke-width="2"
                                                                                                        stroke-linecap="round">
                                                                                                        <polyline
                                                                                                            points="15 18 9 12 15 6" />
                                                                                                    </svg>
                                                                                                </a>
                                                                                            </c:if>
                                                                                            <c:forEach begin="1"
                                                                                                end="${totalReviewPages}"
                                                                                                var="pg">
                                                                                                <a class="rpg-btn ${pg == reviewPage ? 'rpg-active' : ''}"
                                                                                                    href="${pageContext.request.contextPath}/books/${book.id}?reviewPage=${pg}#tab-review">${pg}</a>
                                                                                            </c:forEach>
                                                                                            <c:if
                                                                                                test="${reviewPage < totalReviewPages}">
                                                                                                <a class="rpg-btn"
                                                                                                    href="${pageContext.request.contextPath}/books/${book.id}?reviewPage=${reviewPage + 1}#tab-review">
                                                                                                    <svg width="14"
                                                                                                        height="14"
                                                                                                        viewBox="0 0 24 24"
                                                                                                        fill="none"
                                                                                                        stroke="currentColor"
                                                                                                        stroke-width="2"
                                                                                                        stroke-linecap="round">
                                                                                                        <polyline
                                                                                                            points="9 18 15 12 9 6" />
                                                                                                    </svg>
                                                                                                </a>
                                                                                            </c:if>
                                                                                        </div>
                                                                                    </c:if>

                                                                        </c:when>
                                                                        <c:otherwise>
                                                                            <div class="no-reviews">Chưa có đánh giá nào
                                                                                cho cuốn sách này.</div>
                                                                        </c:otherwise>
                                                                    </c:choose>

                                                            </div><%-- end panel-review --%>

                                        </div>
                                    </div>


                                    <%--=====SECTION 3: RELATED BOOKS=====--%>
                                        <div style="background:#fff">
                                            <div class="related-section">
                                                <div class="related-title">
                                                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none"
                                                        stroke="#7b1f35" stroke-width="2" stroke-linecap="round">
                                                        <path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20" />
                                                        <path
                                                            d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z" />
                                                    </svg>
                                                    Sách cùng danh mục
                                                </div>
                                                <c:choose>
                                                    <c:when test="${not empty relatedBooks}">
                                                        <div class="book-grid">
                                                            <c:forEach var="b" items="${relatedBooks}">
                                                                <article class="book-card"
                                                                    onclick="location.href='${pageContext.request.contextPath}/books/${b.id}'">
                                                                    <div class="book-card-img">
                                                                        <c:choose>
                                                                            <c:when test="${not empty b.coverImage}">
                                                                                <img src="${pageContext.request.contextPath}/uploads/${b.coverImage}"
                                                                                    alt="${b.title}"
                                                                                    onerror="this.style.display='none';this.nextElementSibling.style.display='flex'">
                                                                                <div class="book-placeholder"
                                                                                    style="display:none">
                                                                                    <svg viewBox="0 0 24 24" fill="none"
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
                                                                                <div class="book-placeholder">
                                                                                    <svg viewBox="0 0 24 24" fill="none"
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
                                                                            <button class="btn-quick"
                                                                                onclick="event.stopPropagation();location.href='${pageContext.request.contextPath}/books/${b.id}'">
                                                                                <svg viewBox="0 0 24 24" fill="none"
                                                                                    stroke="currentColor"
                                                                                    stroke-width="2"
                                                                                    stroke-linecap="round">
                                                                                    <circle cx="11" cy="11" r="8" />
                                                                                    <line x1="21" y1="21" x2="16.65"
                                                                                        y2="16.65" />
                                                                                </svg>
                                                                                Xem nhanh
                                                                            </button>
                                                                        </div>
                                                                    </div>
                                                                    <div class="book-info">
                                                                        <div class="book-author">${b.authorName}</div>
                                                                        <div class="book-title-card">${b.title}</div>
                                                                        <div class="book-stars">
                                                                            <span class="stars">${b.ratingStars}</span>
                                                                            <c:if test="${b.reviewCount > 0}">
                                                                                <span
                                                                                    class="review-count">${b.ratingDisplay}
                                                                                    (${b.reviewCountDisplay})</span>
                                                                            </c:if>
                                                                            <c:if test="${b.reviewCount == 0}">
                                                                                <span class="review-count">(Chưa
                                                                                    có)</span>
                                                                            </c:if>
                                                                        </div>
                                                                        <div class="book-price">${b.priceDisplay}</div>
                                                                        <button class="btn-add-cart"
                                                                            data-book-id="${b.id}" data-qty="1"
                                                                            onclick="event.stopPropagation();window.addToCart(this)">
                                                                            Thêm vào giỏ
                                                                        </button>
                                                                    </div>
                                                                </article>
                                                            </c:forEach>
                                                        </div>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <div class="no-related">Chưa có sách cùng danh mục.</div>
                                                    </c:otherwise>
                                                </c:choose>
                                            </div>
                                        </div>

                                        <%-- FOOTER --%>
                                            <%@ include file="/footer_fragment.jsp" %>

                                                <script src="${pageContext.request.contextPath}/js/book-detail.js"></script>

                                                <%@ include file="/scripts_common.jsp" %>
        </body>

        </html>