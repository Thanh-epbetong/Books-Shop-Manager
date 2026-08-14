<%@page contentType="text/html" pageEncoding="UTF-8" isErrorPage="true" %>
<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Lỗi | Sách Lane</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/error.css">
    <% 
        // Lấy thông tin lỗi từ request attributes
        Integer statusCode = (Integer) request.getAttribute("jakarta.servlet.error.status_code"); 
        String errorMsg = (String) request.getAttribute("jakarta.servlet.error.message"); 
        String requestUri = (String) request.getAttribute("jakarta.servlet.error.request_uri"); 
        Throwable throwable = (Throwable) request.getAttribute("jakarta.servlet.error.exception"); 
        
        if (statusCode == null) statusCode = 500; 
        if (requestUri == null) requestUri = request.getRequestURI(); 
        
        if (errorMsg == null || errorMsg.isEmpty()) { 
            if (statusCode == 404) errorMsg = "Trang bạn tìm không tồn tại."; 
            else if (statusCode == 403) errorMsg = "Bạn không có quyền truy cập trang này."; 
            else if (statusCode == 405) errorMsg = "Phương thức HTTP không được hỗ trợ."; 
            else errorMsg = "Đã xảy ra lỗi không mong muốn."; 
        } 
        
        String icon, color, title; 
        if (statusCode == 404) { icon = "🔍"; color = "#f97316"; title = "Không tìm thấy trang"; }
        else if (statusCode == 403) { icon = "🚫"; color = "#dc2626"; title = "Không có quyền truy cập"; } 
        else { icon = "⚠️"; color = "#7b1f35"; title = "Lỗi hệ thống"; } 
    %>
</head>

<body>
    <div class="card">
        <div class="emoji">
            <%=icon%>
        </div>
        <div class="code" style="color: <%=color%>;">
            <%=statusCode%>
        </div>
        <div class="title">
            <%=title%>
        </div>
        <p class="msg">
            <%=errorMsg%>
        </p>
        <% if (requestUri != null && !requestUri.isEmpty()) { %>
            <span class="uri"><%=requestUri%></span>
        <% } %>

        <br>
        <a class="btn-home" href="<%=request.getContextPath()%>/">
            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor"
                stroke-width="2.5" stroke-linecap="round">
                <path d="M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z" />
                <polyline points="9 22 9 12 15 12 15 22" />
            </svg>
            Về trang chủ
        </a>

        <% if (throwable != null) { %>
            <div class="divider"></div>
            <span class="detail-toggle" onclick="document.getElementById('errDetail').style.display='block';this.style.display='none'">
                ▾ Xem chi tiết lỗi (developer)
            </span>
            <div class="detail" id="errDetail">
                <strong style="font-size:.8rem;color:#991b1b">
                    <%=throwable.getClass().getName()%>
                </strong>
                <pre><%
                    java.io.StringWriter sw = new java.io.StringWriter();
                    throwable.printStackTrace(new java.io.PrintWriter(sw));
                    String trace = sw.toString()
                            .replace("&","&amp;").replace("<","&lt;").replace(">","&gt;")
                            .replace("\n","<br>").replace("\t","&nbsp;&nbsp;");
                    out.print(trace);
                %></pre>
            </div>
        <% } %>
    </div>
</body>

</html>