package ViewModel;

import java.math.BigDecimal;
import java.sql.Timestamp;
import java.time.format.DateTimeFormatter;
import java.util.Map;

public class OrderViewModel {

    private int id;
    private String customerName;
    private String customerEmail;
    private int itemCount;
    private BigDecimal totalAmount;
    private Timestamp orderDate;
    private String status;

    // Status → Vietnamese label
    private static final Map<String, String> STATUS_LABEL = Map.of(
            "PENDING", "Chờ xác nhận",
            "CONFIRMED", "Đã xác nhận",
            "PROCESSING", "Đang đóng gói",
            "DELIVERING", "Đang giao",
            "DELIVERED", "Đã giao",
            "CANCELLED", "Đã hủy");

    // Status → badge CSS class
    private static final Map<String, String> STATUS_CSS = Map.of(
            "PENDING", "badge-pending",
            "CONFIRMED", "badge-confirmed",
            "PROCESSING", "badge-processing",
            "DELIVERING", "badge-delivering",
            "DELIVERED", "badge-delivered",
            "CANCELLED", "badge-cancelled");

    // Status → action button label (next step)
    private static final Map<String, String> NEXT_ACTION = Map.of(
            "PENDING", "Xác nhận",
            "CONFIRMED", "Bắt đầu đóng gói",
            "PROCESSING", "Giao hàng",
            "DELIVERING", "Đã giao");

    // Status → next status value
    private static final Map<String, String> NEXT_STATUS = Map.of(
            "PENDING", "CONFIRMED",
            "CONFIRMED", "PROCESSING",
            "PROCESSING", "DELIVERING",
            "DELIVERING", "DELIVERED");

    public OrderViewModel(int id, String customerName, String customerEmail,
            int itemCount, BigDecimal totalAmount, Timestamp orderDate, String status) {
        this.id = id;
        this.customerName = customerName;
        this.customerEmail = customerEmail;
        this.itemCount = itemCount;
        this.totalAmount = totalAmount;
        this.orderDate = orderDate;
        this.status = status;
    }

    public int getId() {
        return id;
    }

    /** Hiển thị mã đơn dạng DH001 */
    public String getOrderCode() {
        return String.format("DH%03d", id);
    }

    public String getCustomerName() {
        return customerName != null ? customerName : "—";
    }

    public String getCustomerEmail() {
        return customerEmail != null ? customerEmail : "";
    }

    public int getItemCount() {
        return itemCount;
    }

    public String getStatus() {
        return status;
    }

    /** Nhãn tiếng Việt */
    public String getStatusLabel() {
        return STATUS_LABEL.getOrDefault(status, status);
    }

    /** CSS class cho badge */
    public String getStatusCss() {
        return STATUS_CSS.getOrDefault(status, "badge-pending");
    }

    /** Nhãn nút thao tác tiếp theo, null nếu không có */
    public String getNextActionLabel() {
        return NEXT_ACTION.get(status);
    }

    /** Giá trị status tiếp theo để submit, null nếu không có */
    public String getNextStatus() {
        return NEXT_STATUS.get(status);
    }

    /** Có thể hủy không (chưa giao & chưa hủy) */
    public boolean isCancellable() {
        return !"DELIVERED".equals(status) && !"CANCELLED".equals(status);
    }

    /** Tổng tiền dạng 222.000đ */
    public String getTotalAmountDisplay() {
        if (totalAmount == null)
            return "0đ";
        long val = totalAmount.longValue();
        return String.format("%,d", val).replace(',', '.') + "đ";
    }

    /** Ngày đặt dạng dd-MM-yyyy */
    public String getOrderDateDisplay() {
        if (orderDate == null)
            return "";
        return orderDate.toLocalDateTime()
                .format(DateTimeFormatter.ofPattern("dd-MM-yyyy"));
    }
}
