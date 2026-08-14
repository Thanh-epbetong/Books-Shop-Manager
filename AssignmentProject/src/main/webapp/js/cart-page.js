/* ── Render cart page ── */
(function () {
    var ctx = window.SACHLANE_CTX || '';

    function fmt(n) {
        return Number(n).toLocaleString('vi-VN') + 'đ';
    }

    function renderEmpty() {
        document.getElementById('cartTitleCount').textContent = '(0 sản phẩm)';
        document.getElementById('cartTableWrap').innerHTML =
            '<div class="cart-empty">' +
            '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5">' +
            '<circle cx="9" cy="21" r="1"/><circle cx="20" cy="21" r="1"/>' +
            '<path d="M1 1h4l2.68 13.39a2 2 0 0 0 2 1.61h9.72a2 2 0 0 0 2-1.61L23 6H6"/>' +
            '</svg>' +
            '<h3>Giỏ hàng của bạn đang trống</h3>' +
            '<p>Hãy khám phá và thêm sách yêu thích vào giỏ nhé!</p>' +
            '<a href="' + ctx + '/books" class="btn-go-shop">' +
            '<svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/></svg>' +
            'Khám phá sách</a></div>';
        updateSummary(0, 0);
    }

    function updateSummary(totalQty, totalPrice) {
        document.getElementById('summaryLabel').textContent =
            'Tạm tính (' + totalQty + ' sản phẩm)';
        document.getElementById('summarySubtotal').textContent = fmt(totalPrice);
        document.getElementById('summaryTotal').textContent = fmt(totalPrice);
    }

    function renderItems(items) {
        if (!items || items.length === 0) { renderEmpty(); return; }

        var totalQty = 0, totalPrice = 0;
        items.forEach(function (it) {
            totalQty += parseInt(it.quantity) || 0;
            totalPrice += (parseFloat(it.price) || 0) * (parseInt(it.quantity) || 0);
        });

        document.getElementById('cartTitleCount').textContent = '(' + totalQty + ' sản phẩm)';

        var rows = items.map(function (it) {
            var imgHtml = it.cover
                ? '<img class="cart-product-img" src="' + ctx + '/uploads/' + esc(it.cover) + '" alt="' + esc(it.title) + '" onerror="this.style.display=\'none\';this.nextElementSibling.style.display=\'flex\'">' +
                '<div class="cart-product-placeholder" style="display:none"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/></svg></div>'
                : '<div class="cart-product-placeholder"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/></svg></div>';

            var sub = (parseFloat(it.price) || 0) * (parseInt(it.quantity) || 0);
            return '<tr data-book-id="' + it.bookId + '">' +
                '<td><div class="cart-product">' + imgHtml +
                '<div class="cart-product-info">' +
                '<div class="cart-product-title">' + esc(it.title) + '</div>' +
                (it.authorName ? '<div class="cart-product-author">' + esc(it.authorName) + '</div>' : '') +
                (it.publisherName ? '<div class="cart-product-pub"><strong>' + esc(it.publisherName) + '</strong></div>' : '') +
                '<button class="btn-remove-item" onclick="removeCartItem(' + it.bookId + ',this)">' +
                '<svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="3 6 5 6 21 6"/><path d="M19 6l-1 14H6L5 6"/><path d="M10 11v6M14 11v6"/></svg> Xóa</button>' +
                '</div></div></td>' +
                '<td class="col-price"><span class="cart-price">' + fmt(it.price) + '</span></td>' +
                '<td class="col-qty"><div class="qty-control">' +
                '<button class="qty-btn-ctrl" onclick="changeCartQty(' + it.bookId + ',-1,this)" ' + (it.quantity <= 1 ? 'disabled' : '') + '>−</button>' +
                '<input class="qty-display qty-input-cart" type="number" value="' + it.quantity + '" min="1" max="999"' +
                ' style="-webkit-appearance:none;-moz-appearance:textfield"' +
                ' onblur="setCartQty(' + it.bookId + ',this)"' +
                ' onkeydown="if(event.key===\'Enter\'){this.blur();}">' +
                '<button class="qty-btn-ctrl" onclick="changeCartQty(' + it.bookId + ',1,this)">+</button>' +
                '</div></td>' +
                '<td class="col-total"><span class="cart-total-price">' + fmt(sub) + '</span></td>' +
                '</tr>';
        }).join('');

        document.getElementById('cartTableWrap').innerHTML =
            '<table class="cart-table">' +
            '<thead><tr><th>Sản phẩm</th><th class="col-price">Đơn giá</th><th class="col-qty">Số lượng</th><th class="col-total">Thành tiền</th></tr></thead>' +
            '<tbody>' + rows + '</tbody></table>';

        updateSummary(totalQty, totalPrice);
    }

    function esc(s) {
        if (!s) return '';
        return String(s).replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;').replace(/"/g, '&quot;');
    }

    /* Reload toàn bộ items và re-render */
    window._cartItems = [];
    function reloadCart() {
        window.CartService.getItems().then(function (items) {
            window._cartItems = items || [];
            renderItems(window._cartItems);
        });
    }

    /* Thay đổi số lượng */
    window.changeCartQty = function (bookId, delta, btn) {
        var item = window._cartItems.find(function (i) { return i.bookId === bookId; });
        if (!item) return;
        var newQty = (parseInt(item.quantity) || 1) + delta;
        if (newQty <= 0) { removeCartItem(bookId); return; }
        window.CartService.updateQty(bookId, newQty).then(function () { reloadCart(); });
    };

    /* Nhập trực tiếp số lượng */
    window.setCartQty = function (bookId, inp) {
        var v = parseInt(inp.value);
        if (isNaN(v) || v < 1) v = 1;
        if (v > 999) v = 999;
        inp.value = v;
        var item = window._cartItems.find(function (i) { return i.bookId === bookId; });
        if (!item || item.quantity === v) return;
        window.CartService.updateQty(bookId, v).then(function () { reloadCart(); });
    };

    /* Xóa sản phẩm */
    window.removeCartItem = function (bookId) {
        window.CartService.removeItem(bookId).then(function () { reloadCart(); });
    };

    /* Thanh toán — redirect sang /checkout */
    window.handleCheckout = function () {
        if (!window._cartItems || window._cartItems.length === 0) {
            alert('Giỏ hàng của bạn đang trống!');
            return;
        }
        window.location.href = window.SACHLANE_CTX + '/checkout';
    };

    /* Init */
    document.addEventListener('DOMContentLoaded', function () {
        reloadCart();
    });
})();
