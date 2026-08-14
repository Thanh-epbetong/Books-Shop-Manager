package ViewModel;

public class CartItemViewModel {
    private int bookId;
    private String title;
    private String authorName;
    private String publisherName;
    private String coverImage;
    private double price;
    private int quantity;

    public CartItemViewModel() {
    }

    public CartItemViewModel(int bookId, String title, String authorName, String publisherName,
            String coverImage, double price, int quantity) {
        this.bookId = bookId;
        this.title = title;
        this.authorName = authorName;
        this.publisherName = publisherName;
        this.coverImage = coverImage;
        this.price = price;
        this.quantity = quantity;
    }

    public double getSubtotal() {
        return price * quantity;
    }

    public String getPriceDisplay() {
        return String.format("%,.0f", price) + "đ";
    }

    public String getSubtotalDisplay() {
        return String.format("%,.0f", price * quantity) + "đ";
    }

    // Getters & Setters
    public int getBookId() {
        return bookId;
    }

    public void setBookId(int bookId) {
        this.bookId = bookId;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getAuthorName() {
        return authorName;
    }

    public void setAuthorName(String authorName) {
        this.authorName = authorName;
    }

    public String getPublisherName() {
        return publisherName;
    }

    public void setPublisherName(String publisherName) {
        this.publisherName = publisherName;
    }

    public String getCoverImage() {
        return coverImage;
    }

    public void setCoverImage(String coverImage) {
        this.coverImage = coverImage;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }
}
