(function () {
    // Render summary prices
    var sub = window._checkoutSubtotal || 0;
    var calcSub = 0;
    function fmt(n) {
        return Number(n).toLocaleString('vi-VN') + 'đ';
    }

    // Per-item prices
    document.querySelectorAll('.summary-item-price').forEach(function (el) {
        var p = parseFloat(el.dataset.price) || 0;
        var q = parseInt(el.dataset.qty) || 0;
        var itemTotal = p * q;
        el.textContent = fmt(itemTotal);
        calcSub += itemTotal;
    });
    if (!window._checkoutSubtotal) {
        sub = calcSub;
    }

    var st = document.getElementById('summarySubtotal');
    var to = document.getElementById('summaryTotal');
    var bar = document.getElementById('payTotalBar');
    if (st)
        st.textContent = fmt(sub);
    if (to)
        to.textContent = fmt(sub);
    if (bar)
        bar.textContent = fmt(sub);
})();

// Client-side validation step 1
function validateCheckoutForm() {
    var ok = true;
    function markErr(id, errId) {
        var el = document.getElementById(id);
        var er = document.getElementById(errId);
        if (el)
            el.classList.add('error');
        if (er)
            er.classList.add('show');
        ok = false;
    }
    function clear(id, errId) {
        var el = document.getElementById(id);
        var er = document.getElementById(errId);
        if (el)
            el.classList.remove('error');
        if (er)
            er.classList.remove('show');
    }
    clear('fullName', 'errFullName');
    clear('phone', 'errPhone');
    clear('email', 'errEmail');
    clear('city', 'errCity');
    clear('address', 'errAddress');

    var fn = document.getElementById('fullName');
    if (fn && fn.value.trim().length < 2)
        markErr('fullName', 'errFullName');

    var ph = document.getElementById('phone');
    if (ph && !/^(0|\+84)[0-9]{8,10}$/.test(ph.value.trim()))
        markErr('phone', 'errPhone');

    var em = document.getElementById('email');
    if (em && !/^[\w.%+\-]+@[\w.\-]+\.[a-zA-Z]{2,}$/.test(em.value.trim()))
        markErr('email', 'errEmail');

    var cy = document.getElementById('city');
    if (cy && !cy.value)
        markErr('city', 'errCity');

    var ad = document.getElementById('address');
    if (ad) {
        var adVal = ad.value.trim();
        // Chỉ cho phép: chữ (kể cả tiếng Việt), số, khoảng trắng, dấu phẩy, dấu gạch chéo
        var adReg = /^[a-zA-Z\u00C0-\u024F\u1E00-\u1EFF0-9\s,\/]+$/;
        if (adVal.length < 5 || !adReg.test(adVal)) markErr('address', 'errAddress');
    }

    return ok;
}
