<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html lang="vi">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Sách Lane – Mỗi cuốn sách, một chân trời mới</title>
            <meta name="description"
                content="Khám phá kho sách phong phú với hơn 50.000 đầu sách từ văn học, khoa học, lịch sử đến thiếu nhi. Giao hàng toàn quốc.">
            <link
                href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&family=Playfair+Display:ital,wght@0,700;1,600&display=swap"
                rel="stylesheet">
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/home.css">
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/cart.css">
        </head>

        <body>
            <%@ include file="/header_fragment.jsp" %>

                <%--=====CATEGORY NAV=====--%>
                    <nav class="cat-nav" aria-label="Danh mục sách">
                        <div class="cat-nav-inner">
                            <a class="cat-link ${empty catFilter ? 'active' : ''}"
                                href="${pageContext.request.contextPath}/">Tất cả</a>
                            <c:forEach var="cat" items="${categories}">
                                <a class="cat-link ${''.concat(cat.id) == catFilter ? 'active' : ''}"
                                    href="${pageContext.request.contextPath}/books?cat=${cat.id}">${cat.name}</a>
                            </c:forEach>
                        </div>
                    </nav>

                    <%--=====HERO=====--%>
                        <section class="hero" aria-label="Giới thiệu">
                            <div class="hero-content">
                                <span class="hero-tag">Thế giới sách</span>
                                <h1 class="hero-title">
                                    Mỗi cuốn sách,<br>
                                    <em>một chân trời mới</em>
                                </h1>
                                <p class="hero-desc">
                                    Khám phá kho sách phong phú với hơn 50.000 đầu sách từ văn học, khoa học,
                                    lịch sử đến thiếu nhi — giao hàng toàn quốc.
                                </p>
                                <div class="hero-btns">
                                    <a href="${pageContext.request.contextPath}/books">
                                        <button class="btn-hero-primary">
                                            Khám phá ngay
                                            <svg width="16" height="16" viewBox="0 0 24 24" fill="none"
                                                stroke="currentColor" stroke-width="2.5" stroke-linecap="round">
                                                <line x1="5" y1="12" x2="19" y2="12" />
                                                <polyline points="12 5 19 12 12 19" />
                                            </svg>
                                        </button>
                                    </a>
                                    <a href="${pageContext.request.contextPath}/books?cat=1">
                                        <button class="btn-hero-secondary">Văn học nổi bật</button>
                                    </a>
                                </div>
                                <div class="hero-stats">
                                    <div class="stat-item">
                                        <div class="stat-num">50K<sup>+</sup></div>
                                        <div class="stat-label">Đầu sách</div>
                                    </div>
                                    <div class="stat-item">
                                        <div class="stat-num">1M<sup>+</sup></div>
                                        <div class="stat-label">Độc giả</div>
                                    </div>
                                    <div class="stat-item">
                                        <div class="stat-num">4.9<span style="font-size:.9rem">★</span></div>
                                        <div class="stat-label">Đánh giá</div>
                                    </div>
                                </div>
                            </div>

                            <%-- Floating book covers on the right --%>
                                <div class="hero-books" aria-hidden="true">
                                    <c:forEach var="b" items="${featuredBooks}" varStatus="vs">
                                        <c:if test="${vs.index < 3}">
                                            <div
                                                class="hero-book ${vs.index == 1 ? 'tall' : vs.index == 2 ? 'short' : ''}">
                                                <c:choose>
                                                    <c:when test="${not empty b.coverImage}">
                                                        <img src="${pageContext.request.contextPath}/uploads/${b.coverImage}"
                                                            alt="${b.title}"
                                                            onerror="this.parentElement.innerHTML='<div class=\'hero-book-placeholder\'><svg width=\'24\' height=\'24\' viewBox=\'0 0 24 24\' fill=\'none\' stroke=\'#c4b8ac\' stroke-width=\'2\'><path d=\'M4 19.5A2.5 2.5 0 0 1 6.5 17H20\'/><path d=\'M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z\'/></svg></div>'">
                                                    </c:when>
                                                    <c:otherwise>
                                                        <div class="hero-book-placeholder">
                                                            <svg width="28" height="28" viewBox="0 0 24 24" fill="none"
                                                                stroke="#c4b8ac" stroke-width="1.5">
                                                                <path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20" />
                                                                <path
                                                                    d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z" />
                                                            </svg>
                                                        </div>
                                                    </c:otherwise>
                                                </c:choose>
                                            </div>
                                        </c:if>
                                    </c:forEach>
                                </div>
                        </section>

                        <%--=====FEATURES (4 ô)=====--%>
                            <div class="features">
                                <div class="features-grid">
                                    <div class="feature-card">
                                        <div class="feature-icon">
                                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                                stroke-width="1.8" stroke-linecap="round">
                                                <rect x="1" y="3" width="15" height="13" rx="2" />
                                                <path d="M16 8h4l3 5v3h-7V8z" />
                                                <circle cx="5.5" cy="18.5" r="2.5" />
                                                <circle cx="18.5" cy="18.5" r="2.5" />
                                            </svg>
                                        </div>
                                        <div class="feature-title">Miễn phí giao hàng</div>
                                        <div class="feature-sub">Mọi đơn hàng</div>
                                    </div>
                                    <div class="feature-card">
                                        <div class="feature-icon">
                                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                                stroke-width="1.8" stroke-linecap="round">
                                                <polyline points="1 4 1 10 7 10" />
                                                <path d="M3.51 15a9 9 0 1 0 .49-4.98" />
                                            </svg>
                                        </div>
                                        <div class="feature-title">Đổi trả 30 ngày</div>
                                        <div class="feature-sub">Không cần lý do</div>
                                    </div>
                                    <div class="feature-card">
                                        <div class="feature-icon">
                                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                                stroke-width="1.8" stroke-linecap="round">
                                                <path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z" />
                                            </svg>
                                        </div>
                                        <div class="feature-title">Hàng chính hãng</div>
                                        <div class="feature-sub">100% đảm bảo</div>
                                    </div>
                                    <div class="feature-card">
                                        <div class="feature-icon">
                                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                                stroke-width="1.8" stroke-linecap="round">
                                                <path
                                                    d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07A19.5 19.5 0 0 1 4.69 12 19.79 19.79 0 0 1 1.61 3.37 2 2 0 0 1 3.6 1h3a2 2 0 0 1 2 1.72c.127.96.361 1.903.7 2.81a2 2 0 0 1-.45 2.11L7.91 8.54a16 16 0 0 0 6 6l.95-.95a2 2 0 0 1 2.11-.45c.907.339 1.85.573 2.81.7A2 2 0 0 1 21.73 16l.19.92z" />
                                            </svg>
                                        </div>
                                        <div class="feature-title">Hỗ trợ 24/7</div>
                                        <div class="feature-sub">1800-6868 miễn phí</div>
                                    </div>
                                </div>
                            </div>

                            <%--=====FEATURED BOOKS=====--%>
                                <section class="section">
                                    <div class="section-header">
                                        <h2 class="section-title"><span class="icon"><svg viewBox="0 0 24 24"
                                                    fill="none" stroke="currentColor" stroke-width="2"
                                                    stroke-linecap="round" stroke-linejoin="round">
                                                    <path
                                                        d="m12 3-1.912 5.813a2 2 0 0 1-1.275 1.275L3 12l5.813 1.912a2 2 0 0 1 1.275 1.275L12 21l1.912-5.813a2 2 0 0 1 1.275-1.275L21 12l-5.813-1.912a2 2 0 0 1-1.275-1.275Z" />
                                                    <path d="m5 3 1 2.5L8.5 6 6 7 5 9.5 4 7 1.5 6 4 5.5Z" />
                                                    <path d="M19 17l1 2.5 2.5.5-2.5 1-1 2.5-1-2.5-2.5-1 2.5-1Z" />
                                                </svg></span> Sách đề xuất</h2>
                                        <a class="section-link" href="${pageContext.request.contextPath}/books">
                                            Xem thêm
                                            <svg width="14" height="14" viewBox="0 0 24 24" fill="none"
                                                stroke="currentColor" stroke-width="2.5" stroke-linecap="round">
                                                <line x1="5" y1="12" x2="19" y2="12" />
                                                <polyline points="12 5 19 12 12 19" />
                                            </svg>
                                        </a>
                                    </div>
                                    <div class="book-carousel" id="carousel-featured">
                                        <button class="carousel-btn carousel-prev" onclick="carouselPrev(this)"
                                            aria-label="Trước">
                                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                                stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round">
                                                <polyline points="15 18 9 12 15 6" />
                                            </svg>
                                        </button>
                                        <div class="book-carousel-viewport">
                                            <div class="book-carousel-track">
                                                <c:forEach var="b" items="${featuredBooks}">
                                                    <article class="book-card"
                                                        onclick="location.href='${pageContext.request.contextPath}/books/${b.id}'">
                                                        <div class="book-card-img">
                                                            <c:choose>
                                                                <c:when test="${not empty b.coverImage}">
                                                                    <img src="${pageContext.request.contextPath}/uploads/${b.coverImage}"
                                                                        alt="${b.title}"
                                                                        onerror="this.style.display='none';this.nextElementSibling.style.display='flex'">
                                                                    <div class="book-placeholder" style="display:none">
                                                                        <svg viewBox="0 0 24 24" fill="none"
                                                                            stroke="currentColor" stroke-width="1.5">
                                                                            <path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20" />
                                                                            <path
                                                                                d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z" />
                                                                        </svg>
                                                                        <span>${b.title}</span>
                                                                    </div>
                                                                </c:when>
                                                                <c:otherwise>
                                                                    <div class="book-placeholder">
                                                                        <svg viewBox="0 0 24 24" fill="none"
                                                                            stroke="currentColor" stroke-width="1.5">
                                                                            <path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20" />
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
                                                                        stroke="currentColor" stroke-width="2"
                                                                        stroke-linecap="round">
                                                                        <circle cx="11" cy="11" r="8" />
                                                                        <line x1="21" y1="21" x2="16.65" y2="16.65" />
                                                                    </svg>
                                                                    Xem nhanh
                                                                </button>
                                                            </div>
                                                        </div>
                                                        <div class="book-info">
                                                            <div class="book-author">${b.authorName}</div>
                                                            <div class="book-title">${b.title}</div>
                                                            <div class="book-stars">
                                                                <span class="stars">${b.ratingStars}</span>
                                                                <c:if test="${b.reviewCount > 0}">
                                                                    <span class="review-count">${b.ratingDisplay}
                                                                        (${b.reviewCountDisplay})</span>
                                                                </c:if>
                                                                <c:if test="${b.reviewCount == 0}">
                                                                    <span class="review-count">(Chưa có)</span>
                                                                </c:if>
                                                            </div>
                                                            <div class="book-price">${b.priceDisplay}</div>
                                                            <button class="btn-add-cart" data-book-id="${b.id}"
                                                                data-title="${b.title}" data-price="${b.price}"
                                                                data-cover="${b.coverImage}"
                                                                data-author="${b.authorName}"
                                                                onclick="event.stopPropagation();addToCart(this)">Thêm
                                                                vào giỏ</button>
                                                        </div>
                                                    </article>
                                                </c:forEach>
                                            </div>
                                        </div>
                                        <button class="carousel-btn carousel-next" onclick="carouselNext(this)"
                                            aria-label="Tiếp theo">
                                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                                stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round">
                                                <polyline points="9 18 15 12 9 6" />
                                            </svg>
                                        </button>
                                    </div>
                                </section>

                                <%--=====PROMO BANNER (Khoa học & Lịch sử)=====--%>
                                    <div class="promo-banner">
                                        <div class="promo-left">
                                            <span class="promo-tag">Khám phá ngay</span>
                                            <h2 class="promo-title">Sách khoa học &amp; lịch sử</h2>
                                            <p class="promo-desc">Mở rộng tri thức với hơn 200 đầu sách khoa học và lịch
                                                sử chất lượng cao.</p>
                                            <a href="${pageContext.request.contextPath}/books?cat=2">
                                                <button class="btn-promo">Xem ngay</button>
                                            </a>
                                        </div>
                                        <div class="promo-books" aria-hidden="true">
                                            <c:forEach var="b" items="${khoaHocBooks}" varStatus="vs">
                                                <div class="promo-book">
                                                    <c:choose>
                                                        <c:when test="${not empty b.coverImage}">
                                                            <img src="${pageContext.request.contextPath}/uploads/${b.coverImage}"
                                                                alt="${b.title}">
                                                        </c:when>
                                                        <c:otherwise>
                                                            <div class="promo-book-ph">
                                                                <svg width="24" height="24" viewBox="0 0 24 24"
                                                                    fill="none" stroke="currentColor"
                                                                    stroke-width="1.5">
                                                                    <path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20" />
                                                                    <path
                                                                        d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z" />
                                                                </svg>
                                                            </div>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </div>
                                            </c:forEach>
                                        </div>
                                    </div>

                                    <%--=====SECTION 2 (Sách tâm lý & kỹ năng — page 2 of all books)=====--%>
                                        <section class="section section-alt">
                                            <div class="section-header">
                                                <h2 class="section-title"><span class="icon"><svg viewBox="0 0 24 24"
                                                            fill="none" stroke="currentColor" stroke-width="2"
                                                            stroke-linecap="round" stroke-linejoin="round">
                                                            <circle cx="12" cy="8" r="7" />
                                                            <polyline
                                                                points="8.21 13.89 7 23 12 20 17 23 15.79 13.88" />
                                                        </svg></span> Văn học kinh điển</h2>
                                                <a class="section-link" href="${pageContext.request.contextPath}/books">
                                                    Xem thêm
                                                    <svg width="14" height="14" viewBox="0 0 24 24" fill="none"
                                                        stroke="currentColor" stroke-width="2.5" stroke-linecap="round">
                                                        <line x1="5" y1="12" x2="19" y2="12" />
                                                        <polyline points="12 5 19 12 12 19" />
                                                    </svg>
                                                </a>
                                            </div>
                                            <div class="book-carousel" id="carousel-section2">
                                                <button class="carousel-btn carousel-prev" onclick="carouselPrev(this)"
                                                    aria-label="Trước">
                                                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                                        stroke-width="2.5" stroke-linecap="round"
                                                        stroke-linejoin="round">
                                                        <polyline points="15 18 9 12 15 6" />
                                                    </svg>
                                                </button>
                                                <div class="book-carousel-viewport">
                                                    <div class="book-carousel-track">
                                                        <c:forEach var="b" items="${section2Books}">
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
                                                                                stroke="currentColor" stroke-width="2"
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
                                                                    <div class="book-title">${b.title}</div>
                                                                    <div class="book-stars">
                                                                        <span class="stars">${b.ratingStars}</span>
                                                                        <c:if test="${b.reviewCount > 0}">
                                                                            <span
                                                                                class="review-count">${b.ratingDisplay}
                                                                                (${b.reviewCountDisplay})</span>
                                                                        </c:if>
                                                                        <c:if test="${b.reviewCount == 0}">
                                                                            <span class="review-count">(Chưa có)</span>
                                                                        </c:if>
                                                                    </div>
                                                                    <div class="book-price">${b.priceDisplay}</div>
                                                                    <button class="btn-add-cart" data-book-id="${b.id}"
                                                                        data-title="${b.title}" data-price="${b.price}"
                                                                        data-cover="${b.coverImage}"
                                                                        data-author="${b.authorName}"
                                                                        onclick="event.stopPropagation();addToCart(this)">Thêm
                                                                        vào giỏ</button>
                                                                </div>
                                                            </article>
                                                        </c:forEach>
                                                    </div>
                                                </div>
                                                <button class="carousel-btn carousel-next" onclick="carouselNext(this)"
                                                    aria-label="Tiếp theo">
                                                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                                        stroke-width="2.5" stroke-linecap="round"
                                                        stroke-linejoin="round">
                                                        <polyline points="9 18 15 12 9 6" />
                                                    </svg>
                                                </button>
                                            </div>
                                        </section>

                                        <%--=====FOOTER=====--%>
                                            <%@ include file="/footer_fragment.jsp" %>

                                                <script src="${pageContext.request.contextPath}/js/home.js"></script>


                                                <%@ include file="/scripts_common.jsp" %>

        </body>

        </html>