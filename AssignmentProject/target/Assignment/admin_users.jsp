<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html lang="vi">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Quản lý người dùng | Sách Lane Admin</title>
            <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap"
                rel="stylesheet">
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin-users.css">
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin-sidebar-toggle.css">
        </head>

        <body>

            <!-- ===== SIDEBAR ===== -->
            <c:set var="activeMenu" value="users" scope="request" />
            <%@ include file="/admin_sidebar_fragment.jsp" %>

                <!-- ===== MAIN ===== -->
                <div class="main-content">
                    <div class="topbar">
                        <div class="topbar-title">
                            Người dùng
                        </div>
                        <div class="topbar-user">
                            <div class="user-avatar">A</div>
                            Administrator
                        </div>
                    </div>

                    <div class="page-body">

                        <!-- Toolbar: search + filter + add -->
                        <form method="get" action="${pageContext.request.contextPath}/admin/users" id="filterForm">
                            <div class="toolbar">
                                <div class="search-box">
                                    <svg class="icon-search" viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                        stroke-width="2" stroke-linecap="round">
                                        <circle cx="11" cy="11" r="8" />
                                        <line x1="21" y1="21" x2="16.65" y2="16.65" />
                                    </svg>
                                    <input type="text" name="keyword" id="searchInput" placeholder="Tìm tên, email..."
                                        value="${keyword}"
                                        onkeydown="if(event.key==='Enter'){event.preventDefault();document.getElementById('filterForm').submit();}">
                                    <button type="submit" class="btn-search" title="Tìm kiếm">
                                        <svg viewBox="0 0 24 24" fill="none" stroke-width="2.5" stroke-linecap="round">
                                            <circle cx="11" cy="11" r="8" />
                                            <line x1="21" y1="21" x2="16.65" y2="16.65" />
                                        </svg>
                                    </button>
                                </div>
                                <!-- hidden status giữ filter khi search -->
                                <input type="hidden" name="status" value="${statusFilter}">
                            </div>
                        </form>

                        <!-- Filter tabs + Add button (ngoài form để không submit khi click) -->
                        <div class="toolbar" style="margin-top:-10px;margin-bottom:20px">
                            <div class="filter-tabs">
                                <a class="filter-btn ${empty statusFilter ? 'active' : ''}"
                                    href="${pageContext.request.contextPath}/admin/users?keyword=${keyword}">Tất cả</a>
                                <a class="filter-btn ${'active' == statusFilter ? 'active' : ''}"
                                    href="${pageContext.request.contextPath}/admin/users?keyword=${keyword}&status=active">Hoạt
                                    động</a>
                                <a class="filter-btn ${'locked' == statusFilter ? 'active' : ''}"
                                    href="${pageContext.request.contextPath}/admin/users?keyword=${keyword}&status=locked">Bị
                                    khóa</a>
                            </div>
                            <button type="button" class="btn-add" onclick="openAddModal()">
                                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                    stroke-width="2.5" stroke-linecap="round">
                                    <line x1="12" y1="5" x2="12" y2="19" />
                                    <line x1="5" y1="12" x2="19" y2="12" />
                                </svg>
                                Thêm người dùng
                            </button>
                        </div>

                        <!-- Stats cards -->
                        <div class="stats-row">
                            <div class="stat-card">
                                <div class="stat-value">${totalUsers}</div>
                                <div class="stat-label">Tổng người dùng</div>
                            </div>
                            <div class="stat-card">
                                <div class="stat-value green">${activeCount}</div>
                                <div class="stat-label">Đang hoạt động</div>
                            </div>
                            <div class="stat-card">
                                <div class="stat-value red">${lockedCount}</div>
                                <div class="stat-label">Bị khóa</div>
                            </div>
                        </div>

                        <!-- Table -->
                        <div class="user-card">
                            <table class="user-table">
                                <thead>
                                    <tr>
                                        <th>NGƯỜI DÙNG</th>
                                        <th>SĐT</th>
                                        <th>NGÀY THAM GIA</th>
                                        <th>ĐƠN HÀNG</th>
                                        <th>TỔNG CHI</th>
                                        <th>TRẠNG THÁI</th>
                                        <th>THAO TÁC</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="u" items="${users}">
                                        <tr class="${u.active ? '' : 'row-locked'}">
                                            <td>
                                                <div class="user-cell">
                                                    <div class="u-avatar" style="background:${u.avatarColor}">
                                                        ${u.avatarLetter}</div>
                                                    <div>
                                                        <div class="u-name">${u.fullName}</div>
                                                        <div class="u-email">${u.email}</div>
                                                    </div>
                                                </div>
                                            </td>
                                            <td style="white-space:nowrap;color:#374151">${u.phoneNum}</td>
                                            <td style="white-space:nowrap;color:#6b7a99;font-size:.82rem">
                                                ${u.createdAtDisplay}</td>
                                            <td style="color:#6b7a99;font-size:.85rem">${u.orderCount} đơn</td>
                                            <td><span class="total-spent">${u.totalSpentDisplay}</span></td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${u.active}">
                                                        <span class="badge badge-active">
                                                            <svg width="8" height="8" viewBox="0 0 8 8">
                                                                <circle cx="4" cy="4" r="4" fill="#16a34a" />
                                                            </svg>
                                                            Hoạt động
                                                        </span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="badge badge-locked">
                                                            <svg width="8" height="8" viewBox="0 0 8 8">
                                                                <circle cx="4" cy="4" r="4" fill="#dc2626" />
                                                            </svg>
                                                            Bị khóa
                                                        </span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td>
                                                <div class="action-cell">
                                                    <c:choose>
                                                        <c:when test="${u.active}">
                                                            <button class="action-btn btn-lock" data-id="${u.id}"
                                                                data-name="${u.fullName}" data-active="true"
                                                                data-email="${u.email}" data-phone="${u.phoneNum}"
                                                                data-fullname="${u.fullName}" data-role="${u.role}"
                                                                onclick="openToggleModal(this)">
                                                                <svg viewBox="0 0 24 24" fill="none"
                                                                    stroke="currentColor" stroke-width="2"
                                                                    stroke-linecap="round">
                                                                    <rect x="3" y="11" width="18" height="11" rx="2"
                                                                        ry="2" />
                                                                    <path d="M7 11V7a5 5 0 0 1 10 0v4" />
                                                                </svg>
                                                                Khóa
                                                            </button>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <button class="action-btn btn-unlock" data-id="${u.id}"
                                                                data-name="${u.fullName}" data-active="false"
                                                                data-email="${u.email}" data-phone="${u.phoneNum}"
                                                                data-fullname="${u.fullName}" data-role="${u.role}"
                                                                onclick="openToggleModal(this)">
                                                                <svg viewBox="0 0 24 24" fill="none"
                                                                    stroke="currentColor" stroke-width="2"
                                                                    stroke-linecap="round">
                                                                    <rect x="3" y="11" width="18" height="11" rx="2"
                                                                        ry="2" />
                                                                    <path d="M7 11V7a5 5 0 0 1 9.9-1" />
                                                                </svg>
                                                                Mở khóa
                                                            </button>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </div>
                                                <button class="action-btn btn-edit" data-id="${u.id}"
                                                    data-email="${u.email}" data-phone="${u.phoneNum}"
                                                    data-fullname="${u.fullName}" data-role="${u.role}"
                                                    onclick="openEditUserModal(this)">
                                                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                                        stroke-width="2" stroke-linecap="round">
                                                        <path
                                                            d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7" />
                                                        <path
                                                            d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z" />
                                                    </svg>
                                                    Sửa
                                                </button>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                    <c:if test="${empty users}">
                                        <tr>
                                            <td colspan="7" style="text-align:center;padding:40px;color:#6b7a99">Không
                                                tìm
                                                thấy người dùng nào.</td>
                                        </tr>
                                    </c:if>
                                </tbody>
                            </table>
                        </div>

                        <!-- Pagination -->
                        <c:if test="${totalPages > 1}">
                            <nav class="pagination">
                                <c:choose>
                                    <c:when test="${currentPage <= 1}">
                                        <span class="page-btn disabled">&#8249;</span>
                                    </c:when>
                                    <c:otherwise>
                                        <a class="page-btn"
                                            href="${pageContext.request.contextPath}/admin/users?page=${currentPage-1}&keyword=${keyword}&status=${statusFilter}">&#8249;</a>
                                    </c:otherwise>
                                </c:choose>

                                <c:forEach begin="1" end="${totalPages}" var="i">
                                    <a class="page-btn ${i == currentPage ? 'active' : ''}"
                                        href="${pageContext.request.contextPath}/admin/users?page=${i}&keyword=${keyword}&status=${statusFilter}">${i}</a>
                                </c:forEach>

                                <c:choose>
                                    <c:when test="${currentPage >= totalPages}">
                                        <span class="page-btn disabled">&#8250;</span>
                                    </c:when>
                                    <c:otherwise>
                                        <a class="page-btn"
                                            href="${pageContext.request.contextPath}/admin/users?page=${currentPage+1}&keyword=${keyword}&status=${statusFilter}">&#8250;</a>
                                    </c:otherwise>
                                </c:choose>
                            </nav>
                        </c:if>

                    </div><!-- /page-body -->
                </div><!-- /main-content -->

                <!-- ===== MODAL: Thêm người dùng ===== -->
                <div class="modal-overlay" id="addModal">
                    <div class="modal-box">
                        <div class="modal-header">
                            <span class="modal-title">Thêm người dùng mới</span>
                            <button class="modal-close" onclick="closeModal('addModal')">&#215;</button>
                        </div>
                        <form method="post" id="addUserForm" action="${pageContext.request.contextPath}/admin/users/add"
                            onsubmit="return validateAddForm()">
                            <input type="hidden" name="keyword" value="${keyword}">
                            <input type="hidden" name="status" value="${statusFilter}">
                            <input type="hidden" name="page" value="${currentPage}">

                            <div class="form-group">
                                <label>Tên đăng nhập <span style="color:#dc2626">*</span></label>
                                <input type="text" name="username" required placeholder="Nhập username">
                            </div>
                            <div class="form-group" id="grpPassword">
                                <label>Mật khẩu <span style="color:#dc2626">*</span></label>
                                <input type="password" name="password" id="addPassword" required placeholder="Nhập mật khẩu (tối thiểu 6 ký tự)">
                                <span class="field-error" id="errPassword">Mật khẩu phải có ít nhất 6 ký tự</span>
                            </div>
                            <div class="form-group" id="grpConfirmPassword">
                                <label>Xác nhận mật khẩu <span style="color:#dc2626">*</span></label>
                                <input type="password" id="addConfirmPassword" placeholder="Nhập lại mật khẩu">
                                <span class="field-error" id="errConfirmPassword">Mật khẩu xác nhận không khớp</span>
                            </div>
                            <div class="form-group" id="grpEmail">
                                <label>Email <span style="color:#dc2626">*</span></label>
                                <input type="email" name="email" id="addEmail" required placeholder="Nhập email">
                                <span class="field-error" id="errEmail">Email không hợp lệ (ví dụ:
                                    user@gmail.com)</span>
                            </div>
                            <div class="form-group">
                                <label>Họ và tên</label>
                                <input type="text" name="fullName" placeholder="Nhập họ và tên">
                            </div>
                            <div class="form-group" id="grpPhone">
                                <label>Số điện thoại</label>
                                <input type="text" name="phoneNum" id="addPhone" maxlength="12"
                                    placeholder="Nhập SĐT (9–12 chữ số)">
                                <span class="field-error" id="errPhone">Số điện thoại phải gồm 9–12 chữ số</span>
                            </div>
                            <div class="form-group">
                                <label>Vai trò</label>
                                <select name="role">
                                    <option value="CUSTOMER">Khách hàng</option>
                                    <option value="ADMIN">Admin</option>
                                </select>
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

                <!-- ===== MODAL: Chỉnh sửa người dùng ===== -->
                <div class="modal-overlay" id="editUserModal">
                    <div class="modal-box">
                        <div class="modal-header">
                            <span class="modal-title">Chỉnh sửa người dùng</span>
                            <button class="modal-close" onclick="closeModal('editUserModal')">&#215;</button>
                        </div>
                        <form method="post" id="editUserForm"
                            action="${pageContext.request.contextPath}/admin/users/edit"
                            onsubmit="return validateEditUserForm()">
                            <input type="hidden" name="id" id="editUserId">
                            <input type="hidden" name="keyword" value="${keyword}">
                            <input type="hidden" name="status" value="${statusFilter}">
                            <input type="hidden" name="page" value="${currentPage}">

                            <div class="form-group" id="grpEditEmail">
                                <label>Email <span style="color:#dc2626">*</span></label>
                                <input type="email" name="email" id="editUserEmail" required placeholder="Nhập email">
                                <span class="field-error">Email không hợp lệ (ví dụ: user@gmail.com)</span>
                            </div>
                            <div class="form-group">
                                <label>Họ và tên</label>
                                <input type="text" name="fullName" id="editUserFullName" placeholder="Nhập họ và tên">
                            </div>
                            <div class="form-group" id="grpEditPhone">
                                <label>Số điện thoại</label>
                                <input type="text" name="phoneNum" id="editUserPhone" maxlength="12"
                                    placeholder="Nhập SĐT (9–12 chữ số)">
                                <span class="field-error">Số điện thoại phải gồm 9–12 chữ số</span>
                            </div>
                            <div class="form-group">
                                <label>Vai trò</label>
                                <select name="role" id="editUserRole">
                                    <option value="CUSTOMER">Khách hàng</option>
                                    <option value="ADMIN">Admin</option>
                                </select>
                            </div>
                            <div class="modal-footer">
                                <button type="button" class="btn-cancel"
                                    onclick="closeModal('editUserModal')">Hủy</button>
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

                <!-- ===== MODAL: Xác nhận khóa ===== -->
                <div class="modal-overlay" id="lockModal">
                    <div class="modal-box sm">
                        <div class="confirm-icon danger">
                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"
                                stroke-linecap="round">
                                <rect x="3" y="11" width="18" height="11" rx="2" ry="2" />
                                <path d="M7 11V7a5 5 0 0 1 10 0v4" />
                            </svg>
                        </div>
                        <div class="confirm-body">
                            <strong>Khóa tài khoản?</strong>
                            <p>Tài khoản <b id="lockUserName"></b> sẽ không thể đăng nhập.</p>
                        </div>
                        <form method="post" action="${pageContext.request.contextPath}/admin/users/toggle">
                            <input type="hidden" name="id" id="lockUserId">
                            <input type="hidden" name="keyword" value="${keyword}">
                            <input type="hidden" name="status" value="${statusFilter}">
                            <input type="hidden" name="page" value="${currentPage}">
                            <div class="modal-footer">
                                <button type="button" class="btn-cancel" onclick="closeModal('lockModal')">Hủy</button>
                                <button type="submit" class="btn-danger">Khóa</button>
                            </div>
                        </form>
                    </div>
                </div>

                <!-- ===== MODAL: Xác nhận mở khóa ===== -->
                <div class="modal-overlay" id="unlockModal">
                    <div class="modal-box sm">
                        <div class="confirm-icon success">
                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"
                                stroke-linecap="round">
                                <rect x="3" y="11" width="18" height="11" rx="2" ry="2" />
                                <path d="M7 11V7a5 5 0 0 1 9.9-1" />
                            </svg>
                        </div>
                        <div class="confirm-body">
                            <strong>Mở khóa tài khoản?</strong>
                            <p>Tài khoản <b id="unlockUserName"></b> sẽ có thể đăng nhập trở lại.</p>
                        </div>
                        <form method="post" action="${pageContext.request.contextPath}/admin/users/toggle">
                            <input type="hidden" name="id" id="unlockUserId">
                            <input type="hidden" name="keyword" value="${keyword}">
                            <input type="hidden" name="status" value="${statusFilter}">
                            <input type="hidden" name="page" value="${currentPage}">
                            <div class="modal-footer">
                                <button type="button" class="btn-cancel"
                                    onclick="closeModal('unlockModal')">Hủy</button>
                                <button type="submit" class="btn-success-modal">Mở khóa</button>
                            </div>
                        </form>
                    </div>
                </div>

                <script src="${pageContext.request.contextPath}/js/admin-users.js"></script>

                <script src="${pageContext.request.contextPath}/js/admin-sidebar.js"></script>
        </body>

        </html>