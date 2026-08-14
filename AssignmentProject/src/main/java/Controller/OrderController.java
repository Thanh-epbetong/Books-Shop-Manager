package Controller;

import dal.OrderDAO;
import ViewModel.OrderDetailViewModel;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/admin/orders")
public class OrderController {

    private static final int PAGE_SIZE = OrderDAO.PAGE_SIZE;

    // -------- GET list --------
    @GetMapping
    public String listOrders(
            @RequestParam(name = "keyword", defaultValue = "") String keyword,
            @RequestParam(name = "status", defaultValue = "") String statusFilter,
            @RequestParam(name = "page", defaultValue = "1") int page,
            Model model) {

        OrderDAO dao = new OrderDAO();

        int total = dao.getTotalCount(keyword, statusFilter);
        int totalPages = (int) Math.ceil((double) total / PAGE_SIZE);
        if (page < 1)
            page = 1;
        if (page > totalPages && totalPages > 0)
            page = totalPages;

        model.addAttribute("orders", dao.getOrders(keyword, statusFilter, page));
        model.addAttribute("keyword", keyword);
        model.addAttribute("statusFilter", statusFilter);
        model.addAttribute("totalOrders", total);
        model.addAttribute("currentPage", page);
        model.addAttribute("totalPages", totalPages);

        // Đếm theo từng trạng thái cho tab badges
        model.addAttribute("cntAll", dao.getTotalCount("", ""));
        model.addAttribute("cntPending", dao.countByStatus("PENDING"));
        model.addAttribute("cntConfirmed", dao.countByStatus("CONFIRMED"));
        model.addAttribute("cntProcessing", dao.countByStatus("PROCESSING"));
        model.addAttribute("cntDelivering", dao.countByStatus("DELIVERING"));
        model.addAttribute("cntDelivered", dao.countByStatus("DELIVERED"));
        model.addAttribute("cntCancelled", dao.countByStatus("CANCELLED"));

        return "admin_orders";
    }

    // -------- GET detail --------
    @GetMapping("/{id}")
    public String orderDetail(
            @PathVariable("id") int id,
            @RequestParam(name = "keyword", defaultValue = "") String keyword,
            @RequestParam(name = "status", defaultValue = "") String statusFilter,
            @RequestParam(name = "page", defaultValue = "1") int page,
            Model model) {

        OrderDetailViewModel detail = new OrderDAO().getOrderDetail(id);
        if (detail == null)
            return "redirect:/admin/orders";

        model.addAttribute("order", detail);
        model.addAttribute("keyword", keyword);
        model.addAttribute("statusFilter", statusFilter);
        model.addAttribute("currentPage", page);
        return "admin_order_detail";
    }

    // -------- POST add --------
    @PostMapping("/update-status")
    public String updateStatus(
            @RequestParam("id") int id,
            @RequestParam("newStatus") String newStatus,
            @RequestParam(name = "keyword", defaultValue = "") String keyword,
            @RequestParam(name = "status", defaultValue = "") String statusFilter,
            @RequestParam(name = "page", defaultValue = "1") int page) {

        // Chỉ chấp nhận các giá trị hợp lệ
        java.util.Set<String> valid = java.util.Set.of(
                "CONFIRMED", "PROCESSING", "DELIVERING", "DELIVERED", "CANCELLED");
        if (valid.contains(newStatus)) {
            new OrderDAO().updateStatus(id, newStatus);
        }
        return "redirect:/admin/orders?keyword=" + keyword +
                "&status=" + statusFilter + "&page=" + page;
    }
}
