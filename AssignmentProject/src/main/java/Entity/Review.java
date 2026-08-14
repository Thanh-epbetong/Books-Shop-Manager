package Entity;

import org.springframework.stereotype.Component;
import java.sql.Timestamp;

@Component
public class Review {

    private User user;
    private Book book;
    private int rating;
    private String comment;
    private Timestamp createdAt;

    public Review() {
    }

    public Review(User user, Book book, int rating, String comment, Timestamp createdAt) {
        this.user = user;
        this.book = book;
        this.rating = rating;
        this.comment = comment;
        this.createdAt = createdAt;
    }

    public Review(User user, Book book, int rating, String comment) {
        this.user = user;
        this.book = book;
        this.rating = rating;
        this.comment = comment;
    }

    public User getUser() {
        return user;
    }

    public void setUser(User user) {
        this.user = user;
    }

    public Book getBook() {
        return book;
    }

    public void setBook(Book book) {
        this.book = book;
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

    @Override
    public String toString() {
        return "Review{"
                + "user=" + (user != null ? user.getUsername() : "null")
                + ", book=" + (book != null ? book.getTitle() : "null")
                + ", rating=" + rating
                + ", comment='" + comment + '\''
                + '}';
    }
}
