/**
 * cart.js — CartService
 * Chỉ hỗ trợ user đã đăng nhập (API).
 * Guest: khi ấn "Thêm vào giỏ" sẽ hiện modal đăng nhập.
 * Yêu cầu: window.SACHLANE_CTX và window.SACHLANE_LOGGED_IN phải được set trước khi load.
 */
(function () {
    'use strict';

    const ctx = window.SACHLANE_CTX || '';
    const isLoggedIn = window.SACHLANE_LOGGED_IN === true;

    /* ─── Badge ─── */
    function updateBadge(count) {
        const badge = document.getElementById('cartBadge');
        if (!badge) return;
        const n = parseInt(count) || 0;
        badge.textContent = n > 99 ? '99+' : n;
        badge.style.display = n > 0 ? 'flex' : 'none';
    }

    function syncBadge() {
        if (!isLoggedIn) { updateBadge(0); return; }
        fetch(ctx + '/cart/count')
            .then(function (r) { return r.json(); })
            .then(function (d) { updateBadge(d.count); })
            .catch(function () { });
    }

    /* ─── Feedback button ─── */
    function showFeedback(btn) {
        const origHtml = btn.innerHTML;
        const origBg = btn.style.background;
        btn.innerHTML = '✓ Đã thêm';
        btn.disabled = true;
        btn.style.background = '#22c55e';
        setTimeout(function () {
            btn.innerHTML = origHtml;
            btn.disabled = false;
            btn.style.background = origBg;
        }, 1500);
    }

    /* ─── addToCart — gọi từ JSP onclick="addToCart(this)" ─── */
    window.addToCart = function (btn) {
        if (!isLoggedIn) {
            // Hiện modal đăng nhập
            if (typeof openAuthModal === 'function') {
                openAuthModal('login');
            }
            return;
        }

        var bookId = parseInt(btn.dataset.bookId);
        var qty = parseInt(btn.dataset.qty) || 1;
        if (!bookId) return;

        fetch(ctx + '/cart/add', {
            method: 'POST',
            headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
            body: 'bookId=' + bookId + '&quantity=' + qty
        })
            .then(function (r) { return r.json(); })
            .then(function (d) {
                if (d.success) { updateBadge(d.itemCount); showFeedback(btn); }
            })
            .catch(function () { });
    };

    /* ─── CartService (dùng trên cart.jsp) ─── */
    window.CartService = {
        isLoggedIn: isLoggedIn,
        ctx: ctx,
        updateBadge: updateBadge,
        syncBadge: syncBadge,

        getItems: function () {
            if (!isLoggedIn) return Promise.resolve([]);
            return fetch(ctx + '/cart/data')
                .then(function (r) { return r.json(); })
                .then(function (d) { return d.items || []; });
        },

        updateQty: function (bookId, qty) {
            if (!isLoggedIn) return Promise.resolve({ success: false });
            return fetch(ctx + '/cart/update', {
                method: 'POST',
                headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                body: 'bookId=' + bookId + '&quantity=' + qty
            }).then(function (r) { return r.json(); })
                .then(function (d) { updateBadge(d.itemCount); return d; });
        },

        removeItem: function (bookId) {
            if (!isLoggedIn) return Promise.resolve({ success: false });
            return fetch(ctx + '/cart/remove', {
                method: 'POST',
                headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                body: 'bookId=' + bookId
            }).then(function (r) { return r.json(); })
                .then(function (d) { updateBadge(d.itemCount); return d; });
        }
    };

    /* ─── Auto sync badge on load ─── */
    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', syncBadge);
    } else {
        syncBadge();
    }
})();
