function openAuthModal(tab) { 
    switchAuthTab(tab || (window._activeTab ? window._activeTab : 'login')); 
    document.getElementById('authBackdrop').classList.add('open'); 
    document.body.style.overflow = 'hidden'; 
}

function openForgotPanel() { 
    switchAuthTab('forgot'); 
    document.getElementById('authBackdrop').classList.add('open'); 
    document.body.style.overflow = 'hidden'; 
}

function closeAuthModal() { 
    document.getElementById('authBackdrop').classList.remove('open'); 
    document.body.style.overflow = ''; 
    document.getElementById('clientAlert').style.display = 'none'; 
}

function handleBackdropClick(e) { 
    if (e.target === document.getElementById('authBackdrop')) closeAuthModal(); 
}

document.addEventListener('keydown', function (e) { 
    if (e.key === 'Escape') closeAuthModal(); 
});

function switchAuthTab(tab) {
    window._activeTab = tab;
    var isForgot = (tab === 'forgot');
    document.getElementById('auth-tabs-row').style.display = isForgot ? 'none' : 'flex';
    ['login', 'register', 'forgot'].forEach(function (t) {
        var btn = document.getElementById('tabBtn' + cap(t));
        if (btn) btn.classList.toggle('active', t === tab);
        var panel = document.getElementById('panel' + cap(t));
        if (panel) panel.classList.toggle('active', t === tab);
    });
    document.getElementById('clientAlert').style.display = 'none';
}

function cap(s) { 
    return s.charAt(0).toUpperCase() + s.slice(1); 
}

function showClientError(msg) { 
    var el = document.getElementById('clientAlert'); 
    el.textContent = msg; 
    el.style.display = 'block'; 
}

function clearFieldErrors() { 
    document.querySelectorAll('.field-error.show').forEach(function (e) { e.classList.remove('show'); }); 
    document.querySelectorAll('.auth-input.error').forEach(function (e) { e.classList.remove('error'); }); 
}

function markError(i, e) { 
    document.getElementById(i).classList.add('error'); 
    document.getElementById(e).classList.add('show'); 
}

function togglePw(id, btn) { 
    var i = document.getElementById(id); 
    var t = i.type === 'text'; 
    i.type = t ? 'password' : 'text'; 
    btn.querySelector('.eye-icon').style.opacity = t ? '1' : '.45'; 
}

function validateLogin() { 
    clearFieldErrors(); 
    var ok = true; 
    if (!document.getElementById('loginUsername').value.trim()) { markError('loginUsername', 'errLoginUsername'); ok = false; } 
    if (!document.getElementById('loginPassword').value) { markError('loginPassword', 'errLoginPassword'); ok = false; } 
    if (!ok) showClientError('Vui lòng điền đầy đủ thông tin.'); 
    return ok; 
}

function validateRegister() { 
    clearFieldErrors(); 
    var ok = true; 
    var u = document.getElementById('regUsername').value.trim(); 
    var em = document.getElementById('regEmail').value.trim(); 
    var ph = document.getElementById('regPhone').value.trim(); 
    var pw = document.getElementById('regPassword').value; 
    var cpw = document.getElementById('regConfirmPassword').value; 
    var eR = /^[\w.%+\-]+@[\w.\-]+\.[a-zA-Z]{2,}$/; 
    var pR = /^(0|\+84)[0-9]{8,10}$/; 
    if (u.length < 3) { markError('regUsername', 'errRegUsername'); ok = false; } 
    if (!eR.test(em)) { markError('regEmail', 'errRegEmail'); ok = false; } 
    if (ph && !pR.test(ph)) { markError('regPhone', 'errRegPhone'); ok = false; } 
    if (pw.length < 6) { markError('regPassword', 'errRegPassword'); ok = false; } 
    if (cpw !== pw || cpw === '') { markError('regConfirmPassword', 'errRegConfirm'); ok = false; } 
    if (!ok) showClientError('Vui lòng kiểm tra lại thông tin.'); 
    return ok; 
}

function validateForgot() { 
    clearFieldErrors(); 
    var em = document.getElementById('forgotEmail').value.trim(); 
    var eR = /^[\w.%+\-]+@[\w.\-]+\.[a-zA-Z]{2,}$/; 
    if (!eR.test(em)) { markError('forgotEmail', 'errForgotEmail'); return false; } 
    return true; 
}

/* Real-time confirm password check on blur */
document.addEventListener('DOMContentLoaded', function () {
    var cpw = document.getElementById('regConfirmPassword');
    if (!cpw) return;
    cpw.addEventListener('blur', function () {
        var pw = document.getElementById('regPassword').value;
        var val = cpw.value;
        if (val === '') return; // don't show error if still empty
        if (val !== pw) {
            cpw.classList.add('error');
            document.getElementById('errRegConfirm').classList.add('show');
        } else {
            cpw.classList.remove('error');
            document.getElementById('errRegConfirm').classList.remove('show');
        }
    });
    cpw.addEventListener('input', function () {
        var pw = document.getElementById('regPassword').value;
        if (cpw.value === pw) {
            cpw.classList.remove('error');
            document.getElementById('errRegConfirm').classList.remove('show');
        }
    });
});
