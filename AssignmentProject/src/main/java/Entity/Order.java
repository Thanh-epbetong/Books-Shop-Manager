package Entity;

import Enum.OrderStatus;
import org.springframework.stereotype.Component;
import java.math.BigDecimal;
import java.sql.Timestamp;

@Component
public class Order {

    private int id;
    private User user;
    private Timestamp orderDate;
    private BigDecimal totalAmount;
    private String shippingAddress;
    private String note;
    private OrderStatus status;

    public Order() {
    }

    public Order(int id, User user, Timestamp orderDate, BigDecimal totalAmount,
            String shippingAddress, String note, OrderStatus status) {
        this.id = id;
        this.user = user;
        this.orderDate = orderDate;
        this.totalAmount = totalAmount;
        this.shippingAddress = shippingAddress;
        this.note = note;
        this.status = status;
    }

    public Order(User user, String shippingAddress, String note) {
        this.user = user;
        this.shippingAddress = shippingAddress;
        this.note = note;
        this.status = OrderStatus.PENDING;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public User getUser() {
        return user;
    }

    public void setUser(User user) {
        this.user = user;
    }

    public Timestamp getOrderDate() {
        return orderDate;
    }

    public void setOrderDate(Timestamp orderDate) {
        this.orderDate = orderDate;
    }

    public BigDecimal getTotalAmount() {
        return totalAmount;
    }

    public void setTotalAmount(BigDecimal totalAmount) {
        this.totalAmount = totalAmount;
    }

    public String getShippingAddress() {
        return shippingAddress;
    }

    public void setShippingAddress(String shippingAddress) {
        this.shippingAddress = shippingAddress;
    }

    public String getNote() {
        return note;
    }

    public void setNote(String note) {
        this.note = note;
    }

    public OrderStatus getStatus() {
        return status;
    }

    public void setStatus(OrderStatus status) {
        this.status = status;
    }

    @Override
    public String toString() {
        return "Order{"
                + "id=" + id
                + ", user=" + (user != null ? user.getUsername() : "null")
                + ", totalAmount=" + totalAmount
                + ", status=" + status
                + '}';
    }
}
