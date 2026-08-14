package Controller;

import dal.CartDAO;
import dal.OrderDAO;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import ViewModel.CartItemViewModel;
import ViewModel.OrderDetailViewModel;
import ViewModel.UserViewModel;
import jakarta.servlet.http.HttpSession;
import java.math.BigDecimal;
import java.util.Arrays;
import java.util.List;

/** Danh sách 63 tỉnh/thành phố Việt Nam sau sáp nhập (2025). */
class Provinces {
    static final List<String> LIST = Arrays.asList(
            "An Giang", "Bà Rịa - Vũng Tàu", "Bắc Giang", "Bắc Kạn", "Bạc Liêu",
            "Bắc Ninh", "Bến Tre", "Bình Định", "Bình Dương", "Bình Phước",
            "Bình Thuận", "Cà Mau", "Cần Thơ", "Cao Bằng", "Đắk Lắk",
            "Đắk Nông", "Điện Biên", "Đồng Nai", "Đồng Tháp", "Gia Lai",
            "Hà Giang", "Hà Nam", "Hà Nội", "Hà Tĩnh", "Hải Dương",
            "Hải Phòng", "Hậu Giang", "Hòa Bình", "Hưng Yên", "Khánh Hòa",
            "Kiên Giang", "Kon Tum", "Lai Châu", "Lâm Đồng", "Lạng Sơn",
            "Lào Cai", "Long An", "Nam Định", "Nghệ An", "Ninh Bình",
            "Ninh Thuận", "Phú Thọ", "Phú Yên", "Quảng Bình", "Quảng Nam",
            "Quảng Ngãi", "Quảng Ninh", "Quảng Trị", "Sóc Trăng", "Sơn La",
            "Tây Ninh", "Thái Bình", "Thái Nguyên", "Thanh Hóa", "Thừa Thiên Huế",
            "Tiền Giang", "TP. Hồ Chí Minh", "Trà Vinh", "Tuyên Quang", "Vĩnh Long",
            "Vĩnh Phúc", "Yên Bái");
}

/**
 * CheckoutController — Xử lý luồng thanh toán 3 bước:
 * Bước 1 GET /checkout → form giao hàng
 * Bước 1 POST /checkout/confirm → validate, lưu session, → bước 2
 * Bước 2 POST /checkout/place → tạo Order + OrderItems, xóa cart → redirect
 * bước 3
 * Bước 3 GET /checkout/success → hiển thị xác nhận đơn hàng
 *
 * Chỉ cho phép user đã đăng nhập.
 */
@Controller
@RequestMapping("/checkout")
public class CheckoutController {

    /* ── GET /checkout ── */
    @GetMapping
    public String checkoutPage(HttpSession session, Model model) {
        UserViewModel user = (UserViewModel) session.getAttribute("user");
        if (user == null)
            return "redirect:/"; // phải đăng nhập

        CartDAO cartDAO = new CartDAO();
        int cartId = cartDAO.getOrCreateCart(user.getId());
        List<CartItemViewModel> items = cartDAO.getCartItems(cartId);

        if (items.isEmpty())
            return "redirect:/cart"; // giỏ trống

        // Tổng tiền
        double subtotal = items.stream()
                .mapToDouble(i -> i.getPrice() * i.getQuantity()).sum();

        model.addAttribute("step", 1);
        model.addAttribute("cartItems", items);
        model.addAttribute("subtotal", subtotal);
        model.addAttribute("user", user);
        model.addAttribute("provinces", Provinces.LIST);
        return "checkout";
    }

