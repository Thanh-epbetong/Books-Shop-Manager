function openAddModal() {
    document.getElementById('addName').value = '';
    document.getElementById('addBio').value = '';
    document.getElementById('addModal').classList.add('open');
}

function closeModal(id) {
    document.getElementById(id).classList.remove('open');
}

// Đóng khi click backdrop
document.querySelectorAll('.modal-overlay').forEach(el => {
    el.addEventListener('click', function (e) {
        if (e.target === this) this.classList.remove('open');
    });
});

// ---- Edit modal ----
function openEditModal(btn) {
    document.getElementById('editId').value = btn.dataset.id;
    document.getElementById('editName').value = btn.dataset.name;
    document.getElementById('editBio').value = btn.dataset.bio || '';
    const nat = btn.dataset.nationality || '';
    const sel = document.getElementById('editNationality');
    sel.value = nat;
    if (sel.value !== nat) sel.value = '';
    document.getElementById('editModal').classList.add('open');
}

// ---- Toggle (ẩn/hiện) ----
function openToggleModal(btn) {
    const isActive = btn.dataset.active === 'true';
    const id = btn.dataset.id;
    if (isActive) {
        document.getElementById('hideId').value = id;
        document.getElementById('hideModal').classList.add('open');
    } else {
        document.getElementById('showId').value = id;
        document.getElementById('showModal').classList.add('open');
    }
}
