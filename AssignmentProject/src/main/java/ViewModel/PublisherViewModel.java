package ViewModel;

public class PublisherViewModel {

    private int id;
    private String name;
    private String address;
    private String phone;
    private String status; // "ACTIVE" | "INACTIVE"
    private int bookCount;

    public PublisherViewModel() {
    }

    public PublisherViewModel(int id, String name, String address,
            String phone, String status, int bookCount) {
        this.id = id;
        this.name = name;
        this.address = address;
        this.phone = phone;
        this.status = status;
        this.bookCount = bookCount;
    }

    public boolean isActive() {
        return "ACTIVE".equalsIgnoreCase(status);
    }

    public String getStatusClass() {
        return isActive() ? "pub-active" : "pub-inactive";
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

    public String getAddress() {
        return address;
    }

    public void setAddress(String a) {
        this.address = a;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String p) {
        this.phone = p;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String s) {
        this.status = s;
    }

    public int getBookCount() {
        return bookCount;
    }

    public void setBookCount(int n) {
        this.bookCount = n;
    }
}
