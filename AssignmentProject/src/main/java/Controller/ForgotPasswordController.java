package Controller;

import Utils.EmailService;
import dal.UserDAO;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import ViewModel.UserViewModel;
import jakarta.servlet.http.HttpServletRequest;
import java.security.SecureRandom;

@Controller
@RequestMapping("/auth")
public class ForgotPasswordController {

    private static final String CHARS = "ABCDEFGHJKLMNPQRSTUVWXYZabcdefghjkmnpqrstuvwxyz23456789";
    private static final int TEMP_PW_LENGTH = 10;

    /**
     * POST /auth/forgot-password
     * Nhận email, tạo mật khẩu tạm thời, lưu DB, gửi email.
     * Luôn redirect về trang gốc kèm flash message (không tiết lộ email có tồn tại
     * hay không).
     */
    @PostMapping("/forgot-password")
    public String forgotPassword(
            @RequestParam("email") String email,
            @RequestParam(name = "redirectTo", defaultValue = "/") String redirectTo,
            HttpServletRequest req,
            RedirectAttributes ra) {

        // Validate format
        if (email == null || email.isBlank() ||
                !email.trim().matches("^[\\w.%+\\-]+@[\\w.\\-]+\\.[a-zA-Z]{2,}$")) {
            ra.addFlashAttribute("authError", "Email không hợp lệ.");
            ra.addFlashAttribute("openModal", "forgot");
            return "redirect:" + safePath(redirectTo, req);
        }

        UserDAO dao = new UserDAO();
        UserViewModel user = dao.getUserByEmail(email.trim());

        if (user != null) {
            // Tạo mật khẩu tạm thời ngẫu nhiên
            String tempPw = generateTempPassword();

            // Lưu vào DB (sẽ được hash bên trong resetPasswordByEmail)
            boolean saved = dao.resetPasswordByEmail(user.getId(), tempPw);

            if (saved) {
                // Gửi email
                String subject = "[Sách Lane] Mật khẩu tạm thời của bạn";
                String body = EmailService.buildForgotPasswordBody(
                        user.getFullName() != null ? user.getFullName() : user.getUsername(),
                        tempPw);
                boolean sent = EmailService.sendHtml(user.getEmail(), subject, body);

                if (!sent) {
                    // Gửi mail thất bại: rollback không cần thiết vì user vẫn dùng được mật khẩu
                    // mới
                    // nhưng cần báo lỗi UI
                    ra.addFlashAttribute("authError",
                            "Không thể gửi email. Vui lòng thử lại sau.");
                    ra.addFlashAttribute("openModal", "forgot");
                    return "redirect:" + safePath(redirectTo, req);
                }
            } else {
                ra.addFlashAttribute("authError", "Có lỗi xảy ra. Vui lòng thử lại.");
                ra.addFlashAttribute("openModal", "forgot");
                return "redirect:" + safePath(redirectTo, req);
            }
        }
        // Dù email có tồn tại hay không đều trả về cùng thông báo thành công
        // (tránh lộ thông tin tài khoản)
        ra.addFlashAttribute("authSuccess",
                "Nếu email này đã được đăng ký, mật khẩu tạm thời sẽ được gửi trong vài giây.");
        ra.addFlashAttribute("openModal", "forgot");
        return "redirect:" + safePath(redirectTo, req);
    }

    // ── Helpers ──────────────────────────────────────────────────────────────

    private String generateTempPassword() {
        SecureRandom rng = new SecureRandom();
        StringBuilder sb = new StringBuilder(TEMP_PW_LENGTH);
        for (int i = 0; i < TEMP_PW_LENGTH; i++) {
            sb.append(CHARS.charAt(rng.nextInt(CHARS.length())));
        }
        return sb.toString();
    }

    private String safePath(String redirectTo, HttpServletRequest req) {
        if (redirectTo == null || redirectTo.isBlank())
            return "/";
        String ctx = req.getContextPath();
        if (!ctx.isBlank() && redirectTo.startsWith(ctx)) {
            redirectTo = redirectTo.substring(ctx.length());
        }
        if (redirectTo.isBlank() || redirectTo.endsWith(".jsp"))
            return "/";
        return redirectTo;
    }
}
