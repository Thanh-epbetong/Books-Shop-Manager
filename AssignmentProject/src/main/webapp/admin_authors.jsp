<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html lang="vi">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Tác giả | Sách Lane Admin</title>
            <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap"
                rel="stylesheet">
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin-authors.css">
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin-sidebar-toggle.css">
        </head>

        <body>
            <c:set var="activeMenu" value="authors" scope="request" />
            <%@ include file="/admin_sidebar_fragment.jsp" %>

                <div class="main-content">
                    <div class="topbar">
                        <div class="topbar-title">
                            Quản lý tác giả
                        </div>
                        <div class="topbar-user">
                            <div class="user-avatar">A</div>
                            Administrator
                        </div>
                    </div>

                    <div class="page-body">
                        <form method="get" action="${pageContext.request.contextPath}/admin/authors" id="filterForm">
                            <div class="toolbar">
                                <div class="search-box">
                                    <svg class="icon-search" viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                        stroke-width="2" stroke-linecap="round">
                                        <circle cx="11" cy="11" r="8" />
                                        <line x1="21" y1="21" x2="16.65" y2="16.65" />
                                    </svg>
                                    <input type="text" name="keyword" placeholder="Tìm tên tác giả..."
                                        value="${keyword}" id="searchInput"
                                        onkeydown="if(event.key==='Enter'){event.preventDefault();document.getElementById('filterForm').submit();}">
                                    <button type="submit" class="btn-search" title="Tìm kiếm">
                                        <svg width="15" height="15" viewBox="0 0 24 24" fill="none"
                                            stroke="currentColor" stroke-width="2.5" stroke-linecap="round">
                                            <circle cx="11" cy="11" r="8" />
                                            <line x1="21" y1="21" x2="16.65" y2="16.65" />
                                        </svg>
                                    </button>
                                </div>
                                <button type="button" class="btn-add" onclick="openAddModal()">
                                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                        stroke-width="2.5" stroke-linecap="round">
                                        <line x1="12" y1="5" x2="12" y2="19" />
                                        <line x1="5" y1="12" x2="19" y2="12" />
                                    </svg>
                                    Thêm tác giả
                                </button>
                            </div>
                        </form>

                        <div class="auth-card">
                            <table class="auth-table">
                                <thead>
                                    <tr>
                                        <th>TÁC GIẢ</th>
                                        <th>TIỂU SỬ</th>
                                        <th>QUỐC TỊCH</th>
                                        <th>SỐ SÁCH</th>
                                        <th>THAO TÁC</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="auth" items="${authors}">
                                        <tr>
                                            <td>
                                                <div class="auth-name-cell">
                                                    <div class="auth-avatar">
                                                        ${auth.name.substring(0, 1).toUpperCase()}
                                                    </div>
                                                    <span class="auth-name">${auth.name}</span>
                                                </div>
                                            </td>
                                            <td class="bio-cell">${auth.bio}</td>
                                            <td style="font-size:.82rem;color:#374151">${auth.nationality}</td>
                                            <td>
                                                <span class="book-count">${auth.bookCount}<span> sách</span></span>
                                            </td>
                                            <td>
                                                <div class="action-cell">
                                                    <button class="action-btn btn-edit" title="Chỉnh sửa"
                                                        data-id="${auth.id}" data-name="${auth.name}"
                                                        data-bio="${auth.bio}" data-nationality="${auth.nationality}"
                                                        onclick="openEditModal(this)">
                                                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                                            stroke-width="2" stroke-linecap="round">
                                                            <path
                                                                d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7" />
                                                            <path
                                                                d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z" />
                                                        </svg>
                                                    </button>
                                                    <button
                                                        class="action-btn btn-toggle ${auth.active ? '' : 'inactive'}"
                                                        title="${auth.active ? 'Ẩn tác giả' : 'Hiện tác giả'}"
                                                        data-id="${auth.id}" data-active="${auth.active}"
                                                        onclick="openToggleModal(this)">
                                                        <c:choose>
                                                            <c:when test="${auth.active}">
                                                                <svg viewBox="0 0 24 24" fill="none"
                                                                    stroke="currentColor" stroke-width="2"
                                                                    stroke-linecap="round">
                                                                    <path
                                                                        d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z" />
                                                                    <circle cx="12" cy="12" r="3" />
                                                                </svg>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <svg viewBox="0 0 24 24" fill="none"
                                                                    stroke="currentColor" stroke-width="2"
                                                                    stroke-linecap="round">
                                                                    <path
                                                                        d="M17.94 17.94A10.07 10.07 0 0 1 12 20c-7 0-11-8-11-8a18.45 18.45 0 0 1 5.06-5.94" />
                                                                    <path
                                                                        d="M9.9 4.24A9.12 9.12 0 0 1 12 4c7 0 11 8 11 8a18.5 18.5 0 0 1-2.16 3.19" />
                                                                    <line x1="1" y1="1" x2="23" y2="23" />
                                                                </svg>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </button>
                                                </div>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                    <c:if test="${empty authors}">
                                        <tr>
                                            <td colspan="5" style="text-align:center;padding:48px;color:#6b7a99">
                                                Không tìm thấy tác giả nào.
                                            </td>
                                        </tr>
                                    </c:if>
                                </tbody>
                            </table>
                        </div>

                        <div class="page-footer">
                            Hiển thị trang ${currentPage}/${totalPages} &nbsp;·&nbsp; Tổng ${totalCount}
                            tác giả
                        </div>
                        <nav class="pagination">
                            <c:choose>
                                <c:when test="${currentPage <= 1}">
                                    <span class="page-btn disabled">&#8249;</span>
                                </c:when>
                                <c:otherwise>
                                    <a class="page-btn"
                                        href="${pageContext.request.contextPath}/admin/authors?page=${currentPage - 1}&keyword=${keyword}">&#8249;</a>
                                </c:otherwise>
                            </c:choose>

                            <c:forEach begin="1" end="${totalPages}" var="i">
                                <c:choose>
                                    <c:when test="${i == currentPage}">
                                        <span class="page-btn active">${i}</span>
                                    </c:when>
                                    <c:otherwise>
                                        <a class="page-btn"
                                            href="${pageContext.request.contextPath}/admin/authors?page=${i}&keyword=${keyword}">${i}</a>
                                    </c:otherwise>
                                </c:choose>
                            </c:forEach>

                            <c:choose>
                                <c:when test="${currentPage >= totalPages}">
                                    <span class="page-btn disabled">&#8250;</span>
                                </c:when>
                                <c:otherwise>
                                    <a class="page-btn"
                                        href="${pageContext.request.contextPath}/admin/authors?page=${currentPage + 1}&keyword=${keyword}">&#8250;</a>
                                </c:otherwise>
                            </c:choose>
                        </nav>
                    </div>
                </div>

                <div class="modal-overlay" id="addModal">
                    <div class="modal-box">
                        <div class="modal-header">
                            <span class="modal-title">Thêm tác giả mới</span>
                            <button class="modal-close" onclick="closeModal('addModal')">×</button>
                        </div>
                        <form method="post" action="${pageContext.request.contextPath}/admin/authors/add">
                            <div class="form-group">
                                <label>Tên tác giả <span style="color:#dc2626">*</span></label>
                                <input type="text" name="name" id="addName" placeholder="Nhập tên tác giả..." required>
                            </div>
                            <div class="form-group">
                                <label>Quốc tịch</label>
                                <select name="nationality" id="addNationality">
                                    <%@ include file="/nationality_options_fragment.jsp" %>
                                </select>
                            </div>
                            <div class="form-group">
                                <label>Tiểu sử</label>
                                <textarea name="bio" id="addBio" rows="3"
                                    placeholder="Giới thiệu ngắn về tác giả..."></textarea>
                            </div>
                            <div class="modal-footer">
                                <button type="button" class="btn-cancel" onclick="closeModal('addModal')">Hủy</button>
                                <button type="submit" class="btn-save">
                                    <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                        stroke-width="2.5" stroke-linecap="round">
                                        <path d="M19 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h11l5 5v11a2 2 0 0 1-2 2z" />
                                        <polyline points="17 21 17 13 7 13 7 21" />
                                        <polyline points="7 3 7 8 15 8" />
                                    </svg>
                                    Thêm tác giả
                                </button>
                            </div>
                        </form>
                    </div>
                </div>

                <div class="modal-overlay" id="editModal">
                    <div class="modal-box">
                        <div class="modal-header">
                            <span class="modal-title">Chỉnh sửa tác giả</span>
                            <button class="modal-close" onclick="closeModal('editModal')">×</button>
                        </div>
                        <form method="post" action="${pageContext.request.contextPath}/admin/authors/edit">
                            <input type="hidden" name="id" id="editId">
                            <div class="form-group">
                                <label>Tên tác giả <span style="color:#dc2626">*</span></label>
                                <input type="text" name="name" id="editName" required>
                            </div>
                            <div class="form-group">
                                <label>Quốc tịch</label>
                                <select name="nationality" id="editNationality">
                                    <%@ include file="/nationality_options_fragment.jsp" %>
                                </select>
                            </div>
                            <div class="form-group">
                                <label>Tiểu sử</label>
                                <textarea name="bio" id="editBio" rows="3"></textarea>
                            </div>
                            <div class="modal-footer">
                                <button type="button" class="btn-cancel" onclick="closeModal('editModal')">Hủy</button>
                                <button type="submit" class="btn-save">
                                    <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                        stroke-width="2.5" stroke-linecap="round">
                                        <path d="M19 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h11l5 5v11a2 2 0 0 1-2 2z" />
                                        <polyline points="17 21 17 13 7 13 7 21" />
                                        <polyline points="7 3 7 8 15 8" />
                                    </svg>
                                    Lưu thay đổi
                                </button>
                            </div>
                        </form>
                    </div>
                </div>

                <div class="modal-overlay" id="hideModal">
                    <div class="modal-box sm">
                        <form method="post" action="${pageContext.request.contextPath}/admin/authors/hide">
                            <input type="hidden" name="id" id="hideId">
                            <div class="confirm-body">
                                <div class="confirm-icon hide-icon">
                                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"
                                        stroke-linecap="round">
                                        <path
                                            d="M17.94 17.94A10.07 10.07 0 0 1 12 20c-7 0-11-8-11-8a18.45 18.45 0 0 1 5.06-5.94" />
                                        <path
                                            d="M9.9 4.24A9.12 9.12 0 0 1 12 4c7 0 11 8 11 8a18.5 18.5 0 0 1-2.16 3.19" />
                                        <line x1="1" y1="1" x2="23" y2="23" />
                                    </svg>
                                </div>
                                <strong>Xác nhận ẩn</strong>
                                <p>Tác giả sẽ bị ẩn khỏi hiển thị công khai.<br>Bạn có thể hiện lại
                                    bất cứ lúc nào.</p>
                            </div>
                            <div class="modal-footer" style="justify-content:center;margin-top:20px">
                                <button type="button" class="btn-cancel" onclick="closeModal('hideModal')">Hủy</button>
                                <button type="submit" class="btn-danger">Ẩn tác giả</button>
                            </div>
                        </form>
                    </div>
                </div>

                <div class="modal-overlay" id="showModal">
                    <div class="modal-box sm">
                        <form method="post" action="${pageContext.request.contextPath}/admin/authors/show">
                            <input type="hidden" name="id" id="showId">
                            <div class="confirm-body">
                                <div class="confirm-icon show-icon">
                                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"
                                        stroke-linecap="round">
                                        <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z" />
                                        <circle cx="12" cy="12" r="3" />
                                    </svg>
                                </div>
                                <strong>Xác nhận hiện</strong>
                                <p>Tác giả sẽ được hiển thị lại trên hệ thống.</p>
                            </div>
                            <div class="modal-footer" style="justify-content:center;margin-top:20px">
                                <button type="button" class="btn-cancel" onclick="closeModal('showModal')">Hủy</button>
                                <button type="submit" class="btn-save">Hiện tác giả</button>
                            </div>
                        </form>
                    </div>
                </div>

                <script src="${pageContext.request.contextPath}/js/admin-authors.js"></script>
                <script src="${pageContext.request.contextPath}/js/admin-sidebar.js"></script>
        </body>

        </html>