<%@page pageEncoding="UTF-8" %>
<%-- footer_fragment.jsp Footer chung cho trang người dùng có full footer (home, books, book_detail). Include bằng: <%@
    include file="/footer_fragment.jsp" %>
    --%>
    <footer class="site-footer">
        <div class="footer-main">
            <%-- Cột 1: Brand --%>
                <div class="footer-brand">
                    <a class="logo" href="${pageContext.request.contextPath}/">
                        <div class="logo-icon">
                            <svg viewBox="0 0 24 24" fill="none" stroke="#fff" stroke-width="2" stroke-linecap="round">
                                <path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20" />
                                <path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z" />
                            </svg>
                        </div>
                        Sách Lane
                    </a>
                    <p class="footer-brand-desc">Thư viện sách số một Việt Nam với hơn 50.000 đầu sách chất lượng cao,
                        giao hàng toàn quốc.</p>
                    <div class="footer-socials">
                        <a class="social-btn" href="#" aria-label="Facebook">
                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"
                                stroke-linecap="round">
                                <path d="M18 2h-3a5 5 0 0 0-5 5v3H7v4h3v8h4v-8h3l1-4h-4V7a1 1 0 0 1 1-1h3z" />
                            </svg>
                        </a>
                        <a class="social-btn" href="#" aria-label="Instagram">
                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"
                                stroke-linecap="round">
                                <rect x="2" y="2" width="20" height="20" rx="5" ry="5" />
                                <path d="M16 11.37A4 4 0 1 1 12.63 8 4 4 0 0 1 16 11.37z" />
                                <line x1="17.5" y1="6.5" x2="17.51" y2="6.5" />
                            </svg>
                        </a>
                        <a class="social-btn" href="#" aria-label="YouTube">
                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"
                                stroke-linecap="round">
                                <path
                                    d="M22.54 6.42a2.78 2.78 0 0 0-1.95-1.97C18.88 4 12 4 12 4s-6.88 0-8.59.45A2.78 2.78 0 0 0 1.46 6.42 29 29 0 0 0 1 12a29 29 0 0 0 .46 5.58A2.78 2.78 0 0 0 3.41 19.6C5.12 20 12 20 12 20s6.88 0 8.59-.4a2.78 2.78 0 0 0 1.95-1.97A29 29 0 0 0 23 12a29 29 0 0 0-.46-5.58z" />
                                <polygon points="9.75 15.02 15.5 12 9.75 8.98 9.75 15.02" />
                            </svg>
                        </a>
                    </div>
                </div>

                <%-- Cột 2: Danh mục --%>
                    <div>
                        <div class="footer-col-title">Danh mục</div>
                        <nav class="footer-links">
                            <a href="${pageContext.request.contextPath}/?cat=1">Văn học</a>
                            <a href="${pageContext.request.contextPath}/?cat=2">Khoa học</a>
                            <a href="${pageContext.request.contextPath}/?cat=3">Lịch sử</a>
                            <a href="${pageContext.request.contextPath}/?cat=4">Thiếu nhi</a>
                            <a href="${pageContext.request.contextPath}/?cat=5">Kinh tế</a>
                        </nav>
                    </div>

                    <%-- Cột 3: Hỗ trợ --%>
                        <div>
                            <div class="footer-col-title">Hỗ trợ</div>
                            <nav class="footer-links">
                                <a href="#">Hướng dẫn mua hàng</a>
                                <a href="#">Chính sách đổi trả</a>
                                <a href="#">Phương thức thanh toán</a>
                                <a href="#">Vận chuyển</a>
                                <a href="#">Câu hỏi thường gặp</a>
                            </nav>
                        </div>

                        <%-- Cột 4: Liên hệ --%>
                            <div>
                                <div class="footer-col-title">Liên hệ</div>
                                <div class="footer-contact-item">
                                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"
                                        stroke-linecap="round">
                                        <path
                                            d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07A19.5 19.5 0 0 1 4.69 12 19.79 19.79 0 0 1 1.61 3.37 2 2 0 0 1 3.6 1h3a2 2 0 0 1 2 1.72c.127.96.361 1.903.7 2.81a2 2 0 0 1-.45 2.11L7.91 8.54a16 16 0 0 0 6 6l.95-.95a2 2 0 0 1 2.11-.45c.907.339 1.85.573 2.81.7A2 2 0 0 1 21.73 16l.19.92z" />
                                    </svg>
                                    1800-6868 (miễn phí)
                                </div>
                                <div class="footer-contact-item">
                                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"
                                        stroke-linecap="round">
                                        <path
                                            d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z" />
                                        <polyline points="22,6 12,13 2,6" />
                                    </svg>
                                    hotro@sachlane.vn
                                </div>
                                <div class="footer-contact-item">
                                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"
                                        stroke-linecap="round">
                                        <path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z" />
                                        <circle cx="12" cy="10" r="3" />
                                    </svg>
                                    123 Đinh Tiên Hoàng, Q.1, TP.HCM
                                </div>
                            </div>
        </div>
        <div class="footer-bottom">
            <span>© 2026 Sách Lane. Tất cả quyền được bảo lưu.</span>
            <div class="footer-bottom-links">
                <a href="#">Điều khoản sử dụng</a>
                <a href="#">Chính sách bảo mật</a>
            </div>
        </div>
    </footer>