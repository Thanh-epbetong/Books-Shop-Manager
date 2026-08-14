package ViewModel;

public class CategoryViewModel {
    private int id;
    private String name;
    private String description;
    private String status;
    private int bookCount;

    public CategoryViewModel() {
    }

    public CategoryViewModel(int id, String name, String description, String status) {
        this(id, name, description, status, 0);
    }

    public CategoryViewModel(int id, String name, String description, String status, int bookCount) {
        this.id = id;
        this.name = name;
        this.description = description;
        this.status = status;
        this.bookCount = bookCount;
    }

    public boolean isActive() {
        return "ACTIVE".equalsIgnoreCase(status);
    }

    public String getStatusClass() {
        return isActive() ? "cat-active" : "cat-inactive";
    }

    public String getStatusDisplay() {
        return isActive() ? "Hoạt động" : "Tạm ẩn";
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String d) {
        this.description = d;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public int getBookCount() {
        return bookCount;
    }

    public void setBookCount(int bookCount) {
        this.bookCount = bookCount;
    }
}
