package ViewModel;

public class AuthorViewModel {

    private int id;
    private String name;
    private String bio;
    private String nationality;
    private String status;
    private int bookCount;

    public AuthorViewModel() {
    }

    /** Backward-compat — không có nationality */
    public AuthorViewModel(int id, String name, String bio, String status, int bookCount) {
        this.id = id;
        this.name = name;
        this.bio = bio;
        this.status = status;
        this.bookCount = bookCount;
    }

    /** Đầy đủ kèm nationality */
    public AuthorViewModel(int id, String name, String bio, String nationality,
            String status, int bookCount) {
        this.id = id;
        this.name = name;
        this.bio = bio;
        this.nationality = nationality;
        this.status = status;
        this.bookCount = bookCount;
    }

    public boolean isActive() {
        return "ACTIVE".equalsIgnoreCase(status);
    }

    public String getStatusClass() {
        return isActive() ? "auth-active" : "auth-inactive";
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

    public String getBio() {
        return bio;
    }

    public void setBio(String bio) {
        this.bio = bio;
    }

    public String getNationality() {
        return nationality;
    }

    public void setNationality(String nationality) {
        this.nationality = nationality;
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
