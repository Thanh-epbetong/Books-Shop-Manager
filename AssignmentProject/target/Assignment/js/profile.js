/* ---- Change password confirm check ---- */
function checkPwMatch() {
    var n = document.getElementById('newPw');
    var c = document.getElementById('confirmPw');
    var err = document.getElementById('pwMatchErr');
    if (n && c && n.value !== c.value) {
        if (err) err.style.display = 'block';
        c.style.borderColor = '#dc2626';
        return false;
    }
    return true;
}

document.addEventListener('DOMContentLoaded', function () {
    var c = document.getElementById('confirmPw');
    if (c) c.addEventListener('input', function () {
        var n = document.getElementById('newPw');
        var err = document.getElementById('pwMatchErr');
        if (n.value === c.value) {
            c.style.borderColor = '';
            if (err) err.style.display = 'none';
        }
    });
});

/* ---- Order accordion ---- */
var orderCache = {};
function toggleOrder(id) {
    var row = document.getElementById('orderRow' + id);
    var panel = document.getElementById('detail' + id);
    var isOpen = row.classList.contains('open');
    // Close all others
    document.querySelectorAll('.order-row.open').forEach(function (r) {
        r.classList.remove('open');
    });
    if (isOpen) return; // just close

    row.classList.add('open');
    // Load detail via AJAX if not yet loaded
    if (panel.dataset.loaded === 'false') {
        loadOrderDetail(id, panel);
    }
}

function loadOrderDetail(orderId, panel) {
    var ctx = window.SACHLANE_CTX || '';
    fetch(ctx + '/account/order-detail?id=' + orderId, {
        headers: { 'X-Requested-With': 'XMLHttpRequest' }
    })
        .then(function (r) { return r.text(); })
        .then(function (html) {
            panel.innerHTML = html;
            panel.dataset.loaded = 'true';
        })
        .catch(function () {
            panel.innerHTML = '<div style="padding:16px;color:#dc2626;font-size:.85rem">Không thể tải chi tiết đơn hàng.</div>';
        });
}

/* ===== Review Modal ===== */
var _reviewBookId = 0;
var _reviewRating = 0;
var _starLabels = ['', 'Tệ', 'Không hay', 'Bình thường', 'Tốt', 'Xuất sắc'];

function openReviewModal(bookId, title, orderCode, cover) {
    _reviewBookId = bookId;
    _reviewRating = 0;
    document.getElementById('reviewBookName').textContent = title || '—';
    document.getElementById('reviewOrderCode').textContent = orderCode ? 'Đơn #' + orderCode : '';
    document.getElementById('reviewComment').value = '';
    document.getElementById('reviewCharCount').textContent = '0/500';
    document.getElementById('reviewAlert').style.display = 'none';
    document.getElementById('btnSubmitReview').disabled = false;
    setStar(0);

    // Book thumb
    var thumb = document.getElementById('reviewBookThumb');
    var ctx = window.SACHLANE_CTX || '';
    if (cover && cover !== 'null' && cover !== '') {
        thumb.innerHTML = '<img src="' + ctx + '/uploads/' + cover + '" alt="" style="width:100%;height:100%;object-fit:cover" onerror="this.parentElement.innerHTML=\'<svg width=18 height=18 viewBox=\\\'0 0 24 24\\\' fill=\\\'none\\\' stroke=\\\'#9a8a7a\\\' stroke-width=1.5><path d=\\\'M4 19.5A2.5 2.5 0 0 1 6.5 17H20\\\'/><path d=\\\'M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z\\\'/></svg>\'">';
    } else {
        thumb.innerHTML = '<svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="#9a8a7a" stroke-width="1.5"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/></svg>';
    }
    document.getElementById('reviewBackdrop').classList.add('open');
    document.body.style.overflow = 'hidden';
}

function closeReviewModal() {
    document.getElementById('reviewBackdrop').classList.remove('open');
    document.body.style.overflow = '';
}

document.addEventListener('keydown', function (e) {
    if (e.key === 'Escape') closeReviewModal();
});

function setStar(n) {
    _reviewRating = n;
    document.querySelectorAll('.star-btn').forEach(function (btn) {
        var s = parseInt(btn.dataset.star);
        btn.classList.toggle('lit', s <= n);
    });
    document.getElementById('starLabel').textContent = _starLabels[n] || '';
}

function showReviewAlert(type, msg) {
    var el = document.getElementById('reviewAlert');
    el.className = 'review-alert ' + type;
    el.textContent = msg;
    el.style.display = 'block';
}

function submitReview() {
    if (_reviewRating < 1 || _reviewRating > 5) {
        showReviewAlert('error', 'Vui lòng chọn số sao đánh giá.');
        return;
    }
    var comment = document.getElementById('reviewComment').value.trim();
    var btn = document.getElementById('btnSubmitReview');
    btn.disabled = true;
    var ctx = window.SACHLANE_CTX || '';
    fetch(ctx + '/books/review', {
        method: 'POST',
        headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
        body: 'bookId=' + _reviewBookId + '&rating=' + _reviewRating + '&comment=' + encodeURIComponent(comment)
    })
        .then(function (r) { return r.json(); })
        .then(function (d) {
            if (d.success) {
                showReviewAlert('success', 'Đánh giá của bạn đã được ghi nhận. Cảm ơn!');
                setTimeout(function () {
                    closeReviewModal();
                    // Ẩn nút review cho sách vừa đánh giá
                    document.querySelectorAll('.btn-write-review[data-book-id="' + _reviewBookId + '"]').forEach(function (b) {
                        b.style.display = 'none';
                    });
                }, 1500);
            } else {
                showReviewAlert('error', d.msg || 'Có lỗi xảy ra.');
                btn.disabled = false;
            }
        })
        .catch(function () {
            showReviewAlert('error', 'Không thể kết nối. Vui lòng thử lại.');
            btn.disabled = false;
        });
}
