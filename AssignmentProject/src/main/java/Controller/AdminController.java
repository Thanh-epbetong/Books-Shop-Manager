package Controller;

import dal.BookDAO;
import dal.OrderDAO;
import dal.UserDAO;
import ViewModel.UserViewModel;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

import java.util.Arrays;
import java.util.List;
import java.util.stream.Collectors;

@Controller
@RequestMapping("/admin")
public class AdminController {

    private static final String SESSION_ADMIN = "adminUser";

    // -------- GET /admin/login --------
    @GetMapping("/login")
    public String showLoginPage(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session != null && session.getAttribute(SESSION_ADMIN) != null)
            return "redirect:/admin/dashboard";
        return "admin_login";
    }

    // -------- POST /admin/login --------
    @PostMapping("/login")
    public String handleLogin(
            @RequestParam("username") String username,
            @RequestParam("password") String password,
            HttpServletRequest request,
            Model model) {

        String trimmedUsername = username == null ? "" : username.trim();

        UserDAO dao = new UserDAO();
        UserViewModel user = dao.authenticate(trimmedUsername, password);

        if (user == null) {
            model.addAttribute("errorMessage", "Tên đăng nhập hoặc mật khẩu không đúng!");
            return "admin_login";
        }
        if (!"ADMIN".equals(user.getRole())) {
            model.addAttribute("errorMessage", "Tài khoản này không có quyền truy cập trang Admin!");
            return "admin_login";
        }
        if (!user.isActive()) {
            model.addAttribute("errorMessage", "Tài khoản đã bị khóa. Vui lòng liên hệ quản trị viên!");
            return "admin_login";
        }

        HttpSession oldSession = request.getSession(false);
        if (oldSession != null) oldSession.invalidate();
        HttpSession session = request.getSession(true);
        session.setAttribute(SESSION_ADMIN, user);
        session.setMaxInactiveInterval(30 * 60);

        return "redirect:/admin/dashboard";
    }

    // -------- GET /admin/logout --------
    @GetMapping("/logout")
    public String logout(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session != null) session.invalidate();
        return "redirect:/admin/login";
    }

    // -------- GET /admin/dashboard --------
    @GetMapping("/dashboard")
    public String showDashboard(HttpServletRequest request, Model model) {
        if (!isLoggedIn(request))
            return "redirect:/admin/login";

        OrderDAO orderDAO = new OrderDAO();
        UserDAO userDAO = new UserDAO();
        BookDAO bookDAO = new BookDAO();

        // Stat cards
        double totalRevenue = orderDAO.getTotalRevenue();
        int totalOrders = orderDAO.countAllOrders();
        int pendingOrders = orderDAO.countByStatus("PENDING");
        int totalUsers = userDAO.getTotalCount(null, null);
        int totalBooks = bookDAO.getTotalCount(null);

        // Pill cards
        int shippingOrders = orderDAO.countByStatus("SHIPPING");
        int packingOrders  = orderDAO.countByStatus("PACKING");
        int confirmedOrders = orderDAO.countByStatus("CONFIRMED");

        // Recent orders table
        var recentOrders = orderDAO.getRecentOrders(5);

        // Bar chart – monthly revenue (12 months, current year)
        double[] monthly = orderDAO.getMonthlyRevenue();
        String monthlyJson = Arrays.stream(monthly)
                .mapToObj(v -> String.format("%.0f", v))
                .collect(Collectors.joining(",", "[", "]"));

        // Donut chart – category sales
        List<String[]> catSales = orderDAO.getCategorySales();
        String catLabels = catSales.stream()
                .map(r -> "\"" + r[0].replace("\"", "") + "\"")
                .collect(Collectors.joining(",", "[", "]"));
        String catData = catSales.stream()
                .map(r -> r[1])
                .collect(Collectors.joining(",", "[", "]"));
        int catTotal = catSales.stream().mapToInt(r -> Integer.parseInt(r[1])).sum();

        // Format totalRevenue for display
        String totalRevenueDisplay;
        if (totalRevenue >= 1_000_000_000)
            totalRevenueDisplay = String.format("%.1fB đ", totalRevenue / 1_000_000_000);
        else if (totalRevenue >= 1_000_000)
            totalRevenueDisplay = String.format("%.1fM đ", totalRevenue / 1_000_000);
        else
            totalRevenueDisplay = String.format("%,.0f đ", totalRevenue).replace(",", ".");

        model.addAttribute("totalRevenue", totalRevenueDisplay);
        model.addAttribute("totalOrders", totalOrders);
        model.addAttribute("pendingOrders", pendingOrders);
        model.addAttribute("totalUsers", totalUsers);
        model.addAttribute("totalBooks", totalBooks);
        model.addAttribute("shippingOrders", shippingOrders);
        model.addAttribute("packingOrders", packingOrders);
        model.addAttribute("confirmedOrders", confirmedOrders);
        model.addAttribute("recentOrders", recentOrders);
        model.addAttribute("monthlyRevenueJson", monthlyJson);
        model.addAttribute("catLabels", catLabels);
        model.addAttribute("catData", catData);
        model.addAttribute("catTotal", catTotal);
        model.addAttribute("catSales", catSales);

        return "admin_dashboard";
    }

    // -------- Shared helper --------
    public static boolean isLoggedIn(HttpServletRequest request) {
        HttpSession s = request.getSession(false);
        return s != null && s.getAttribute(SESSION_ADMIN) != null;
    }
}
