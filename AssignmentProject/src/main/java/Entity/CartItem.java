package Entity;

import org.springframework.stereotype.Component;

@Component
public class CartItem {

    private int id;
    private Cart cart;
    private Book book;
    private int quantity;

    public CartItem() {
    }

    public CartItem(int id, Cart cart, Book book, int quantity) {
        this.id = id;
        this.cart = cart;
        this.book = book;
        this.quantity = quantity;
    }

    public CartItem(Cart cart, Book book, int quantity) {
        this.cart = cart;
        this.book = book;
        this.quantity = quantity;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public Cart getCart() {
        return cart;
    }

    public void setCart(Cart cart) {
        this.cart = cart;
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

    @Override
    public String toString() {
        return "CartItem{"
                + "id=" + id
                + ", book=" + (book != null ? book.getTitle() : "null")
                + ", quantity=" + quantity
                + '}';
    }
}
