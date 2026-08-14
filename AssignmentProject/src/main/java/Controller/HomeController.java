package Controller;

import dal.BookDAO;
import dal.CategoryDAO;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class HomeController {

        @GetMapping({ "/", "/home" })
        public String home(
                        @RequestParam(name = "cat", defaultValue = "") String catFilter,
                        Model model) {

                BookDAO bookDAO = new BookDAO();
                CategoryDAO catDAO = new CategoryDAO();

                // All categories for nav
                model.addAttribute("categories", catDAO.getAllCategories());

                // Featured books (top 8, all categories)
                model.addAttribute("featuredBooks",
                                bookDAO.getBooksByCategory("", 1, 8));

                // Books by Văn học (cat_id=1) — section 1
                model.addAttribute("vanHocBooks",
                                bookDAO.getBooksByCategory("1", 1, 4));

                // Books by Khoa học (cat_id=2) — promo section
                model.addAttribute("khoaHocBooks",
                                bookDAO.getBooksByCategory("2", 1, 3));

                // Books by Thiếu nhi / Tâm lý (whatever has data) — section 2
                model.addAttribute("section2Books",
                                bookDAO.getBooksByCategory("", 2, 4));

                // Current user (may be null for guest)
                model.addAttribute("catFilter", catFilter);

                return "home";
        }
}
