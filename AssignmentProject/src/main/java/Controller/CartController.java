package Controller;

import dal.BookDAO;
import dal.CartDAO;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import ViewModel.BookViewModel;
import ViewModel.CartItemViewModel;
import ViewModel.UserViewModel;
import jakarta.servlet.http.HttpSession;
import java.util.List;

@Controller
@RequestMapping("/cart")
public class CartController {

    /* ===== GET /cart — trang giỏ hàng ===== */
    @GetMapping
    public String cartPage() {
        return "cart";
    }

    /* ===== GET /cart/data — JSON danh sách sản phẩm (logged-in only) ===== */
    @GetMapping(value = "/data", produces = MediaType.APPLICATION_JSON_VALUE)
    @ResponseBody
    public ResponseEntity<String> cartData(HttpSession session) {
        UserViewModel u = (UserViewModel) session.getAttribute("user");
        if (u == null) {
            return ResponseEntity.ok("{\"loggedIn\":false,\"items\":[]}");
        }
        CartDAO dao = new CartDAO();
        int cartId = dao.getOrCreateCart(u.getId());
        List<CartItemViewModel> items = dao.getCartItems(cartId);
        StringBuilder sb = new StringBuilder("{\"loggedIn\":true,\"items\":[");
        for (int i = 0; i < items.size(); i++) {
            if (i > 0)
                sb.append(",");
            CartItemViewModel it = items.get(i);
            sb.append("{")
                    .append("\"bookId\":").append(it.getBookId()).append(",")
                    .append("\"title\":\"").append(esc(it.getTitle())).append("\",")
                    .append("\"authorName\":\"").append(esc(it.getAuthorName())).append("\",")
                    .append("\"publisherName\":\"").append(esc(it.getPublisherName())).append("\",")
                    .append("\"coverImage\":\"").append(esc(it.getCoverImage() != null ? it.getCoverImage() : ""))
                    .append("\",")
                    .append("\"price\":").append(it.getPrice()).append(",")
                    .append("\"quantity\":").append(it.getQuantity())
                    .append("}");
        }
        sb.append("]}");
        return ResponseEntity.ok(sb.toString());
    }

    /* ===== GET /cart/count — JSON số lượng sản phẩm ===== */
    @GetMapping(value = "/count", produces = MediaType.APPLICATION_JSON_VALUE)
    @ResponseBody
    public ResponseEntity<String> cartCount(HttpSession session) {
        UserViewModel u = (UserViewModel) session.getAttribute("user");
        if (u == null)
            return ResponseEntity.ok("{\"count\":0}");
        CartDAO dao = new CartDAO();
        int cartId = dao.getOrCreateCart(u.getId());
        int count = dao.getCartItemCount(cartId);
        return ResponseEntity.ok("{\"count\":" + count + "}");
    }

    /* ===== POST /cart/add — thêm sản phẩm ===== */
    @PostMapping(value = "/add", produces = MediaType.APPLICATION_JSON_VALUE)
    @ResponseBody
    public ResponseEntity<String> addItem(
            @RequestParam int bookId,
            @RequestParam(defaultValue = "1") int quantity,
            HttpSession session) {

        UserViewModel u = (UserViewModel) session.getAttribute("user");
        if (u == null) {
            return ResponseEntity.ok("{\"success\":false,\"requireLogin\":true}");
        }

        BookDAO bookDAO = new BookDAO();
        BookViewModel book = bookDAO.getById(bookId);
        if (book == null) {
            return ResponseEntity.ok("{\"success\":false,\"msg\":\"Kh\\u00f4ng t\\u00ecm th\\u1ea5y s\\u00e1ch\"}");
        }

        CartDAO dao = new CartDAO();
        int cartId = dao.getOrCreateCart(u.getId());
        boolean ok = dao.addOrUpdateItem(cartId, bookId, book.getPrice(), quantity);
        int count = dao.getCartItemCount(cartId);
        return ResponseEntity.ok("{\"success\":" + ok + ",\"itemCount\":" + count + "}");
    }

    /* ===== POST /cart/update — cập nhật số lượng ===== */
    @PostMapping(value = "/update", produces = MediaType.APPLICATION_JSON_VALUE)
    @ResponseBody
    public ResponseEntity<String> updateItem(
            @RequestParam int bookId,
            @RequestParam int quantity,
            HttpSession session) {

        UserViewModel u = (UserViewModel) session.getAttribute("user");
        if (u == null)
            return ResponseEntity.ok("{\"success\":false}");

        CartDAO dao = new CartDAO();
        int cartId = dao.getOrCreateCart(u.getId());
        boolean ok;
        if (quantity <= 0) {
            ok = dao.removeItem(cartId, bookId);
        } else {
            ok = dao.updateQuantity(cartId, bookId, quantity);
        }
        int count = dao.getCartItemCount(cartId);
        return ResponseEntity.ok("{\"success\":" + ok + ",\"itemCount\":" + count + "}");
    }

    /* ===== POST /cart/remove — xóa sản phẩm ===== */
    @PostMapping(value = "/remove", produces = MediaType.APPLICATION_JSON_VALUE)
    @ResponseBody
    public ResponseEntity<String> removeItem(
            @RequestParam int bookId,
            HttpSession session) {

        UserViewModel u = (UserViewModel) session.getAttribute("user");
        if (u == null)
            return ResponseEntity.ok("{\"success\":false}");

        CartDAO dao = new CartDAO();
        int cartId = dao.getOrCreateCart(u.getId());
        boolean ok = dao.removeItem(cartId, bookId);
        int count = dao.getCartItemCount(cartId);
        return ResponseEntity.ok("{\"success\":" + ok + ",\"itemCount\":" + count + "}");
    }

    // Escape JSON strings
    private static String esc(String s) {
        if (s == null)
            return "";
        return s.replace("\\", "\\\\").replace("\"", "\\\"")
                .replace("\n", "\\n").replace("\r", "\\r").replace("\t", "\\t");
    }
}
