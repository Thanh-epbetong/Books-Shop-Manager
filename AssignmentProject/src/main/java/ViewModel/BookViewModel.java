package ViewModel;

public class BookViewModel {

    private int id;
    private String title;
    private int authorId;
    private String authorName;
    private int publisherId;
    private String publisherName;
    private int categoryId;
    private String categoryName;
    private double price;
    private int pageCount;
    private String status; // AVAILABLE | OUT_OF_STOCK | COMING_SOON
    private double rating;
    private int reviewCount;
    private String description;
    private String coverImage;
    private Integer publicationYear;
    // is_active không có trong DB — computed từ status

    public BookViewModel() {
    }

    /** Constructor đầy đủ từ DB (JOIN) */
    public BookViewModel(int id, String title,
            int authorId, String authorName,
            int publisherId, String publisherName,
            int categoryId, String categoryName,
            double price, int pageCount,
            String status, double rating, int reviewCount,
            String description, String coverImage,
            Integer publicationYear) {
        this.id = id;
        this.title = title;
        this.authorId = authorId;
        this.authorName = authorName;
        this.publisherId = publisherId;
        this.publisherName = publisherName;
        this.categoryId = categoryId;
        this.categoryName = categoryName;
        this.price = price;
        this.pageCount = pageCount;
        this.status = status;
        this.rating = rating;
        this.reviewCount = reviewCount;
        this.description = description;
        this.coverImage = coverImage;
        this.publicationYear = publicationYear;
    }

    // -------- Display helpers --------
    public String getPriceDisplay() {
        return String.format("%,.0f", price).replace(",", ".") + "đ";
    }

    public String getStatusDisplay() {
        if (status == null)
            return "";
        switch (status) {
            case "AVAILABLE":
                return "Còn hàng";
            case "OUT_OF_STOCK":
                return "Hết hàng";
            case "COMING_SOON":
                return "Sắp ra mắt";
            case "INACTIVE":
                return "Đã ẩn";
            default:
                return status;
        }
    }

    public String getStatusClass() {
        if (status == null)
            return "";
        switch (status) {
            case "AVAILABLE":
                return "s-available";
            case "OUT_OF_STOCK":
                return "s-out";
            case "COMING_SOON":
                return "s-soon";
            case "INACTIVE":
                return "s-inactive";
            default:
                return "";
        }
    }

    /** Sách đang hiển thị nếu status khác INACTIVE */
    public boolean isActive() {
        return !"INACTIVE".equals(status);
    }

    public String getThumbLetter() {
        return title != null && !title.isEmpty() ? String.valueOf(title.charAt(0)).toUpperCase() : "?";
    }

    public String getCatColor() {
        // Tạo màu ổn định dựa trên categoryId (mỗi danh mục 1 màu riêng)
        String[] COLORS = {
                "#6366f1", "#8b5cf6", "#ec4899", "#f43f5e",
                "#f97316", "#eab308", "#22c55e", "#14b8a6",
                "#3b82f6", "#06b6d4", "#a855f7", "#84cc16"
        };
        int idx = Math.abs(categoryId) % COLORS.length;
        return COLORS[idx];
    }

    // -------- Getters & Setters --------
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public int getAuthorId() {
        return authorId;
    }

    public void setAuthorId(int authorId) {
        this.authorId = authorId;
    }

    public String getAuthorName() {
        return authorName;
    }

    public void setAuthorName(String authorName) {
        this.authorName = authorName;
    }

    public int getPublisherId() {
        return publisherId;
    }

    public void setPublisherId(int publisherId) {
        this.publisherId = publisherId;
    }

    public String getPublisherName() {
        return publisherName;
    }

    public void setPublisherName(String publisherName) {
        this.publisherName = publisherName;
    }

    public int getCategoryId() {
        return categoryId;
    }

    public void setCategoryId(int categoryId) {
        this.categoryId = categoryId;
    }

    public String getCategoryName() {
        return categoryName;
    }

    public void setCategoryName(String categoryName) {
        this.categoryName = categoryName;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public int getPageCount() {
        return pageCount;
    }

    public void setPageCount(int pageCount) {
        this.pageCount = pageCount;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public double getRating() {
        return rating;
    }

    public int getReviewCount() {
        return reviewCount;
    }

    public void setReviewCount(int reviewCount) {
        this.reviewCount = reviewCount;
    }

    /** Returns rating formatted as "4.9" (1 decimal, always dot separator) */
    public String getRatingDisplay() {
        if (reviewCount == 0)
            return "";
        return String.format(java.util.Locale.US, "%.1f", rating);
    }

    /** Returns star string e.g. "★★★★☆" based on rounded avgRating */
    public String getRatingStars() {
        if (reviewCount == 0)
            return "★★★★★";
        int full = (int) Math.round(rating);
        full = Math.max(0, Math.min(5, full));
        return "★".repeat(full) + "☆".repeat(5 - full);
    }

    /** Returns formatted review count e.g. "2,341" */
    public String getReviewCountDisplay() {
        return String.format("%,d", reviewCount);
    }

    public void setRating(double rating) {
        this.rating = rating;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getCoverImage() {
        return coverImage;
    }

    public void setCoverImage(String coverImage) {
        this.coverImage = coverImage;
    }

    public Integer getPublicationYear() {
        return publicationYear;
    }

    public void setPublicationYear(Integer publicationYear) {
        this.publicationYear = publicationYear;
    }
}
