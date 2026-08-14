<%@page contentType="text/html" pageEncoding="UTF-8" %>
    <%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <%@taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
            <!DOCTYPE html>
            <html lang="vi">

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>Quản lý sách | Sách Lane Admin</title>
                <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap"
                    rel="stylesheet">
                <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin-books.css">
                <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin-sidebar-toggle.css">
            </head>

            <body>
                <c:set var="activeMenu" value="books" scope="request" />
                <%@ include file="/admin_sidebar_fragment.jsp" %>

                    <div class="main-content">
                        <div class="topbar">
                            <div class="topbar-title">
                                Quản lý sách
                            </div>
                            <div class="topbar-user">
                                <div class="user-avatar">A</div>
                                Administrator
                            </div>
                        </div>

                        <div class="page-body">
                            <form method="get" action="${pageContext.request.contextPath}/admin/books" id="filterForm">
                                <div class="toolbar">
                                    <div class="search-box">
                                        <svg class="icon-search" viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                            stroke-width="2" stroke-linecap="round">
                                            <circle cx="11" cy="11" r="8" />
                                            <line x1="21" y1="21" x2="16.65" y2="16.65" />
                                        </svg>
                                        <input type="text" name="keyword" placeholder="Tìm tên sách, tác giả..."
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
                                    <select name="category" class="filter-select">
                                        <option value="">Tất cả</option>
                                        <c:forEach var="cat" items="${categories}">
                                            <option value="${cat}" <c:if test="${selectedCategory == cat}">selected
                                                </c:if>
                                                >${cat}</option>
                                        </c:forEach>
                                    </select>
                                    <button type="button" class="btn-add" onclick="openAddModal()">
                                        <svg width="16" height="16" viewBox="0 0 24 24" fill="none"
                                            stroke="currentColor" stroke-width="2.5" stroke-linecap="round">
                                            <line x1="12" y1="5" x2="12" y2="19" />
                                            <line x1="5" y1="12" x2="19" y2="12" />
                                        </svg>
                                        Thêm sách
                                    </button>
                                </div>
                            </form>

                            <div class="book-count">${fn:length(books)}/${totalCount} sách</div>

                            <div class="books-card">
                                <table class="books-table">
                                    <thead>
                                        <tr>
                                            <th>Sách</th>
                                            <th>Danh mục</th>
                                            <th>Giá</th>
                                            <th>Ngày xuất bản</th>
                                            <th>Trạng thái</th>
                                            <th>Thao tác</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach var="book" items="${books}">
                                            <tr class="${book.active ? '' : 'row-hidden'}">
                                                <td>
                                                    <div class="book-cell">
                                                        <c:choose>
                                                            <c:when test="${not empty book.coverImage}">
                                                                <img class="book-cover-thumb"
                                                                    src="${pageContext.request.contextPath}/${book.coverImage}"
                                                                    alt="${book.title}"
                                                                    onerror="console.warn('Cover not found:',this.src);this.style.display='none';this.nextElementSibling.style.display='flex'">
                                                                <div class="book-thumb"
                                                                    style="background:${book.catColor};display:none">
                                                                    ${book.thumbLetter}</div>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <div class="book-thumb"
                                                                    style="background:${book.catColor}">
                                                                    ${book.thumbLetter}</div>
                                                            </c:otherwise>
                                                        </c:choose>
                                                        <div>
                                                            <div class="book-title">${book.title}</div>
                                                            <div class="book-author">${book.authorName}</div>
                                                        </div>
                                                    </div>
                                                </td>
                                                <td><span class="cat-badge">${book.categoryName}</span></td>
                                                <td class="price">${book.priceDisplay}</td>
                                                <td style="font-size:.8rem;color:#6b7a99;white-space:nowrap">
                                                    <c:choose>
                                                        <c:when
                                                            test="${book.publicationYear != null and book.publicationYear > 0}">
                                                            ${book.publicationYear}</c:when>
                                                        <c:otherwise><span style="color:#d1d5db">—</span></c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td><span class="${book.statusClass}">${book.statusDisplay}</span></td>
                                                <td>
                                                    <div class="action-cell">
                                                        <button class="action-btn btn-edit" title="Chỉnh sửa"
                                                            data-id="${book.id}" data-title="${book.title}"
                                                            data-author-id="${book.authorId}"
                                                            data-publisher-id="${book.publisherId}"
                                                            data-category-id="${book.categoryId}"
                                                            data-price="${book.price}"
                                                            data-page-count="${book.pageCount}"
                                                            data-status="${book.status}"
                                                            data-description="${book.description}"
                                                            data-cover="${book.coverImage}"
                                                            data-publication-year="${book.publicationYear}"
                                                            onclick="openEditModal(this)">
                                                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                                                stroke-width="2" stroke-linecap="round">
                                                                <path
                                                                    d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7" />
                                                                <path
                                                                    d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z" />
                                                            </svg>
                                                        </button>
                                                        <%-- Toggle ẩn/hiện: giống hệt categories --%>
                                                            <button class="action-btn btn-delete"
                                                                title="${book.active ? 'Ẩn sách' : 'Hiện sách'}"
                                                                data-id="${book.id}" data-active="${book.active}"
                                                                onclick="openToggleModal(this)">
                                                                <c:choose>
                                                                    <c:when test="${book.active}">
                                                                        <%-- Eye icon (sách đang hiển) --%>
                                                                            <svg viewBox="0 0 24 24" fill="none"
                                                                                stroke="currentColor" stroke-width="2"
                                                                                stroke-linecap="round">
                                                                                <path
                                                                                    d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z" />
                                                                                <circle cx="12" cy="12" r="3" />
                                                                            </svg>
                                                                    </c:when>
                                                                    <c:otherwise>
                                                                        <%-- Eye-off icon (sách đang ẩn) --%>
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
                                        <c:if test="${empty books}">
                                            <tr>
                                                <td colspan="6" style="text-align:center;padding:40px;color:#6b7a99">
                                                    Không
                                                    tìm
                                                    thấy sách nào.</td>
                                            </tr>
                                        </c:if>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>

                    <div class="modal-overlay" id="addModal">
                        <div class="modal-box">
                            <div class="modal-header">
                                <span class="modal-title">Thêm sách mới</span>
                                <button class="modal-close" onclick="closeModal('addModal')">×</button>
                            </div>
                            <form method="post" action="${pageContext.request.contextPath}/admin/books/add"
                                enctype="multipart/form-data">
                                <div class="form-row full">
                                    <div class="form-group">
                                        <label>Tên sách <span style="color:#dc2626">*</span></label>
                                        <input type="text" name="title" required>
                                    </div>
                                </div>
                                <div class="form-row">
                                    <div class="form-group">
                                        <label>Tác giả</label>
                                        <select name="authorId">
                                            <option value="0">-- Chọn tác giả --</option>
                                            <c:forEach var="a" items="${authorList}">
                                                <option value="${a.id}">${a.name}</option>
                                            </c:forEach>
                                        </select>
                                    </div>
                                    <div class="form-group">
                                        <label>Nhà xuất bản</label>
                                        <select name="publisherId">
                                            <option value="0">-- Chọn NXB --</option>
                                            <c:forEach var="p" items="${publisherList}">
                                                <option value="${p.id}">${p.name}</option>
                                            </c:forEach>
                                        </select>
                                    </div>
                                </div>
                                <div class="form-row">
                                    <div class="form-group">
                                        <label>Danh mục</label>
                                        <select name="categoryId">
                                            <option value="0">-- Chọn danh mục --</option>
                                            <c:forEach var="c" items="${categoryList}">
                                                <option value="${c.id}">${c.name}</option>
                                            </c:forEach>
                                        </select>
                                    </div>
                                    <div class="form-group">
                                        <label>Tình trạng</label>
                                        <select name="status">
                                            <option value="AVAILABLE">Còn hàng</option>
                                            <option value="OUT_OF_STOCK">Hết hàng</option>
                                            <option value="COMING_SOON">Sắp ra mắt</option>
                                        </select>
                                    </div>
                                </div>
                                <div class="form-row">
                                    <div class="form-group">
                                        <label>Giá bán (đ)</label>
                                        <input type="number" name="price" value="0" min="0" step="1000">
                                    </div>
                                    <div class="form-group">
                                        <label>Số trang</label>
                                        <input type="number" name="pageCount" value="200" min="1">
                                    </div>
                                </div>
                                <div class="form-row full">
                                    <div class="form-group">
                                        <label>Năm xuất bản</label>
                                        <input type="number" name="publicationYear" min="1000" max="2099"
                                            placeholder="Ví dụ: 2024" style="width:100%">
                                    </div>
                                </div>
                                <div class="form-row full">
                                    <div class="form-group">
                                        <label>Ảnh bìa</label>
                                        <input type="file" name="coverFile" accept="image/*" id="addCoverFile"
                                            onchange="previewCover(this,'addCoverPreview','addCoverError')">
                                        <span id="addCoverError"
                                            style="color:#dc2626;font-size:.8rem;display:none"></span>
                                        <img id="addCoverPreview" src="" alt=""
                                            style="display:none;margin-top:8px;max-height:120px;border-radius:6px;object-fit:cover">
                                    </div>
                                </div>
                                <div class="form-row full">
                                    <div class="form-group">
                                        <label>Mô tả</label>
                                        <textarea name="description" rows="3"></textarea>
                                    </div>
                                </div>
                                <div class="modal-footer">
                                    <button type="button" class="btn-cancel"
                                        onclick="closeModal('addModal')">Hủy</button>
                                    <button type="submit" class="btn-submit">
                                        <svg width="15" height="15" viewBox="0 0 24 24" fill="none"
                                            stroke="currentColor" stroke-width="2.5" stroke-linecap="round">
                                            <path d="M19 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h11l5 5v11a2 2 0 0 1-2 2z" />
                                            <polyline points="17 21 17 13 7 13 7 21" />
                                            <polyline points="7 3 7 8 15 8" />
                                        </svg>
                                        Thêm sách
                                    </button>
                                </div>
                            </form>
                        </div>
                    </div>

                    <div class="modal-overlay" id="editModal">
                        <div class="modal-box">
                            <div class="modal-header">
                                <span class="modal-title">Chỉnh sửa sách</span>
                                <button class="modal-close" onclick="closeModal('editModal')">×</button>
                            </div>
                            <form method="post" action="${pageContext.request.contextPath}/admin/books/edit"
                                enctype="multipart/form-data">
                                <input type="hidden" name="id" id="editId">
                                <input type="hidden" name="existingCover" id="editExistingCover">
                                <div class="form-row full">
                                    <div class="form-group">
                                        <label>Tên sách <span style="color:#dc2626">*</span></label>
                                        <input type="text" name="title" id="editTitle" required>
                                    </div>
                                </div>
                                <div class="form-row">
                                    <div class="form-group">
                                        <label>Tác giả</label>
                                        <select name="authorId" id="editAuthorId">
                                            <option value="0">-- Chọn tác giả --</option>
                                            <c:forEach var="a" items="${authorList}">
                                                <option value="${a.id}">${a.name}</option>
                                            </c:forEach>
                                        </select>
                                    </div>
                                    <div class="form-group">
                                        <label>Nhà xuất bản</label>
                                        <select name="publisherId" id="editPublisherId">
                                            <option value="0">-- Chọn NXB --</option>
                                            <c:forEach var="p" items="${publisherList}">
                                                <option value="${p.id}">${p.name}</option>
                                            </c:forEach>
                                        </select>
                                    </div>
                                </div>
                                <div class="form-row">
                                    <div class="form-group">
                                        <label>Danh mục</label>
                                        <select name="categoryId" id="editCategoryId">
                                            <option value="0">-- Chọn danh mục --</option>
                                            <c:forEach var="c" items="${categoryList}">
                                                <option value="${c.id}">${c.name}</option>
                                            </c:forEach>
                                        </select>
                                    </div>
                                    <div class="form-group">
                                        <label>Tình trạng</label>
                                        <select name="status" id="editStatus">
                                            <option value="AVAILABLE">Còn hàng</option>
                                            <option value="OUT_OF_STOCK">Hết hàng</option>
                                            <option value="COMING_SOON">Sắp ra mắt</option>
                                        </select>
                                    </div>
                                </div>
                                <div class="form-row">
                                    <div class="form-group">
                                        <label>Giá bán (đ)</label>
                                        <input type="number" name="price" id="editPrice" min="0" step="1000">
                                    </div>
                                    <div class="form-group">
                                        <label>Số trang</label>
                                        <input type="number" name="pageCount" id="editPageCount" min="1">
                                    </div>
                                </div>
                                <div class="form-row full">
                                    <div class="form-group">
                                        <label>Năm xuất bản</label>
                                        <input type="number" name="publicationYear" id="editPublicationYear" min="1000"
                                            max="2099" placeholder="Ví dụ: 2024" style="width:100%">
                                    </div>
                                </div>
                                <div class="form-row full">
                                    <div class="form-group">
                                        <label>Ảnh bìa (chọn mới nếu muốn thay)</label>
                                        <input type="file" name="coverFile" accept="image/*" id="editCoverFile"
                                            onchange="previewCover(this,'editCoverPreview','editCoverError')">
                                        <span id="editCoverError"
                                            style="color:#dc2626;font-size:.8rem;display:none"></span>
                                        <img id="editCoverPreview" src="" alt=""
                                            style="display:none;margin-top:8px;max-height:120px;border-radius:6px;object-fit:cover">
                                    </div>
                                </div>
                                <div class="form-row full">
                                    <div class="form-group">
                                        <label>Mô tả</label>
                                        <textarea name="description" id="editDescription" rows="3"></textarea>
                                    </div>
                                </div>
                                <div class="modal-footer">
                                    <button type="button" class="btn-cancel"
                                        onclick="closeModal('editModal')">Hủy</button>
                                    <button type="submit" class="btn-submit">
                                        <svg width="15" height="15" viewBox="0 0 24 24" fill="none"
                                            stroke="currentColor" stroke-width="2.5" stroke-linecap="round">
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

                    <%-- Modal xác nhận Ẩn sách --%>
                        <div class="modal-overlay" id="hideModal">
                            <div class="modal-box sm">
                                <form method="post" action="${pageContext.request.contextPath}/admin/books/toggle">
                                    <input type="hidden" name="id" id="hideBookId">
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
                                        <p>Sách sẽ chuyển sang trạng thái không hiển thị.</p>
                                    </div>
                                    <div class="modal-footer" style="justify-content:center;margin-top:20px">
                                        <button type="button" class="btn-cancel"
                                            onclick="closeModal('hideModal')">Hủy</button>
                                        <button type="submit" class="btn-danger">Ẩn</button>
                                    </div>
                                </form>
                            </div>
                        </div>

                        <%-- Modal xác nhận Hiện sách --%>
                            <div class="modal-overlay" id="showModal">
                                <div class="modal-box sm">
                                    <form method="post" action="${pageContext.request.contextPath}/admin/books/toggle">
                                        <input type="hidden" name="id" id="showBookId">
                                        <div class="delete-confirm-body">
                                            <div class="delete-icon" style="background:#dcfce7;color:#16a34a">
                                                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                                    stroke-width="2" stroke-linecap="round">
                                                    <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z" />
                                                    <circle cx="12" cy="12" r="3" />
                                                </svg>
                                            </div>
                                            <strong style="font-size:1rem;color:#1a2035">Xác nhận hiện</strong>
                                            <p>Sách sẽ được kích hoạt hiển thị trở lại.</p>
                                        </div>
                                        <div class="modal-footer" style="justify-content:center;margin-top:20px">
                                            <button type="button" class="btn-cancel"
                                                onclick="closeModal('showModal')">Hủy</button>
                                            <button type="submit" class="btn-submit"
                                                style="background:#16a34a">Hiện</button>
                                        </div>
                                    </form>
                                </div>
                            </div>

                            <script>
                                // Pass context path to external JS
                                window.ADMIN_CTX = '${pageContext.request.contextPath}';
                            </script>
                            <script src="${pageContext.request.contextPath}/js/admin-books.js"></script>
                            <script src="${pageContext.request.contextPath}/js/admin-sidebar.js"></script>
            </body>

            </html>