package Controller;

import Utils.PasswordUtil;
import dal.OrderDAO;
import dal.UserDAO;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import ViewModel.OrderDetailViewModel;
import ViewModel.OrderViewModel;
import ViewModel.UserViewModel;
import jakarta.servlet.http.HttpSession;
import java.util.List;

@Controller
@RequestMapping("/account")
public class ProfileController {

    /* ===== GET /account ===== */
    @GetMapping
    public String profile(
            @RequestParam(name = "tab", defaultValue = "info") String tab,
            HttpSession session,
            Model model) {

        UserViewModel sessionUser = (UserViewModel) session.getAttribute("user");
        if (sessionUser == null)
            return "redirect:/";

        UserDAO userDAO = new UserDAO();
        UserViewModel fresh = userDAO.getUserById(sessionUser.getId());
        if (fresh == null)
            return "redirect:/";

        model.addAttribute("profileUser", fresh);
        model.addAttribute("activeTab", tab);

        if ("orders".equals(tab)) {
            OrderDAO orderDAO = new OrderDAO();
            List<OrderViewModel> orders = orderDAO.getOrdersByUserId(fresh.getId());
            model.addAttribute("orders", orders);

            // Stats
            long total = orders.size();
            long delivering = orders.stream().filter(o -> "DELIVERING".equals(o.getStatus())).count();
            long processing = orders.stream()
                    .filter(o -> "CONFIRMED".equals(o.getStatus()) || "PROCESSING".equals(o.getStatus())).count();
            long delivered = orders.stream().filter(o -> "DELIVERED".equals(o.getStatus())).count();
            model.addAttribute("orderTotal", total);
            model.addAttribute("orderDelivering", delivering);
            model.addAttribute("orderProcessing", processing);
            model.addAttribute("orderDelivered", delivered);
        }

        return "profile";
    }

    /* ===== POST /account/update-info ===== */
    @PostMapping("/update-info")
    public String updateInfo(
            @RequestParam("fullName") String fullName,
            @RequestParam("email") String email,
            @RequestParam(name = "phoneNum", defaultValue = "") String phoneNum,
            HttpSession session,
            RedirectAttributes ra) {

        UserViewModel u = (UserViewModel) session.getAttribute("user");
        if (u == null)
            return "redirect:/";

        if (fullName.isBlank() || email.isBlank()) {
            ra.addFlashAttribute("profileError", "Vui lòng điền đầy đủ thông tin bắt buộc.");
            return "redirect:/account?tab=info";
        }
        if (!email.matches("^[\\w.%+\\-]+@[\\w.\\-]+\\.[a-zA-Z]{2,}$")) {
            ra.addFlashAttribute("profileError", "Email không hợp lệ.");
            return "redirect:/account?tab=info";
        }
        if (!phoneNum.isBlank() && !phoneNum.matches("^(0|\\+84)[0-9]{8,10}$")) {
            ra.addFlashAttribute("profileError", "Số điện thoại không hợp lệ.");
            return "redirect:/account?tab=info";
        }

        UserDAO dao = new UserDAO();
        if (dao.isEmailTakenByOther(email.trim(), u.getId())) {
            ra.addFlashAttribute("profileError", "Email này đã được sử dụng bởi tài khoản khác.");
            return "redirect:/account?tab=info";
        }
        if (dao.isPhoneNumTakenByOther(phoneNum.trim(), u.getId())) {
            ra.addFlashAttribute("profileError", "Số điện thoại này đã được sử dụng bởi tài khoản khác.");
            return "redirect:/account?tab=info";
        }

        boolean ok = dao.updateInfo(u.getId(), fullName.trim(), email.trim(), phoneNum.trim());
        if (ok) {
            // Refresh session user
            UserViewModel fresh = dao.getUserById(u.getId());
            if (fresh != null)
                session.setAttribute("user", fresh);
            ra.addFlashAttribute("profileSuccess", "Cập nhật thông tin thành công.");
        } else {
            ra.addFlashAttribute("profileError", "Có lỗi xảy ra. Vui lòng thử lại.");
        }
        return "redirect:/account?tab=info";
    }

    /* ===== POST /account/change-password ===== */
    @PostMapping("/change-password")
    public String changePassword(
            @RequestParam("currentPassword") String currentPassword,
            @RequestParam("newPassword") String newPassword,
            @RequestParam("confirmPassword") String confirmPassword,
            HttpSession session,
            RedirectAttributes ra) {

        UserViewModel u = (UserViewModel) session.getAttribute("user");
        if (u == null)
            return "redirect:/";

        if (newPassword.length() < 6) {
            ra.addFlashAttribute("pwError", "Mật khẩu mới phải có ít nhất 6 ký tự.");
            return "redirect:/account?tab=password";
        }
        if (!newPassword.equals(confirmPassword)) {
            ra.addFlashAttribute("pwError", "Mật khẩu xác nhận không khớp.");
            return "redirect:/account?tab=password";
        }

        // Verify current password
        UserDAO dao = new UserDAO();
        UserViewModel check = dao.authenticate(u.getUsername(), currentPassword);
        if (check == null) {
            ra.addFlashAttribute("pwError", "Mật khẩu hiện tại không đúng.");
            return "redirect:/account?tab=password";
        }

        boolean ok = dao.changePassword(u.getId(), PasswordUtil.hash(newPassword));
        if (ok) {
            ra.addFlashAttribute("pwSuccess", "Đổi mật khẩu thành công.");
        } else {
            ra.addFlashAttribute("pwError", "Có lỗi xảy ra. Vui lòng thử lại.");
        }
        return "redirect:/account?tab=password";
    }

    /* ===== GET /account/order-detail (AJAX — returns HTML fragment) ===== */
    @GetMapping("/order-detail")
    public String orderDetailFragment(
            @RequestParam("id") int orderId,
            HttpSession session,
            Model model) {

        UserViewModel u = (UserViewModel) session.getAttribute("user");
        if (u == null)
            return "redirect:/";

        OrderDAO dao = new OrderDAO();
        OrderDetailViewModel detail = dao.getOrderDetailForUser(orderId, u.getId());
        if (detail == null) {
            model.addAttribute("errorMsg", "Không tìm thấy đơn hàng.");
            return "order_detail_fragment";
        }
        model.addAttribute("detail", detail);
        return "order_detail_fragment";
    }

    /* ===== POST /account/cancel-order ===== */
    @PostMapping("/cancel-order")
    public String cancelOrder(
            @RequestParam("orderId") int orderId,
            HttpSession session,
            RedirectAttributes ra) {

        UserViewModel u = (UserViewModel) session.getAttribute("user");
        if (u == null)
            return "redirect:/";

        OrderDAO dao = new OrderDAO();
        boolean ok = dao.cancelOrder(orderId, u.getId());
        if (ok) {
            ra.addFlashAttribute("orderSuccess", "Đã hủy đơn hàng #DH" + String.format("%03d", orderId) + ".");
        } else {
            ra.addFlashAttribute("orderError", "Không thể hủy đơn hàng này.");
        }
        return "redirect:/account?tab=orders";
    }
}
