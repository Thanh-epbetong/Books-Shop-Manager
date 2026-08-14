package Entity;

import Enum.BookStatus;
import org.springframework.stereotype.Component;
import java.math.BigDecimal;
import java.sql.Timestamp;

@Component
public class Book {

    private int id;
    private Author author;
    private Publisher publisher;
    private Category category;

    private String title;
    private String description;
    private BigDecimal price;
    private String coverImage;
    private String isbn;
    private int pageCount;
    private Timestamp publicationDate;
    private BookStatus status;

    public Book() {
    }

    public Book(int id, Author author, Publisher publisher, Category category,
            String title, String description, BigDecimal price,
            String coverImage, String isbn, int pageCount,
            Timestamp publicationDate, BookStatus status) {
        this.id = id;
        this.author = author;
        this.publisher = publisher;
        this.category = category;
        this.title = title;
        this.description = description;
        this.price = price;
        this.coverImage = coverImage;
        this.isbn = isbn;
        this.pageCount = pageCount;
        this.publicationDate = publicationDate;
        this.status = status;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public Author getAuthor() {
        return author;
    }

    public void setAuthor(Author author) {
        this.author = author;
    }

    public Publisher getPublisher() {
        return publisher;
    }

    public void setPublisher(Publisher publisher) {
        this.publisher = publisher;
    }

    public Category getCategory() {
        return category;
    }

    public void setCategory(Category category) {
        this.category = category;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public BigDecimal getPrice() {
        return price;
    }

    public void setPrice(BigDecimal price) {
        this.price = price;
    }

    public String getCoverImage() {
        return coverImage;
    }

    public void setCoverImage(String coverImage) {
        this.coverImage = coverImage;
    }

    public String getIsbn() {
        return isbn;
    }

    public void setIsbn(String isbn) {
        this.isbn = isbn;
    }

    public int getPageCount() {
        return pageCount;
    }

    public void setPageCount(int pageCount) {
        this.pageCount = pageCount;
    }

    public Timestamp getPublicationDate() {
        return publicationDate;
    }

    public void setPublicationDate(Timestamp publicationDate) {
        this.publicationDate = publicationDate;
    }

    public BookStatus getStatus() {
        return status;
    }

    public void setStatus(BookStatus status) {
        this.status = status;
    }

    @Override
    public String toString() {
        return "Book{"
                + "id=" + id
                + ", title='" + title + '\''
                + ", isbn='" + isbn + '\''
                + ", price=" + price
                + ", status=" + status
                + '}';
    }
}
