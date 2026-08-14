function openAddModal() {
    // Reset validation
    ['grpAddPhone', 'grpAddAddress'].forEach(function (id) {
        var g = document.getElementById(id);
        if (g) g.classList.remove('has-error');
    });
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

function openEditModal(btn) {
    document.getElementById('editId').value = btn.dataset.id;
    document.getElementById('editName').value = btn.dataset.name;
    document.getElementById('editPhone').value = btn.dataset.phone;
    document.getElementById('editAddress').value = btn.dataset.address;
    document.getElementById('editModal').classList.add('open');
}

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

/**
 * mode = 'add' | 'edit'
 * Validates phone (digits only, 9-12) and address (no special chars except , and /)
 */
function validatePubForm(mode) {
    var pfx = (mode === 'add') ? 'Add' : 'Edit';
    var ok = true;

    // Phone
    var phoneEl = document.getElementById(mode === 'add' ? 'addPubPhone' : 'editPhone');
    var grpPhone = document.getElementById('grp' + pfx + 'Phone');
    var phoneVal = phoneEl ? phoneEl.value.trim() : '';
    if (phoneVal !== '' && !/^\d{9,12}$/.test(phoneVal)) {
        grpPhone.classList.add('has-error'); ok = false;
    } else if (grpPhone) { grpPhone.classList.remove('has-error'); }

    // Address — cho phép chữ cái (bao gồm Unicode tiếng Việt), số, khoảng trắng, dấu phẩy, dấu /
    // Ký tự KHÔNG cho phép: !@#$%^&*()+=[]{}|\\;:'"<>?~`
    var addrEl = document.getElementById(mode === 'add' ? 'addPubAddress' : 'editAddress');
    var grpAddr = document.getElementById('grp' + pfx + 'Address');
    var addrVal = addrEl ? addrEl.value.trim() : '';
    // Regex: cấm các ký tự đặc biệt ngoại trừ dấu phẩy và dấu gạch chéo
    var badChars = /[!@#$%^&*()+\-=\[\]{};':"\\|<>?`~]/;
    if (addrVal !== '' && badChars.test(addrVal)) {
        grpAddr.classList.add('has-error'); ok = false;
    } else if (grpAddr) { grpAddr.classList.remove('has-error'); }

    return ok;
}
