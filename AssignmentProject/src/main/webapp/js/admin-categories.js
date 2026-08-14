function openAddModal() {
    document.getElementById('addModal').classList.add('open');
}
function closeModal(id) {
    document.getElementById(id).classList.remove('open');
}

document.querySelectorAll('.modal-overlay').forEach(el => {
    el.addEventListener('click', function (e) {
        if (e.target === this)
            this.classList.remove('open');
    });
});

// Đọc dữ liệu từ data-* attribute — an toàn với mọi ký tự đặc biệt
function openEditModal(btn) {
    document.getElementById('editId').value = btn.dataset.id;
    document.getElementById('editName').value = btn.dataset.name;
    document.getElementById('editDescription').value = btn.dataset.desc;
    document.getElementById('editModal').classList.add('open');
}

// Phân nhánh: ACTIVE → mở modal ẩn; INACTIVE → mở modal hiện
function openToggleModal(btn) {
    const id = btn.dataset.id;
    const isActive = btn.dataset.active === 'true';
    if (isActive) {
        document.getElementById('hideId').value = id;
        document.getElementById('hideModal').classList.add('open');
    } else {
        document.getElementById('showId').value = id;
        document.getElementById('showModal').classList.add('open');
    }
}
