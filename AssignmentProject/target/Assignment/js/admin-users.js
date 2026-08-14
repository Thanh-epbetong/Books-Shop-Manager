function openAddModal() {
    document.getElementById('addModal').classList.add('open');
    // Reset form fields
    var form = document.getElementById('addUserForm');
    if (form) form.reset();
    // Reset validation state
    ['grpEmail', 'grpPhone', 'grpPassword', 'grpConfirmPassword'].forEach(function (id) {
        var g = document.getElementById(id);
        if (g) g.classList.remove('has-error');
    });
}

function closeModal(id) {
    document.getElementById(id).classList.remove('open');
}

function validateAddForm() {
    var ok = true;

    // Password — ít nhất 6 ký tự
    var pwEl = document.getElementById('addPassword');
    var grpPw = document.getElementById('grpPassword');
    if (!pwEl.value || pwEl.value.length < 6) {
        grpPw.classList.add('has-error');
        ok = false;
    } else {
        grpPw.classList.remove('has-error');
    }

    // Confirm password — phải khớp với password
    var cpwEl = document.getElementById('addConfirmPassword');
    var grpCpw = document.getElementById('grpConfirmPassword');
    if (!cpwEl.value || cpwEl.value !== pwEl.value) {
        grpCpw.classList.add('has-error');
        ok = false;
    } else {
        grpCpw.classList.remove('has-error');
    }

    // Email
    var emailEl = document.getElementById('addEmail');
    var grpEmail = document.getElementById('grpEmail');
    var emailRe = /^[^\s@]+@[^\s@]+\.[^\s@]{2,}$/;
    if (!emailEl.value.trim() || !emailRe.test(emailEl.value.trim())) {
        grpEmail.classList.add('has-error');
        ok = false;
    } else {
        grpEmail.classList.remove('has-error');
    }

    // Phone (tùy chọn — nếu có nhập thì phải hợp lệ)
    var phoneEl = document.getElementById('addPhone');
    var grpPhone = document.getElementById('grpPhone');
    var phoneVal = phoneEl.value.trim();
    if (phoneVal !== '' && !/^\d{9,12}$/.test(phoneVal)) {
        grpPhone.classList.add('has-error');
        ok = false;
    } else {
        grpPhone.classList.remove('has-error');
    }

    return ok;
}

function openToggleModal(btn) {
    const id = btn.dataset.id;
    const name = btn.dataset.name;
    const active = btn.dataset.active === 'true';
    if (active) {
        document.getElementById('lockUserId').value = id;
        document.getElementById('lockUserName').textContent = name;
        document.getElementById('lockModal').classList.add('open');
    } else {
        document.getElementById('unlockUserId').value = id;
        document.getElementById('unlockUserName').textContent = name;
        document.getElementById('unlockModal').classList.add('open');
    }
}

function openEditUserModal(btn) {
    document.getElementById('editUserId').value = btn.dataset.id;
    document.getElementById('editUserEmail').value = btn.dataset.email || '';
    document.getElementById('editUserFullName').value = btn.dataset.fullname || '';
    document.getElementById('editUserPhone').value = btn.dataset.phone || '';
    var roleEl = document.getElementById('editUserRole');
    for (var i = 0; i < roleEl.options.length; i++) {
        roleEl.options[i].selected = (roleEl.options[i].value === btn.dataset.role);
    }
    // Reset validation
    ['grpEditEmail', 'grpEditPhone'].forEach(function (id) {
        var g = document.getElementById(id);
        if (g) g.classList.remove('has-error');
    });
    document.getElementById('editUserModal').classList.add('open');
}

function validateEditUserForm() {
    var ok = true;
    var emailRe = /^[^\s@]+@[^\s@]+\.[^\s@]{2,}$/;

    var emailEl = document.getElementById('editUserEmail');
    var grpEmail = document.getElementById('grpEditEmail');
    if (!emailEl.value.trim() || !emailRe.test(emailEl.value.trim())) {
        grpEmail.classList.add('has-error'); ok = false;
    } else { grpEmail.classList.remove('has-error'); }

    var phoneEl = document.getElementById('editUserPhone');
    var grpPhone = document.getElementById('grpEditPhone');
    var phoneVal = phoneEl.value.trim();
    if (phoneVal !== '' && !/^\d{9,12}$/.test(phoneVal)) {
        grpPhone.classList.add('has-error'); ok = false;
    } else { grpPhone.classList.remove('has-error'); }

    return ok;
}

// Đóng modal khi click ra ngoài
document.querySelectorAll('.modal-overlay').forEach(function (overlay) {
    overlay.addEventListener('click', function (e) {
        if (e.target === overlay) overlay.classList.remove('open');
    });
});
