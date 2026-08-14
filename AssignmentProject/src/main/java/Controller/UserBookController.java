package Controller;

import dal.BookDAO;
import dal.CategoryDAO;
import dal.ReviewDAO;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import ViewModel.BookViewModel;
import ViewModel.UserViewModel;
import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/books")
public class UserBookController {

    private static final int SEARCH_PAGE_SIZE = 9;
    private static final int REVIEW_PAGE_SIZE = 6;

    /** GET /books — trang tìm kiếm & lọc sách */
    @GetMapping("")
    public String listBooks(
            @RequestParam(defaultValue = "") String q,
            @RequestParam(required = false) Integer cat,
            @RequestParam(defaultValue = "") String priceRange,
            @RequestParam(defaultValue = "") String status,
            @RequestParam(required = false) Integer rating,
            @RequestParam(defaultValue = "newest") String sort,
            @RequestParam(defaultValue = "1") int page,
            Model model) {

        BookDAO bookDAO = new BookDAO();
        CategoryDAO catDAO = new CategoryDAO();

        String kw = q.isBlank() ? null : q.trim();
        String st = status.isBlank() ? null : status;
        String pr = priceRange.isBlank() ? null : priceRange;

        java.util.List<BookViewModel> books = bookDAO.searchBooks(
                kw, cat, pr, st, rating, sort, page, SEARCH_PAGE_SIZE);

        int totalCount = bookDAO.countSearchBooks(kw, cat, pr, st, rating);
        int totalPages = (int) Math.ceil((double) totalCount / SEARCH_PAGE_SIZE);

        model.addAttribute("books", books);
        model.addAttribute("totalCount", totalCount);
        model.addAttribute("totalPages", totalPages);
        model.addAttribute("categories", catDAO.getAllCategories());

        // Echo filter state for sidebar + form
        model.addAttribute("q", q);
        model.addAttribute("cat", cat);
        model.addAttribute("priceRange", priceRange);
        model.addAttribute("status", status);
        model.addAttribute("rating", rating);
        model.addAttribute("sort", sort);
        model.addAttribute("page", page);

        return "books";
    }

    /** GET /books/{id} — trang chi tiết sách cho khách hàng */
    @GetMapping("/{id}")
    public String bookDetail(
            @PathVariable("id") int id,
            @RequestParam(defaultValue = "1") int reviewPage,
            Model model) {
        BookDAO bookDAO = new BookDAO();
        ReviewDAO reviewDAO = new ReviewDAO();

        BookViewModel book = bookDAO.getById(id);
        if (book == null)
            return "redirect:/";

        int totalReviews = reviewDAO.countReviewsByBookId(id);
        int totalReviewPages = (int) Math.ceil((double) totalReviews / REVIEW_PAGE_SIZE);
        if (reviewPage < 1)
            reviewPage = 1;
        if (totalReviewPages > 0 && reviewPage > totalReviewPages)
            reviewPage = totalReviewPages;

        model.addAttribute("book", book);
        model.addAttribute("relatedBooks", bookDAO.getRelatedBooks(book.getCategoryId(), id, 4));
        model.addAttribute("categories", new CategoryDAO().getAllCategories());
        model.addAttribute("reviews", reviewDAO.getReviewsByBookIdPaged(id, reviewPage, REVIEW_PAGE_SIZE));
        model.addAttribute("reviewStats", reviewDAO.getReviewStats(id));
        model.addAttribute("reviewPage", reviewPage);
        model.addAttribute("totalReviewPages", Math.max(totalReviewPages, 1));
        model.addAttribute("totalReviews", totalReviews);

        return "book_detail";
    }

    /** POST /books/review — user gửi đánh giá */
    @PostMapping("/review")
    @ResponseBody
    public ResponseEntity<String> submitReview(
            @RequestParam int bookId,
            @RequestParam int rating,
            @RequestParam(required = false, defaultValue = "") String comment,
            HttpSession session) {

        UserViewModel user = (UserViewModel) session.getAttribute("user");
        if (user == null)
            return ResponseEntity.ok("{\"success\":false,\"msg\":\"Vui lòng đăng nhập\"}");

        if (rating < 1 || rating > 5)
            return ResponseEntity.ok("{\"success\":false,\"msg\":\"Rating không hợp lệ\"}");

        ReviewDAO reviewDAO = new ReviewDAO();
        boolean ok = reviewDAO.addReview(user.getId(), bookId, rating, comment);
        if (ok)
            return ResponseEntity.ok("{\"success\":true}");
        return ResponseEntity.ok("{\"success\":false,\"msg\":\"Lỗi lưu dữ liệu\"}");
    }
}
