package Controller;

import dal.UserDAO;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import ViewModel.UserViewModel;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

@Controller
public class AuthController {

    /**
     * Strip the servlet context path from the redirectTo value so Spring MVC
     * doesn't prepend it a second time (which causes double-context-path 403).
     * Also rejects direct JSP paths (e.g. /home.jsp) to avoid 403.
     * Falls back to "/" if the result is blank or a raw JSP path.
     */
    private String safePath(String redirectTo, HttpServletRequest req) {
        if (redirectTo == null || redirectTo.isBlank())
            return "/";
        String ctx = req.getContextPath(); // e.g. "/AssignmentProject"
        if (!ctx.isBlank() && redirectTo.startsWith(ctx)) {
            redirectTo = redirectTo.substring(ctx.length());
        }
        // Reject raw JSP file paths – always redirect through the controller
        if (redirectTo.isBlank() || redirectTo.endsWith(".jsp"))
            return "/";
        return redirectTo;
    }

    /* ====== POST /auth/login ====== */
    @PostMapping("/auth/login")
    public String login(
            @RequestParam("username") String username,
            @RequestParam("password") String password,
            @RequestParam(name = "redirectTo", defaultValue = "/") String redirectTo,
            HttpSession session,
            HttpServletRequest req,
            RedirectAttributes ra) {

        String path = safePath(redirectTo, req);

        if (username == null || username.isBlank() || password == null || password.isBlank()) {
            ra.addFlashAttribute("authError", "Vui lòng nhập đầy đủ thông tin.");
            ra.addFlashAttribute("openModal", "login");
            return "redirect:" + path;
        }

        UserDAO dao = new UserDAO();
        UserViewModel user = dao.authenticate(username.trim(), password);

        if (user == null) {
            ra.addFlashAttribute("authError", "Tên đăng nhập hoặc mật khẩu không đúng.");
            ra.addFlashAttribute("openModal", "login");
            return "redirect:" + path;
        }

        if (!user.isActive()) {
            ra.addFlashAttribute("authError", "Tài khoản của bạn đã bị khóa. Vui lòng liên hệ hỗ trợ.");
            ra.addFlashAttribute("openModal", "login");
            return "redirect:" + path;
        }

        session.setAttribute("user", user);
        return "redirect:" + path;
    }

    /* ====== POST /auth/register ====== */
    @PostMapping("/auth/register")
    public String register(
            @RequestParam("username") String username,
            @RequestParam("password") String password,
            @RequestParam("email") String email,
            @RequestParam(name = "fullName", defaultValue = "") String fullName,
            @RequestParam(name = "phoneNum", defaultValue = "") String phoneNum,
            @RequestParam(name = "redirectTo", defaultValue = "/") String redirectTo,
            HttpServletRequest req,
            RedirectAttributes ra) {

        String path = safePath(redirectTo, req);

        // --- Server-side validation ---
        if (username.isBlank() || password.isBlank() || email.isBlank()) {
            ra.addFlashAttribute("authError", "Vui lòng điền đầy đủ các trường bắt buộc.");
            ra.addFlashAttribute("openModal", "register");
            saveFormValues(ra, username, email, fullName, phoneNum);
            return "redirect:" + path;
        }

        if (!email.matches("^[\\w.%+\\-]+@[\\w.\\-]+\\.[a-zA-Z]{2,}$")) {
            ra.addFlashAttribute("authError", "Email không hợp lệ.");
            ra.addFlashAttribute("openModal", "register");
            saveFormValues(ra, username, email, fullName, phoneNum);
            return "redirect:" + path;
        }

        if (!phoneNum.isBlank() && !phoneNum.matches("^(0|\\+84)[0-9]{8,10}$")) {
            ra.addFlashAttribute("authError", "Số điện thoại không hợp lệ (VD: 0901234567).");
            ra.addFlashAttribute("openModal", "register");
            saveFormValues(ra, username, email, fullName, phoneNum);
            return "redirect:" + path;
        }

        if (password.length() < 6) {
            ra.addFlashAttribute("authError", "Mật khẩu phải có ít nhất 6 ký tự.");
            ra.addFlashAttribute("openModal", "register");
            saveFormValues(ra, username, email, fullName, phoneNum);
            return "redirect:" + path;
        }

        UserDAO dao = new UserDAO();

        // --- Uniqueness checks (per-field so we can highlight the right input) ---
        if (dao.isUsernameTaken(username.trim())) {
            ra.addFlashAttribute("authError", "Tên đăng nhập này đã được sử dụng.");
            ra.addFlashAttribute("authErrorField", "regUsername");
            ra.addFlashAttribute("openModal", "register");
            saveFormValues(ra, username, email, fullName, phoneNum);
            return "redirect:" + path;
        }

        if (dao.isEmailTaken(email.trim())) {
            ra.addFlashAttribute("authError", "Email này đã được đăng ký.");
            ra.addFlashAttribute("authErrorField", "regEmail");
            ra.addFlashAttribute("openModal", "register");
            saveFormValues(ra, username, email, fullName, phoneNum);
            return "redirect:" + path;
        }

        if (!phoneNum.isBlank() && dao.isPhoneNumTaken(phoneNum.trim())) {
            ra.addFlashAttribute("authError", "Số điện thoại này đã được đăng ký.");
            ra.addFlashAttribute("authErrorField", "regPhone");
            ra.addFlashAttribute("openModal", "register");
            saveFormValues(ra, username, email, fullName, phoneNum);
            return "redirect:" + path;
        }

        boolean ok = dao.addUser(username.trim(), password, email.trim(),
                fullName.trim(), phoneNum.trim(), "CUSTOMER");
        if (!ok) {
            ra.addFlashAttribute("authError", "Đăng ký thất bại. Vui lòng thử lại.");
            ra.addFlashAttribute("openModal", "register");
            return "redirect:" + path;
        }

        // Đăng ký thành công → mở tab login để user tự đăng nhập
        ra.addFlashAttribute("authSuccess", "Tạo tài khoản thành công! Vui lòng đăng nhập.");
        ra.addFlashAttribute("openModal", "login");
        return "redirect:" + path;
    }

    /* ====== POST /auth/logout ====== */
    @PostMapping("/auth/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/";
    }

    /** Lưu các field (trừ password) vào flash để form tự điền lại khi có lỗi */
    private void saveFormValues(RedirectAttributes ra,
            String username, String email,
            String fullName, String phoneNum) {
        ra.addFlashAttribute("regFormUsername", username);
        ra.addFlashAttribute("regFormEmail", email);
        ra.addFlashAttribute("regFormFullName", fullName);
        ra.addFlashAttribute("regFormPhone", phoneNum);
    }
}