    /* ── POST /checkout/confirm ── bước 1 → bước 2 */
    @PostMapping("/confirm")
    public String confirm(
            @RequestParam String fullName,
            @RequestParam String phone,
            @RequestParam String email,
            @RequestParam String city,
            @RequestParam String address,
            @RequestParam(required = false, defaultValue = "") String note,
            HttpSession session,
            Model model) {

        UserViewModel user = (UserViewModel) session.getAttribute("user");
        if (user == null)
            return "redirect:/";

        // --- Validation server-side ---
        boolean valid = true;
        StringBuilder errMsg = new StringBuilder();

        if (fullName == null || fullName.trim().length() < 2) {
            valid = false;
            errMsg.append("Họ tên không hợp lệ. ");
        }
        if (phone == null || !phone.trim().matches("^(0|\\+84)[0-9]{8,10}$")) {
            valid = false;
            errMsg.append("Số điện thoại không hợp lệ. ");
        }
        if (email == null || !email.trim().matches("^[\\w.%+\\-]+@[\\w.\\-]+\\.[a-zA-Z]{2,}$")) {
            valid = false;
            errMsg.append("Email không hợp lệ. ");
        }
        if (city == null || city.trim().isEmpty()) {
            valid = false;
            errMsg.append("Vui lòng chọn tỉnh/thành phố. ");
        }
        if (address == null || address.trim().length() < 5
                || !address.trim().matches("[\\p{L}0-9\\s,/]+")) {
            valid = false;
            errMsg.append("Địa chỉ chỉ được chứa chữ, số, dấu phẩy (,) và dấu gạch chéo (/) và tối thiểu 5 ký tự. ");
        }

        CartDAO cartDAO = new CartDAO();
        int cartId = cartDAO.getOrCreateCart(user.getId());
        List<CartItemViewModel> items = cartDAO.getCartItems(cartId);
        if (items.isEmpty())
            return "redirect:/cart";

        double subtotal = items.stream()
                .mapToDouble(i -> i.getPrice() * i.getQuantity()).sum();

        if (!valid) {
            model.addAttribute("step", 1);
            model.addAttribute("cartItems", items);
            model.addAttribute("subtotal", subtotal);
            model.addAttribute("user", user);
            model.addAttribute("provinces", Provinces.LIST);
            model.addAttribute("errorMsg", errMsg.toString().trim());
            // Giữ lại giá trị đã nhập
            model.addAttribute("fFullName", fullName);
            model.addAttribute("fPhone", phone);
            model.addAttribute("fEmail", email);
            model.addAttribute("fCity", city);
            model.addAttribute("fAddress", address);
            model.addAttribute("fNote", note);
            return "checkout";
        }

        // Lưu thông tin giao hàng vào session
        session.setAttribute("checkout_fullName", fullName.trim());
        session.setAttribute("checkout_phone", phone.trim());
        session.setAttribute("checkout_email", email.trim());
        session.setAttribute("checkout_city", city.trim());
        session.setAttribute("checkout_address", address.trim());
        session.setAttribute("checkout_note", note.trim());
        // Địa chỉ đầy đủ: "địa chỉ chi tiết, thành phố"
        String fullAddress = address.trim() + ", " + city.trim();
        session.setAttribute("checkout_fullAddress", fullAddress);

        // Hiển thị bước 2
        model.addAttribute("step", 2);
        model.addAttribute("cartItems", items);
        model.addAttribute("subtotal", subtotal);
        model.addAttribute("checkout_fullName", fullName.trim());
        model.addAttribute("checkout_phone", phone.trim());
        model.addAttribute("checkout_fullAddress", fullAddress);
        return "checkout";
    }

    /* ── POST /checkout/place ── đặt hàng thực sự */
    @PostMapping("/place")
    public String placeOrder(HttpSession session) {
        UserViewModel user = (UserViewModel) session.getAttribute("user");
        if (user == null)
            return "redirect:/";

        String fullAddress = (String) session.getAttribute("checkout_fullAddress");
        String note = (String) session.getAttribute("checkout_note");
        if (fullAddress == null)
            return "redirect:/checkout";

        CartDAO cartDAO = new CartDAO();
        int cartId = cartDAO.getOrCreateCart(user.getId());
        List<CartItemViewModel> items = cartDAO.getCartItems(cartId);
        if (items.isEmpty())
            return "redirect:/cart";

        double subtotalD = items.stream()
                .mapToDouble(i -> i.getPrice() * i.getQuantity()).sum();
        BigDecimal totalAmount = BigDecimal.valueOf(subtotalD);

        // Tạo order trong DB
        OrderDAO orderDAO = new OrderDAO();
        int orderId = orderDAO.createOrder(user.getId(), fullAddress, note, totalAmount);
        if (orderId < 0)
            return "redirect:/checkout?error=db";

        // Tạo order items
        orderDAO.createOrderItems(orderId, items);

        // Xóa giỏ hàng
        cartDAO.clearCartAfterOrder(cartId);

        // Xóa thông tin checkout khỏi session
        session.removeAttribute("checkout_fullName");
        session.removeAttribute("checkout_phone");
        session.removeAttribute("checkout_email");
        session.removeAttribute("checkout_city");
        session.removeAttribute("checkout_address");
        session.removeAttribute("checkout_note");
        session.removeAttribute("checkout_fullAddress");

        return "redirect:/checkout/success?orderId=" + orderId;
    }

    /* ── GET /checkout/success ── bước 3 xác nhận */
    @GetMapping("/success")
    public String success(@RequestParam int orderId,
            HttpSession session,
            Model model) {
        UserViewModel user = (UserViewModel) session.getAttribute("user");
        if (user == null)
            return "redirect:/";

        OrderDAO orderDAO = new OrderDAO();
        OrderDetailViewModel order = orderDAO.getOrderDetailForUser(orderId, user.getId());
        if (order == null)
            return "redirect:/";

        model.addAttribute("step", 3);
        model.addAttribute("order", order);
        return "checkout";
    }
}
