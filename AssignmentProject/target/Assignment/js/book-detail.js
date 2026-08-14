function changeQty(delta) {
    var inp = document.getElementById('qtyInput');
    var v = (parseInt(inp.value) || 1) + delta;
    if (v < 1) v = 1;
    if (v > 999) v = 999;
    inp.value = v;
}

function clampQty(inp) {
    var v = parseInt(inp.value);
    if (isNaN(v) || v < 1) v = 1;
    if (v > 999) v = 999;
    inp.value = v;
}

function addToCartDetail(elOrId) {
    var cartBtn;
    if (typeof elOrId === 'object' && elOrId !== null) {
        // Called with this (the button element itself)
        cartBtn = elOrId;
    } else {
        // Called with bookId number
        cartBtn = document.querySelector('[data-book-id="' + elOrId + '"]');
    }
    if (!cartBtn) return;
    var qty = parseInt(document.getElementById('qtyInput').value) || 1;
    cartBtn.dataset.qty = qty;
    window.addToCart(cartBtn);
}

function buyNow(bookId) {
    if (!window.SACHLANE_LOGGED_IN) {
        openAuthModal('login');
        return;
    }
    var qty = parseInt(document.getElementById('qtyInput').value) || 1;
    var ctx = window.SACHLANE_CTX || '';
    fetch(ctx + '/cart/add', {
        method: 'POST',
        headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
        body: 'bookId=' + bookId + '&quantity=' + qty
    })
        .then(function (r) { return r.json(); })
        .then(function (d) {
            if (d.success) {
                window.location.href = ctx + '/checkout';
            } else {
                alert(d.message || 'Không thể thêm vào giỏ hàng.');
            }
        })
        .catch(function () {
            alert('Có lỗi xảy ra. Vui lòng thử lại.');
        });
}

function switchTab(name) {
    // Update buttons
    document.querySelectorAll('.tab-btn').forEach(function (btn) {
        btn.classList.remove('active');
        btn.setAttribute('aria-selected', 'false');
    });
    var activeBtn = document.getElementById('tab-' + name);
    if (activeBtn) { activeBtn.classList.add('active'); activeBtn.setAttribute('aria-selected', 'true'); }

    // Update panels
    document.querySelectorAll('.tab-panel').forEach(function (p) {
        p.classList.remove('active');
    });
    var activePanel = document.getElementById('panel-' + name);
    if (activePanel) activePanel.classList.add('active');
}

// Auto-switch to review tab if URL hash = #tab-review
(function () {
    if (window.location.hash === '#tab-review') {
        switchTab('review');
        setTimeout(function () {
            var el = document.getElementById('tab-review');
            if (el) el.scrollIntoView({ behavior: 'smooth', block: 'start' });
        }, 150);
    }
})();
