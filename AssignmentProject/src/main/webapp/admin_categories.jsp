<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html lang="vi">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Danh mục | Sách Lane Admin</title>
            <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap"
                rel="stylesheet">
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin-categories.css">
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin-sidebar-toggle.css">
        </head>

        <body>
            <c:set var="activeMenu" value="categories" scope="request" />
            <%@ include file="/admin_sidebar_fragment.jsp" %>

                <div class="main-content">
                    <div class="topbar">
                        <div class="topbar-title">
                            Danh mục
                        </div>
                        <div class="topbar-user">
                            <div class="user-avatar">A</div>
                            Administrator
                        </div>
                    </div>

                    <div class="page-body">

                        <div class="toolbar">
                            <button class="btn-add" onclick="openAddModal()">
                                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                    stroke-width="2.5" stroke-linecap="round">
                                    <line x1="12" y1="5" x2="12" y2="19" />
                                    <line x1="5" y1="12" x2="19" y2="12" />
                                </svg>
                                Thêm danh mục
                            </button>
                        </div>

                        <div class="cat-grid">
                            <c:forEach var="cat" items="${categories}">
                                <div class="cat-card">
                                    <div class="cat-card-header">
                                        <div class="cat-name-wrap">
                                            <div class="cat-icon">
                                                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                                    stroke-width="2" stroke-linecap="round">
                                                    <polygon points="12 2 2 7 12 12 22 7 12 2" />
                                                    <polyline points="2 17 12 22 22 17" />
                                                    <polyline points="2 12 12 17 22 12" />
                                                </svg>
                                            </div>
                                            <span class="cat-name">${cat.name}</span>
                                        </div>
                                        <div class="cat-actions">
                                            <%-- Dùng data-* để tránh lỗi khi name/description chứa ký tự đặc biệt --%>
                                                <button class="action-btn btn-edit" title="Chỉnh sửa"
                                                    data-id="${cat.id}" data-name="${cat.name}"
                                                    data-desc="${cat.description}" onclick="openEditModal(this)">
                                                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                                        stroke-width="2" stroke-linecap="round">
                                                        <path
                                                            d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7" />
                                                        <path
                                                            d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z" />
                                                    </svg>
                                                </button>
                                                <button class="action-btn btn-delete"
                                                    title="${cat.active ? 'Ẩn danh mục' : 'Hiện danh mục'}"
                                                    data-id="${cat.id}" data-active="${cat.active}"
                                                    onclick="openToggleModal(this)">
                                                    <%-- Eye khi active, Eye-off khi inactive --%>
                                                        <c:choose>
                                                            <c:when test="${cat.active}">
                                                                <%-- Eye icon --%>
                                                                    <svg viewBox="0 0 24 24" fill="none"
                                                                        stroke="currentColor" stroke-width="2"
                                                                        stroke-linecap="round">
                                                                        <path
                                                                            d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z" />
                                                                        <circle cx="12" cy="12" r="3" />
                                                                    </svg>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <%-- Eye-off icon (có dấu gạch chéo) --%>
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
                                    </div>
                                    <div class="cat-desc">${cat.description}</div>
                                    <div class="cat-card-footer">
                                        <span class="book-count-badge">${cat.bookCount} sách</span>
                                        <span class="${cat.statusClass}">${cat.statusDisplay}</span>
                                    </div>
                                </div>
                            </c:forEach>
                        </div>

                        <div class="page-footer">Tổng: ${totalCount} danh mục · ${activeCount} đang hoạt động</div>

                    </div>
                </div>

                <div class="modal-overlay" id="addModal">
                    <div class="modal-box">
                        <div class="modal-header">
                            <span class="modal-title">Thêm danh mục mới</span>
                            <button class="modal-close" onclick="closeModal('addModal')">×</button>
                        </div>
                        <form method="post" action="${pageContext.request.contextPath}/admin/categories/add">
                            <div class="form-group">
                                <label>Tên danh mục *</label>
                                <input type="text" name="name" required>
                            </div>
                            <div class="form-group">
                                <label>Mô tả</label>
                                <textarea name="description" rows="4"></textarea>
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
                                    Lưu
                                </button>
                            </div>
                        </form>
                    </div>
                </div>

                <div class="modal-overlay" id="editModal">
                    <div class="modal-box">
                        <div class="modal-header">
                            <span class="modal-title">Chỉnh sửa danh mục</span>
                            <button class="modal-close" onclick="closeModal('editModal')">×</button>
                        </div>
                        <form method="post" action="${pageContext.request.contextPath}/admin/categories/edit">
                            <input type="hidden" name="id" id="editId">
                            <div class="form-group">
                                <label>Tên danh mục *</label>
                                <input type="text" name="name" id="editName" required>
                            </div>
                            <div class="form-group">
                                <label>Mô tả</label>
                                <textarea name="description" id="editDescription" rows="4"></textarea>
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
                                    Lưu
                                </button>
                            </div>
                        </form>
                    </div>
                </div>

                <div class="modal-overlay" id="hideModal">
                    <div class="modal-box sm">
                        <form method="post" action="${pageContext.request.contextPath}/admin/categories/hide">
                            <input type="hidden" name="id" id="hideId">
                            <div class="delete-confirm-body">
                                <div class="delete-icon">
                                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"
                                        stroke-linecap="round">
                                        <path
                                            d="M17.94 17.94A10.07 10.07 0 0 1 12 20c-7 0-11-8-11-8a18.45 18.45 0 0 1 5.06-5.94" />
                                        <path
                                            d="M9.9 4.24A9.12 9.12 0 0 1 12 4c7 0 11 8 11 8a18.5 18.5 0 0 1-2.16 3.19" />
                                        <line x1="1" y1="1" x2="23" y2="23" />
                                    </svg>
                                </div>
                                <strong style="font-size:1rem;color:#1a2035">Xác nhận ẩn</strong>
                                <p>Danh mục sẽ chuyển sang trạng thái không hoạt động.</p>
                            </div>
                            <div class="modal-footer" style="justify-content:center;margin-top:20px">
                                <button type="button" class="btn-cancel" onclick="closeModal('hideModal')">Hủy</button>
                                <button type="submit" class="btn-danger">Ẩn</button>
                            </div>
                        </form>
                    </div>
                </div>

                <div class="modal-overlay" id="showModal">
                    <div class="modal-box sm">
                        <form method="post" action="${pageContext.request.contextPath}/admin/categories/show">
                            <input type="hidden" name="id" id="showId">
                            <div class="delete-confirm-body">
                                <div class="delete-icon" style="background:#dcfce7;color:#16a34a">
                                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"
                                        stroke-linecap="round">
                                        <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z" />
                                        <circle cx="12" cy="12" r="3" />
                                    </svg>
                                </div>
                                <strong style="font-size:1rem;color:#1a2035">Xác nhận hiện</strong>
                                <p>Danh mục sẽ được kích hoạt trở lại.</p>
                            </div>
                            <div class="modal-footer" style="justify-content:center;margin-top:20px">
                                <button type="button" class="btn-cancel" onclick="closeModal('showModal')">Hủy</button>
                                <button type="submit" class="btn-save" style="background:#16a34a">
                                    <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                        stroke-width="2.5" stroke-linecap="round">
                                        <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z" />
                                        <circle cx="12" cy="12" r="3" />
                                    </svg>
                                    Hiện
                                </button>
                            </div>
                        </form>
                    </div>
                </div>

                <script src="${pageContext.request.contextPath}/js/admin-categories.js"></script>
                <script src="${pageContext.request.contextPath}/js/admin-sidebar.js"></script>
        </body>

        </html>