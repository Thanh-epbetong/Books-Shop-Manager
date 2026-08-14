function openAddModal() {
    document.getElementById('addModal').classList.add('open');
}
function closeModal(id) {
    document.getElementById(id).classList.remove('open');
}
document.querySelectorAll('.modal-overlay').forEach(el => {
    el.addEventListener('click', function (e) {
        if (e.target === this) this.classList.remove('open');
    });
});

function openEditModal(btn) {
    document.getElementById('editId').value = btn.dataset.id;
    document.getElementById('editTitle').value = btn.dataset.title;
    document.getElementById('editPrice').value = btn.dataset.price;
    document.getElementById('editPageCount').value = btn.dataset.pageCount;
    document.getElementById('editDescription').value = btn.dataset.description || '';
    document.getElementById('editExistingCover').value = btn.dataset.cover || '';
    document.getElementById('editAuthorId').value = btn.dataset.authorId;
    document.getElementById('editPublisherId').value = btn.dataset.publisherId;
    document.getElementById('editCategoryId').value = btn.dataset.categoryId;
    document.getElementById('editStatus').value = btn.dataset.status;
    // Năm xuất bản
    const yr = btn.dataset.publicationYear;
    document.getElementById('editPublicationYear').value = (yr && yr !== '0' && yr !== 'null') ? yr : '';
    // Hiển thị ảnh bìa hiện tại
    const prev = document.getElementById('editCoverPreview');
    if (btn.dataset.cover && btn.dataset.cover !== '') {
        var ctx = window.ADMIN_CTX || '';
        prev.src = ctx + '/' + btn.dataset.cover; 
    } else { prev.style.display = 'none'; }
    document.getElementById('editModal').classList.add('open');
}

function openToggleModal(btn) {
    const id = btn.dataset.id;
    const isActive = btn.dataset.active === 'true';
    if (isActive) {
        document.getElementById('hideBookId').value = id;
        document.getElementById('hideModal').classList.add('open');
    } else {
        document.getElementById('showBookId').value = id;
        document.getElementById('showModal').classList.add('open');
    }
}

const MAX_FILE_BYTES = 10 * 1024 * 1024; // 10 MB

function previewCover(input, previewId, errorId) {
    const prev = document.getElementById(previewId);
    const errEl = document.getElementById(errorId);

    if (!input.files || !input.files[0]) return;
    const file = input.files[0];

    // Validate kích thước
    if (file.size > MAX_FILE_BYTES) {
        if (errEl) {
            const mb = (file.size / 1024 / 1024).toFixed(1);
            errEl.textContent = 'Ảnh quá lớn (' + mb + ' MB). Vui lòng chọn ảnh nhỏ hơn 10 MB.';
            errEl.style.display = 'block';
        }
        input.value = ''; // xóa file đã chọn
        prev.style.display = 'none';
        return;
    }

    // File hợp lệ
    if (errEl) errEl.style.display = 'none';
    prev.src = URL.createObjectURL(file);
    prev.style.display = 'block';
}
