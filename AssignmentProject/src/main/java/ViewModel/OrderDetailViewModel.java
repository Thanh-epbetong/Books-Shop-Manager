package ViewModel;

import java.math.BigDecimal;
import java.sql.Timestamp;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.Map;

public class OrderDetailViewModel {

    private int id;
    private String status;
    private Timestamp orderDate;
    private BigDecimal totalAmount;
    private String shippingAddress;
    private String note;
    private String customerName;
    private String customerEmail;
    private String customerPhone;
    private List<OrderItemDetailViewModel> items;

    // ── Status metadata ──────────────────────────────────────────────────────
    private static final Map<String, String> STATUS_LABEL = Map.of(
            "PENDING", "Chờ xác nhận",
            "CONFIRMED", "Đã xác nhận",
            "PROCESSING", "Đang đóng gói",
            "DELIVERING", "Đang giao",
            "DELIVERED", "Đã giao",
            "CANCELLED", "Đã hủy");
    private static final Map<String, String> STATUS_CSS = Map.of(
            "PENDING", "badge-pending",
            "CONFIRMED", "badge-confirmed",
            "PROCESSING", "badge-processing",
            "DELIVERING", "badge-delivering",
            "DELIVERED", "badge-delivered",
            "CANCELLED", "badge-cancelled");
    // Progress steps in order
    private static final String[] PROGRESS_STEPS = {
            "PENDING", "CONFIRMED", "PROCESSING", "DELIVERING", "DELIVERED"
    };
    private static final Map<String, String> STEP_LABEL = Map.of(
            "PENDING", "Chờ xác nhận",
            "CONFIRMED", "Đã xác nhận",
            "PROCESSING", "Đang đóng gói",
            "DELIVERING", "Đang giao",
            "DELIVERED", "Đã giao");

    public OrderDetailViewModel(int id, String status, Timestamp orderDate,
            BigDecimal totalAmount, String shippingAddress, String note,
            String customerName, String customerEmail, String customerPhone,
            List<OrderItemDetailViewModel> items) {
        this.id = id;
        this.status = status;
        this.orderDate = orderDate;
        this.totalAmount = totalAmount;
        this.shippingAddress = shippingAddress;
        this.note = note;
        this.customerName = customerName;
        this.customerEmail = customerEmail;
        this.customerPhone = customerPhone;
        this.items = items;
    }

    public int getId() {
        return id;
    }

    public String getStatus() {
        return status;
    }

    public String getShippingAddress() {
        return shippingAddress != null ? shippingAddress : "—";
    }

    public String getNote() {
        return note != null ? note : "";
    }

    public String getCustomerName() {
        return customerName != null ? customerName : "—";
    }

    public String getCustomerEmail() {
        return customerEmail != null ? customerEmail : "";
    }

    public String getCustomerPhone() {
        return customerPhone != null ? customerPhone : "—";
    }

    public List<OrderItemDetailViewModel> getItems() {
        return items;
    }

    /** Mã đơn: DH001 */
    public String getOrderCode() {
        return String.format("DH%03d", id);
    }

    /** Initial cho avatar */
    public String getCustomerInitial() {
        if (customerName == null || customerName.isBlank())
            return "?";
        String[] parts = customerName.trim().split("\\s+");
        return parts[parts.length - 1].substring(0, 1).toUpperCase();
    }

    public String getStatusLabel() {
        return STATUS_LABEL.getOrDefault(status, status);
    }

    public String getStatusCss() {
        return STATUS_CSS.getOrDefault(status, "badge-pending");
    }

    /** Ngày đặt hàng: dd-MM-yyyy */
    public String getOrderDateDisplay() {
        if (orderDate == null)
            return "—";
        return orderDate.toLocalDateTime().format(DateTimeFormatter.ofPattern("dd-MM-yyyy"));
    }

    /** Tổng tiền formatted */
    public String getTotalAmountDisplay() {
        if (totalAmount == null)
            return "0đ";
        return String.format("%,d", totalAmount.longValue()).replace(',', '.') + "đ";
    }

    /** Tổng số lượng tất cả items */
    public int getTotalQuantity() {
        return items == null ? 0 : items.stream().mapToInt(OrderItemDetailViewModel::getQuantity).sum();
    }

    /** Tạm tính = tổng (qty × price) của items */
    public String getSubtotalDisplay() {
        if (items == null)
            return "0đ";
        long sub = items.stream()
                .mapToLong(i -> i.getSubtotal().longValue())
                .sum();
        return String.format("%,d", sub).replace(',', '.') + "đ";
    }

    // ── Progress bar helpers ─────────────────────────────────────────────────

    /** 5 bước tiến trình, dùng trong JSP forEach */
    public String[] getProgressSteps() {
        return PROGRESS_STEPS;
    }

    public String getStepLabel(String step) {
        return STEP_LABEL.getOrDefault(step, step);
    }

    /**
     * Trả về index (0-based) của status hiện tại trong progress.
     * CANCELLED trả về -1.
     */
    public int getCurrentStepIndex() {
        for (int i = 0; i < PROGRESS_STEPS.length; i++) {
            if (PROGRESS_STEPS[i].equals(status))
                return i;
        }
        return -1; // CANCELLED
    }

    /** Bước stepIndex đã hoàn thành hay chưa */
    public boolean isStepDone(int stepIndex) {
        int cur = getCurrentStepIndex();
        return cur >= 0 && stepIndex <= cur;
    }
}
