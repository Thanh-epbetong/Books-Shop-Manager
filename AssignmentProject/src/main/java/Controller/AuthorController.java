package Controller;

import ViewModel.AuthorViewModel;
import dal.AuthorDAO;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import java.util.List;

@Controller
@RequestMapping("/admin/authors")
public class AuthorController {

    @GetMapping({ "", "/" })
    public String listAuthors(Model model,
            @RequestParam(name = "keyword", defaultValue = "") String keyword,
            @RequestParam(name = "page", defaultValue = "1") int page) {

        AuthorDAO dao = new AuthorDAO();
        int totalCount = dao.getTotalCount(keyword);
        int totalPages = (int) Math.ceil((double) totalCount / AuthorDAO.PAGE_SIZE);
        if (totalPages < 1)
            totalPages = 1;
        if (page < 1)
            page = 1;
        if (page > totalPages)
            page = totalPages;

        List<AuthorViewModel> authors = keyword.isEmpty()
                ? dao.getAllAuthors(page)
                : dao.searchAuthors(keyword, page);

        model.addAttribute("authors", authors);
        model.addAttribute("keyword", keyword);
        model.addAttribute("totalCount", totalCount);
        model.addAttribute("currentPage", page);
        model.addAttribute("totalPages", totalPages);
        return "admin_authors";
    }

    @PostMapping("/add")
    public String addAuthor(
            @RequestParam(name = "name") String name,
            @RequestParam(name = "bio", defaultValue = "") String bio,
            @RequestParam(name = "nationality", defaultValue = "") String nationality) {
        new AuthorDAO().addAuthor(name, bio, nationality);
        return "redirect:/admin/authors";
    }

    @PostMapping("/edit")
    public String editAuthor(
            @RequestParam(name = "id") int id,
            @RequestParam(name = "name") String name,
            @RequestParam(name = "bio", defaultValue = "") String bio,
            @RequestParam(name = "nationality", defaultValue = "") String nationality) {
        new AuthorDAO().updateAuthor(id, name, bio, nationality);
        return "redirect:/admin/authors";
    }

    @PostMapping("/hide")
    public String hideAuthor(@RequestParam(name = "id") int id) {
        new AuthorDAO().hideAuthor(id);
        return "redirect:/admin/authors";
    }

    @PostMapping("/show")
    public String showAuthor(@RequestParam(name = "id") int id) {
        new AuthorDAO().showAuthor(id);
        return "redirect:/admin/authors";
    }
}
