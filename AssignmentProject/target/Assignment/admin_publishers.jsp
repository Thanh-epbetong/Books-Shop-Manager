<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html lang="vi">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Nhà xuất bản | Sách Lane Admin</title>
            <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap"
                rel="stylesheet">
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin-publishers.css">
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin-sidebar-toggle.css">
        </head>

        <body>
            <c:set var="activeMenu" value="publishers" scope="request" />
            <%@ include file="/admin_sidebar_fragment.jsp" %>

                <div class="main-content">
                    <div class="topbar">
                        <div class="topbar-title">
                            Nhà xuất bản
                        </div>
                        <div class="topbar-user">
                            <div class="user-avatar">A</div>
                            Administrator
                        </div>
                    </div>

                    <div class="page-body">
                        <form method="get" action="${pageContext.request.contextPath}/admin/publishers" id="searchForm">
                            <div class="toolbar">
                                <div class="search-box">
                                    <svg class="icon-search" viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                        stroke-width="2" stroke-linecap="round">
                                        <circle cx="11" cy="11" r="8" />
                                        <line x1="21" y1="21" x2="16.65" y2="16.65" />
                                    </svg>
                                    <input type="text" name="keyword" placeholder="Tìm nhà xuất bản..."
                                        value="${keyword}" id="searchInput"
                                        onkeydown="if(event.key==='Enter'){event.preventDefault();document.getElementById('searchForm').submit();}">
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
                                    Thêm NXB
                                </button>
                            </div>
                        </form>

                        <div class="pub-card">
                            <table class="pub-table">
                                <thead>
                                    <tr>
                                        <th>NHÀ XUẤT BẢN</th>
                                        <th>ĐỊA CHỈ</th>
                                        <th>ĐIỆN THOẠI</th>
                                        <th>SỐ SÁCH</th>
                                        <th>THAO TÁC</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="pub" items="${publishers}">
                                        <tr>
                                            <td>
                                                <div class="pub-name-cell">
                                                    <div class="pub-icon">
                                                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                                            stroke-width="2" stroke-linecap="round">
                                                            <path
                                                                d="M21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16z" />
                                                            <polyline points="3.27 6.96 12 12.01 20.73 6.96" />
                                                            <line x1="12" y1="22.08" x2="12" y2="12" />
                                                        </svg>
                                                    </div>
                                                    <span class="pub-name">${pub.name}</span>
                                                </div>
                                            </td>
                                            <td><span class="pub-address">${pub.address}</span></td>
                                            <td><span class="pub-phone">${pub.phone}</span></td>
                                            <td>
                                                <span class="book-count">${pub.bookCount}<span> sách</span></span>
                                            </td>
                                            <td>
                                                <div class="action-cell">
                                                    <button class="action-btn btn-edit" title="Chỉnh sửa"
                                                        data-id="${pub.id}" data-name="${pub.name}"
                                                        data-phone="${pub.phone}" data-address="${pub.address}"
                                                        onclick="openEditModal(this)">
                                                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                                            stroke-width="2" stroke-linecap="round">
                                                            <path
                                                                d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7" />
                                                            <path
                                                                d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z" />
                                                        </svg>
                                                    </button>
                                                    <button class="action-btn btn-hide"
                                                        title="${pub.active ? 'Ẩn NXB' : 'Hiện NXB'}"
                                                        data-id="${pub.id}" data-active="${pub.active}"
                                                        onclick="openToggleModal(this)">
                                                        <c:choose>
                                                            <c:when test="${pub.active}">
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
                                    <c:if test="${empty publishers}">
                                        <tr>
                                            <td colspan="5" style="text-align:center;padding:40px;color:#6b7a99">Không
                                                tìm
                                                thấy nhà xuất bản nào.</td>
                                        </tr>
                                    </c:if>
                                </tbody>
                            </table>
                        </div>

                        <div class="page-footer">
                            Hiển thị trang ${currentPage}/${totalPages} &nbsp;·&nbsp; Tổng ${totalCount} nhà xuất bản
                        </div>
                        <nav class="pagination">
                            <c:choose>
                                <c:when test="${currentPage <= 1}">
                                    <span class="page-btn disabled">&#8249;</span>
                                </c:when>
                                <c:otherwise>
                                    <a class="page-btn"
                                        href="${pageContext.request.contextPath}/admin/publishers?page=${currentPage - 1}&keyword=${keyword}">&#8249;</a>
                                </c:otherwise>
                            </c:choose>

                            <c:forEach begin="1" end="${totalPages}" var="i">
                                <c:choose>
                                    <c:when test="${i == currentPage}">
                                        <span class="page-btn active">${i}</span>
                                    </c:when>
                                    <c:otherwise>
                                        <a class="page-btn"
                                            href="${pageContext.request.contextPath}/admin/publishers?page=${i}&keyword=${keyword}">${i}</a>
                                    </c:otherwise>
                                </c:choose>
                            </c:forEach>

                            <c:choose>
                                <c:when test="${currentPage >= totalPages}">
                                    <span class="page-btn disabled">&#8250;</span>
                                </c:when>
                                <c:otherwise>
                                    <a class="page-btn"
                                        href="${pageContext.request.contextPath}/admin/publishers?page=${currentPage + 1}&keyword=${keyword}">&#8250;</a>
                                </c:otherwise>
                            </c:choose>
                        </nav>

                    </div>
                </div>

                <div class="modal-overlay" id="addModal">
                    <div class="modal-box">
                        <div class="modal-header">
                            <span class="modal-title">Thêm nhà xuất bản mới</span>
                            <button class="modal-close" onclick="closeModal('addModal')">×</button>
                        </div>
                        <form method="post" action="${pageContext.request.contextPath}/admin/publishers/add"
                            id="addPubForm" onsubmit="return validatePubForm('add')">
                            <div class="form-group">
                                <label>Tên nhà xuất bản *</label>
                                <input type="text" name="name" required>
                            </div>
                            <div class="form-group" id="grpAddPhone">
                                <label>Điện thoại</label>
                                <input type="text" name="phone" id="addPubPhone" maxlength="12"
                                    placeholder="Nhập số điện thoại">
                                <span class="field-error">Số điện thoại phải gồm 9–12 chữ số</span>
                            </div>
                            <div class="form-group" id="grpAddAddress">
                                <label>Địa chỉ</label>
                                <input type="text" name="address" id="addPubAddress" placeholder="Nhập địa chỉ">
                                <span class="field-error">Địa chỉ không được chứa ký tự đặc biệt (ngoại trừ dấu phẩy ","
                                    và
                                    dấu "/")</span>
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
                            <span class="modal-title">Chỉnh sửa NXB</span>
                            <button class="modal-close" onclick="closeModal('editModal')">×</button>
                        </div>
                        <form method="post" action="${pageContext.request.contextPath}/admin/publishers/edit"
                            id="editPubForm" onsubmit="return validatePubForm('edit')">
                            <input type="hidden" name="id" id="editId">
                            <div class="form-group">
                                <label>Tên nhà xuất bản *</label>
                                <input type="text" name="name" id="editName" required>
                            </div>
                            <div class="form-group" id="grpEditPhone">
                                <label>Điện thoại</label>
                                <input type="text" name="phone" id="editPhone" maxlength="12"
                                    placeholder="Nhập số điện thoại">
                                <span class="field-error">Số điện thoại phải gồm 9–12 chữ số</span>
                            </div>
                            <div class="form-group" id="grpEditAddress">
                                <label>Địa chỉ</label>
                                <input type="text" name="address" id="editAddress" placeholder="Nhập địa chỉ">
                                <span class="field-error">Địa chỉ không được chứa ký tự đặc biệt (ngoại trừ dấu phẩy “,”
                                    và
                                    dấu “/”)</span>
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
                        <form method="post" action="${pageContext.request.contextPath}/admin/publishers/hide">
                            <input type="hidden" name="id" id="hideId">
                            <div class="confirm-body">
                                <div class="confirm-icon danger">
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
                                <p>Nhà xuất bản sẽ chuyển sang trạng thái không hoạt động.</p>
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
                        <form method="post" action="${pageContext.request.contextPath}/admin/publishers/show">
                            <input type="hidden" name="id" id="showId">
                            <div class="confirm-body">
                                <div class="confirm-icon success">
                                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"
                                        stroke-linecap="round">
                                        <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z" />
                                        <circle cx="12" cy="12" r="3" />
                                    </svg>
                                </div>
                                <strong style="font-size:1rem;color:#1a2035">Xác nhận hiện</strong>
                                <p>Nhà xuất bản sẽ được kích hoạt trở lại.</p>
                            </div>
                            <div class="modal-footer" style="justify-content:center;margin-top:20px">
                                <button type="button" class="btn-cancel" onclick="closeModal('showModal')">Hủy</button>
                                <button type="submit" class="btn-success">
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

                <script src="${pageContext.request.contextPath}/js/admin-publishers.js"></script>
                <script src="${pageContext.request.contextPath}/js/admin-sidebar.js"></script>
        </body>

        </html>