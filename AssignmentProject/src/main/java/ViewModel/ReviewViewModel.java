package ViewModel;

import java.sql.Timestamp;

public class ReviewViewModel {

    private int id;
    private String userName; // full_name from Users
    private int rating;
    private String comment;
    private Timestamp createdAt;

    public ReviewViewModel() {
    }

    public ReviewViewModel(int id, String userName, int rating, String comment, Timestamp createdAt) {
        this.id = id;
        this.userName = userName;
        this.rating = rating;
        this.comment = comment;
        this.createdAt = createdAt;
    }

    // --- Display helpers ---

    /** Returns date formatted as dd/MM/yyyy */
    public String getDateDisplay() {
        if (createdAt == null)
            return "";
        return new java.text.SimpleDateFormat("dd/MM/yyyy").format(createdAt);
    }

    /** Filled stars (▓) based on rating */
    public String getFilledStars() {
        return "★".repeat(Math.max(0, Math.min(5, rating)));
    }

    /** Empty stars (▒) to complete 5 */
    public String getEmptyStars() {
        return "☆".repeat(Math.max(0, 5 - Math.min(5, rating)));
    }

    // --- Getters / Setters ---

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getUserName() {
        return userName;
    }

    public void setUserName(String userName) {
        this.userName = userName;
    }

    public int getRating() {
        return rating;
    }

    public void setRating(int rating) {
        this.rating = rating;
    }

    public String getComment() {
        return comment;
    }

    public void setComment(String comment) {
        this.comment = comment;
    }

    public Timestamp getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }
}
