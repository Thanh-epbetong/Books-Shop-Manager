package Entity;

import org.springframework.stereotype.Component;
import java.math.BigDecimal;

@Component
public class OrderItem {

    private int id;
    private Order order;
    private Book book;
    private int quantity;
    private BigDecimal priceAtPurchase;

    public OrderItem() {
    }

    public OrderItem(int id, Order order, Book book, int quantity, BigDecimal priceAtPurchase) {
        this.id = id;
        this.order = order;
        this.book = book;
        this.quantity = quantity;
        this.priceAtPurchase = priceAtPurchase;
    }

    public OrderItem(Order order, Book book, int quantity, BigDecimal priceAtPurchase) {
        this.order = order;
        this.book = book;
        this.quantity = quantity;
        this.priceAtPurchase = priceAtPurchase;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public Order getOrder() {
        return order;
    }

    public void setOrder(Order order) {
        this.order = order;
    }

    public Book getBook() {
        return book;
    }

    public void setBook(Book book) {
        this.book = book;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    public BigDecimal getPriceAtPurchase() {
        return priceAtPurchase;
    }

    public void setPriceAtPurchase(BigDecimal priceAtPurchase) {
        this.priceAtPurchase = priceAtPurchase;
    }

    @Override
    public String toString() {
        return "OrderItem{"
                + "id=" + id
                + ", book=" + (book != null ? book.getTitle() : "null")
                + ", quantity=" + quantity
                + ", priceAtPurchase=" + priceAtPurchase
                + '}';
    }
}
