package Filter;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Set;

/**
 * AdminAuthFilter — hai nhiệm vụ:
 *
 * 1. Chặn truy cập trực tiếp tới file .jsp qua URL
 * (ví dụ: /Assignment/admin_books.jsp → 403)
 * Ngoại lệ: admin_login.jsp
 *
 * 2. Bảo vệ tất cả URL /admin/** yêu cầu session đăng nhập.
 * Ngoại lệ: /admin/login
 */
@WebFilter(urlPatterns = { "*.jsp", "/admin/*" })
public class AdminAuthFilter implements Filter {

    private static final String SESSION_ADMIN = "adminUser";

    /** Các file JSP được phép truy cập trực tiếp qua URL */
    private static final Set<String> ALLOWED_JSP = new HashSet<>(Arrays.asList(
            "/admin_login.jsp",
            "/error.jsp"));

    /** Các URL /admin/ không cần đăng nhập */
    private static final Set<String> PUBLIC_ADMIN_PATHS = new HashSet<>(Arrays.asList(
            "/admin/login"));

    @Override
    public void doFilter(ServletRequest servletRequest, ServletResponse servletResponse,
            FilterChain chain) throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) servletRequest;
        HttpServletResponse resp = (HttpServletResponse) servletResponse;

        String contextPath = req.getContextPath(); // e.g. "/Assignment"
        String requestUri = req.getRequestURI(); // full URI
        String path = requestUri.substring(contextPath.length()); // path sau context

        // ── Chặn truy cập JSP trực tiếp ──────────────────────────────────────
        if (path.endsWith(".jsp")) {
            if (ALLOWED_JSP.contains(path)) {
                chain.doFilter(req, resp); // được phép
            } else {
                resp.sendError(HttpServletResponse.SC_FORBIDDEN,
                        "Truy cập trực tiếp vào JSP không được phép.");
            }
            return;
        }

        // ── Bảo vệ /admin/* ──────────────────────────────────────────────────
        if (path.startsWith("/admin/") || path.equals("/admin")) {
            // Bỏ qua login page và static resources trong /admin
            String normalized = path.replaceAll("/+$", ""); // bỏ trailing slash
            if (PUBLIC_ADMIN_PATHS.contains(normalized)) {
                chain.doFilter(req, resp);
                return;
            }
            // Kiểm tra session
            HttpSession session = req.getSession(false);
            if (session == null || session.getAttribute(SESSION_ADMIN) == null) {
                // Redirect về trang login, giữ lại URL gốc để redirect sau đăng nhập
                String loginUrl = contextPath + "/admin/login";
                resp.sendRedirect(loginUrl);
                return;
            }
        }

        chain.doFilter(req, resp);
    }

    @Override
    public void init(FilterConfig cfg) {
    }

    @Override
    public void destroy() {
    }
}
