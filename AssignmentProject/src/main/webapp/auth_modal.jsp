<%@page pageEncoding="UTF-8" %>
    <%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <%--============================================================auth_modal.jsp – Reusable login/register modal
            fragment Include in any page with: <%@ include file="/auth_modal.jsp" %>
            ============================================================ --%>

            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/auth-modal.css">

            <c:set var="_openTab" value="${not empty openModal ? openModal : 'login'}" />

            <div class="auth-backdrop" id="authBackdrop" onclick="handleBackdropClick(event)">
                <div class="auth-modal" role="dialog" aria-modal="true" aria-label="Đăng nhập / Đăng ký">
                    <button class="auth-close" onclick="closeAuthModal()" aria-label="Đóng">✕</button>

                    <div class="auth-logo">
                        <svg viewBox="0 0 24 24" fill="none" stroke="#7b1f35" stroke-width="2" stroke-linecap="round"
                            width="18" height="18">
                            <path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20" />
                            <path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z" />
                        </svg>
                        Sách Lane
                    </div>

                    <c:if test="${not empty authError}">
                        <div class="auth-alert error">${authError}</div>
                    </c:if>
                    <c:if test="${not empty authSuccess}">
                        <div class="auth-alert success">${authSuccess}</div>
                    </c:if>
                    <div class="auth-alert error" id="clientAlert" style="display:none"></div>

                    <div class="auth-tabs" id="auth-tabs-row">
                        <button class="auth-tab" id="tabBtnLogin" onclick="switchAuthTab('login')">Đăng nhập</button>
                        <button class="auth-tab" id="tabBtnRegister" onclick="switchAuthTab('register')">Đăng
                            ký</button>
                    </div>

                    <%-- LOGIN PANEL --%>
                        <div class="auth-panel" id="panelLogin">
                            <form action="${pageContext.request.contextPath}/auth/login" method="post"
                                onsubmit="return validateLogin()">
                                <input type="hidden" name="redirectTo"
                                    value="${not empty pageContext.request.getAttribute('javax.servlet.forward.request_uri') ? pageContext.request.getAttribute('javax.servlet.forward.request_uri') : '/'}${not empty pageContext.request.queryString ? '?'.concat(pageContext.request.queryString) : ''}">
                                <div class="auth-field">
                                    <label class="auth-label" for="loginUsername">Tên đăng nhập<span
                                            class="req">*</span></label>
                                    <input class="auth-input" type="text" id="loginUsername" name="username"
                                        placeholder="Nhập tên đăng nhập" autocomplete="username">
                                    <span class="field-error" id="errLoginUsername">Vui lòng nhập tên đăng nhập.</span>
                                </div>
                                <div class="auth-field">
                                    <label class="auth-label" for="loginPassword">Mật khẩu<span
                                            class="req">*</span></label>
                                    <div class="pw-wrap">
                                        <input class="auth-input" type="password" id="loginPassword" name="password"
                                            placeholder="••••••••" autocomplete="current-password"
                                            style="padding-right:40px">
                                        <button type="button" class="pw-toggle"
                                            onclick="togglePw('loginPassword',this)">
                                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"
                                                stroke-linecap="round" class="eye-icon">
                                                <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z" />
                                                <circle cx="12" cy="12" r="3" />
                                            </svg>
                                        </button>
                                    </div>
                                    <span class="field-error" id="errLoginPassword">Vui lòng nhập mật khẩu.</span>
                                </div>
                                <div class="auth-forgot"><a onclick="openForgotPanel()" href="#">Quên mật khẩu?</a>
                                </div>
                                <button type="submit" class="btn-auth-submit">Đăng nhập</button>
                            </form>
                            <p class="auth-switch">Chưa có tài khoản? <button onclick="switchAuthTab('register')">Đăng
                                    ký ngay</button></p>
                        </div>

                        <%-- REGISTER PANEL --%>
                            <div class="auth-panel" id="panelRegister">
                                <form action="${pageContext.request.contextPath}/auth/register" method="post"
                                    onsubmit="return validateRegister()">
                                    <input type="hidden" name="redirectTo"
                                        value="${not empty pageContext.request.getAttribute('javax.servlet.forward.request_uri') ? pageContext.request.getAttribute('javax.servlet.forward.request_uri') : '/'}${not empty pageContext.request.queryString ? '?'.concat(pageContext.request.queryString) : ''}">
                                    <div class="auth-field">
                                        <label class="auth-label" for="regUsername">Tên đăng nhập<span
                                                class="req">*</span></label>
                                        <input class="auth-input" type="text" id="regUsername" name="username"
                                            placeholder="VD: nguyenvan123" autocomplete="username"
                                            value="${not empty regFormUsername ? regFormUsername : ''}">
                                        <span class="field-error" id="errRegUsername">Vui lòng nhập tên đăng nhập (ít
                                            nhất 3 ký tự).</span>
                                        <span class="field-error" id="errRegUsernameServer"></span>
                                    </div>
                                    <div class="auth-field">
                                        <label class="auth-label" for="regEmail">Email<span class="req">*</span></label>
                                        <input class="auth-input" type="email" id="regEmail" name="email"
                                            placeholder="VD: name@email.com" autocomplete="email"
                                            value="${not empty regFormEmail ? regFormEmail : ''}">
                                        <span class="field-error" id="errRegEmail">Email không hợp lệ.</span>
                                        <span class="field-error" id="errRegEmailServer"></span>
                                    </div>
                                    <div class="auth-field">
                                        <label class="auth-label" for="regFullName">Họ và tên</label>
                                        <input class="auth-input" type="text" id="regFullName" name="fullName"
                                            placeholder="Nguyễn Văn A" autocomplete="name"
                                            value="${not empty regFormFullName ? regFormFullName : ''}">
                                    </div>
                                    <div class="auth-field">
                                        <label class="auth-label" for="regPhone">Số điện thoại</label>
                                        <input class="auth-input" type="tel" id="regPhone" name="phoneNum"
                                            placeholder="VD: 0901234567" autocomplete="tel"
                                            value="${not empty regFormPhone ? regFormPhone : ''}">
                                        <span class="field-error" id="errRegPhone">Số điện thoại không hợp lệ (VD:
                                            0901234567).</span>
                                        <span class="field-error" id="errRegPhoneServer"></span>
                                    </div>
                                    <div class="auth-field">
                                        <label class="auth-label" for="regPassword">Mật khẩu<span
                                                class="req">*</span></label>
                                        <div class="pw-wrap">
                                            <input class="auth-input" type="password" id="regPassword" name="password"
                                                placeholder="Ít nhất 6 ký tự" autocomplete="new-password"
                                                style="padding-right:40px">
                                            <button type="button" class="pw-toggle"
                                                onclick="togglePw('regPassword',this)">
                                                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                                    stroke-width="2" stroke-linecap="round" class="eye-icon">
                                                    <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z" />
                                                    <circle cx="12" cy="12" r="3" />
                                                </svg>
                                            </button>
                                        </div>
                                        <span class="field-error" id="errRegPassword">Mật khẩu phải có ít nhất 6 ký
                                            tự.</span>
                                    </div>
                                    <div class="auth-field">
                                        <label class="auth-label" for="regConfirmPassword">Xác nhận mật khẩu<span
                                                class="req">*</span></label>
                                        <div class="pw-wrap">
                                            <input class="auth-input" type="password" id="regConfirmPassword"
                                                placeholder="Nhập lại mật khẩu" autocomplete="new-password"
                                                style="padding-right:40px">
                                            <button type="button" class="pw-toggle"
                                                onclick="togglePw('regConfirmPassword',this)">
                                                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                                    stroke-width="2" stroke-linecap="round" class="eye-icon">
                                                    <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z" />
                                                    <circle cx="12" cy="12" r="3" />
                                                </svg>
                                            </button>
                                        </div>
                                        <span class="field-error" id="errRegConfirm">Mật khẩu xác nhận không
                                            khớp.</span>
                                    </div>
                                    <button type="submit" class="btn-auth-submit">Tạo tài khoản</button>
                                </form>
                                <p class="auth-switch">Đã có tài khoản? <button onclick="switchAuthTab('login')">Đăng
                                        nhập</button></p>
                            </div>

                            <%-- FORGOT PASSWORD PANEL --%>
                                <div class="auth-panel" id="panelForgot">
                                    <button type="button" class="auth-back" onclick="switchAuthTab('login')">
                                        <svg width="14" height="14" viewBox="0 0 24 24" fill="none"
                                            stroke="currentColor" stroke-width="2" stroke-linecap="round">
                                            <polyline points="15 18 9 12 15 6" />
                                        </svg>
                                        Quay lại đăng nhập
                                    </button>
                                    <h3 style="margin:0 0 4px;font-size:1rem;font-weight:700;color:#1a1a1a">Quên mật
                                        khẩu?</h3>
                                    <p class="forgot-hint">Nhập email đã đăng ký. Chúng tôi sẽ gửi mật khẩu tạm thời về
                                        địa chỉ đó.</p>
                                    <form action="${pageContext.request.contextPath}/auth/forgot-password" method="post"
                                        onsubmit="return validateForgot()">
                                        <input type="hidden" name="redirectTo"
                                            value="${not empty pageContext.request.getAttribute('javax.servlet.forward.request_uri') ? pageContext.request.getAttribute('javax.servlet.forward.request_uri') : '/'}${not empty pageContext.request.queryString ? '?'.concat(pageContext.request.queryString) : ''}">
                                        <div class="auth-field">
                                            <label class="auth-label" for="forgotEmail">Email đã đăng ký<span
                                                    class="req">*</span></label>
                                            <input class="auth-input" type="email" id="forgotEmail" name="email"
                                                placeholder="VD: name@email.com" autocomplete="email">
                                            <span class="field-error" id="errForgotEmail">Vui lòng nhập email hợp
                                                lệ.</span>
                                        </div>
                                        <button type="submit" class="btn-auth-submit" style="margin-top:8px">
                                            <svg width="16" height="16" viewBox="0 0 24 24" fill="none"
                                                stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                                style="vertical-align:middle;margin-right:6px">
                                                <rect x="3" y="3" width="18" height="18" rx="2" />
                                                <polyline points="3 9 12 15 21 9" />
                                            </svg>
                                            Gửi mật khẩu tạm thời
                                        </button>
                                    </form>
                                </div>
                </div>
            </div>

            <script>
                window._activeTab = '${_openTab}';
            </script>
            <script src="${pageContext.request.contextPath}/js/auth-modal.js"></script>
            <script>
                (function () {
                    var hasErr = '${not empty authError}' === 'true';
                    var hasSuc = '${not empty authSuccess}' === 'true';
                    var errField = '${authErrorField}';
                    var errMsg = '${authError}';
                    if (hasErr || hasSuc) {
                        openAuthModal('${_openTab}');
                        // Highlight the specific field that caused a server-side error
                        if (errField && errField !== '') {
                            var fieldServerErrMap = {
                                'regUsername': { 'inputId': 'regUsername', 'spanId': 'errRegUsernameServer' },
                                'regEmail': { 'inputId': 'regEmail', 'spanId': 'errRegEmailServer' },
                                'regPhone': { 'inputId': 'regPhone', 'spanId': 'errRegPhoneServer' }
                            };
                            var m = fieldServerErrMap[errField];
                            if (m) {
                                var inp = document.getElementById(m.inputId);
                                var sp = document.getElementById(m.spanId);
                                if (inp) inp.classList.add('error');
                                if (sp) { sp.textContent = errMsg; sp.classList.add('show'); }
                            }
                        }
                    }
                })();
            </script>