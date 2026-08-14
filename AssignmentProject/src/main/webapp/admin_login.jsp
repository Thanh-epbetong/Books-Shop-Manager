<%-- File : admin_login.jsp Desc : Trang đăng nhập admin - Sách Lane --%>
    <%@page contentType="text/html" pageEncoding="UTF-8" %>
        <!DOCTYPE html>
        <html lang="vi">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Đăng nhập | Sách Lane Admin</title>
            <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap"
                rel="stylesheet">
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin-login.css">
        </head>

        <body>
            <div class="login-card">

                <!-- Brand header -->
                <div class="brand-header">
                    <div class="brand-icon">
                        <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="white" width="28" height="28">
                            <path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20" />
                            <path fill="none" stroke="white" stroke-width="1.5"
                                d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z" />
                            <line stroke="white" stroke-width="1.5" x1="9" y1="9" x2="16" y2="9" />
                            <line stroke="white" stroke-width="1.5" x1="9" y1="13" x2="14" y2="13" />
                        </svg>
                    </div>
                    <h1 class="brand-title">Sách Lane Admin</h1>
                    <p class="brand-subtitle">Đăng nhập vào trang quản trị</p>
                </div>

                <!-- Error message -->
                <% String errorMsg=(String) request.getAttribute("errorMessage"); if (errorMsg !=null &&
                    !errorMsg.isEmpty()) { %>
                    <div class="alert-error">
                        <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor"
                            stroke-width="2" stroke-linecap="round" style="vertical-align:middle;margin-right:5px">
                            <circle cx="12" cy="12" r="10" />
                            <line x1="12" y1="8" x2="12" y2="12" />
                            <line x1="12" y1="16" x2="12.01" y2="16" />
                        </svg>
                        <%= errorMsg %>
                    </div>
                    <% } %>

                        <!-- Login form -->
                        <form id="loginForm" action="${pageContext.request.contextPath}/admin/login" method="POST">

                            <!-- Username -->
                            <div class="form-group">
                                <label class="form-label" for="username">Tên đăng nhập</label>
                                <input id="username" class="form-input" type="text" name="username"
                                    placeholder="Nhập tên đăng nhập" autocomplete="username" required autofocus />
                            </div>

                            <!-- Password + eye toggle -->
                            <div class="form-group">
                                <label class="form-label" for="password">Mật khẩu</label>
                                <div class="password-wrapper">
                                    <input id="password" class="form-input" type="password" name="password"
                                        placeholder="••••••••" autocomplete="current-password" required />
                                    <button type="button" class="btn-eye" id="btnEye" onclick="togglePassword()"
                                        title="Hiện/ẩn mật khẩu" aria-label="Toggle password">
                                        <!-- Eye icon (mặc định: đang ẩn mật khẩu) -->
                                        <svg id="iconEye" viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                            stroke-width="2" stroke-linecap="round">
                                            <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z" />
                                            <circle cx="12" cy="12" r="3" />
                                        </svg>
                                        <!-- Eye-off icon (khi đang hiện mật khẩu) -->
                                        <svg id="iconEyeOff" viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                            stroke-width="2" stroke-linecap="round" style="display:none">
                                            <path d="M17.94 17.94A10.07 10.07 0 0 1 12 20c-7 0-11-8-11-8
                                     a18.45 18.45 0 0 1 5.06-5.94" />
                                            <path d="M9.9 4.24A9.12 9.12 0 0 1 12 4c7 0 11 8 11 8
                                     a18.5 18.5 0 0 1-2.16 3.19" />
                                            <line x1="1" y1="1" x2="23" y2="23" />
                                        </svg>
                                    </button>
                                </div>
                            </div>

                            <button id="btnLogin" class="btn-login" type="submit">Đăng nhập</button>
                        </form>

            </div>

            <script>
                function togglePassword() {
                    var input = document.getElementById('password');
                    var iconOn = document.getElementById('iconEye');
                    var iconOff = document.getElementById('iconEyeOff');

                    if (input.type === 'password') {
                        input.type = 'text';
                        iconOn.style.display = 'none';
                        iconOff.style.display = 'block';
                    } else {
                        input.type = 'password';
                        iconOn.style.display = 'block';
                        iconOff.style.display = 'none';
                    }
                    // Giữ focus trên input sau khi click
                    input.focus();
                }

                // Trim username trước khi submit (thêm lớp bảo vệ client-side)
                document.getElementById('loginForm').addEventListener('submit', function () {
                    var u = document.getElementById('username');
                    u.value = u.value.trim();
                });
            </script>
        </body>

        </html>