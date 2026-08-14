package ViewModel;

import java.math.BigDecimal;

public class OrderItemDetailViewModel {
    private int rowNum;
    private int id;
    private int bookId;
    private String bookTitle;
    private String authorName;
    private String coverImage;
    private int quantity;
    private BigDecimal priceAtPurchase;

    public OrderItemDetailViewModel(int rowNum, int id, int bookId, String bookTitle,
            String authorName, String coverImage,
            int quantity, BigDecimal priceAtPurchase) {
        this.rowNum = rowNum;
        this.id = id;
        this.bookId = bookId;
        this.bookTitle = bookTitle;
        this.authorName = authorName;
        this.coverImage = coverImage;
        this.quantity = quantity;
        this.priceAtPurchase = priceAtPurchase;
    }

    public int getRowNum() {
        return rowNum;
    }

    public int getId() {
        return id;
    }

    public int getBookId() {
        return bookId;
    }

    public String getBookTitle() {
        return bookTitle != null ? bookTitle : "—";
    }

    public String getAuthorName() {
        return authorName != null ? authorName : "—";
    }

    public String getCoverImage() {
        return coverImage;
    }

    public int getQuantity() {
        return quantity;
    }

    /** Hiển thị đơn giá: 68.000đ */
    public String getPriceDisplay() {
        if (priceAtPurchase == null)
            return "0đ";
        return String.format("%,d", priceAtPurchase.longValue()).replace(',', '.') + "đ";
    }

    /** Thành tiền = quantity × price */
    public BigDecimal getSubtotal() {
        if (priceAtPurchase == null)
            return BigDecimal.ZERO;
        return priceAtPurchase.multiply(BigDecimal.valueOf(quantity));
    }

    /** Hiển thị thành tiền */
    public String getSubtotalDisplay() {
        return String.format("%,d", getSubtotal().longValue()).replace(',', '.') + "đ";
    }
}
