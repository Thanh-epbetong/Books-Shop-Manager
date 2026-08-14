package Controller;

import ViewModel.CategoryViewModel;
import dal.CategoryDAO;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import java.util.List;

@Controller
@RequestMapping("/admin/categories")
public class CategoryController {

    @GetMapping({ "", "/" })
    public String listCategories(Model model) {
        CategoryDAO dao = new CategoryDAO();
        List<CategoryViewModel> categories = dao.getAllCategories();
        long activeCount = categories.stream()
                .filter(CategoryViewModel::isActive)
                .count();
        model.addAttribute("categories", categories);
        model.addAttribute("totalCount", categories.size());
        model.addAttribute("activeCount", activeCount);
        return "admin_categories";
    }

    @PostMapping("/add")
    public String addCategory(@RequestParam(name = "name") String name,
            @RequestParam(name = "description", defaultValue = "") String description) {
        CategoryDAO dao = new CategoryDAO();
        dao.addCategory(name, description);
        return "redirect:/admin/categories";
    }

    @PostMapping("/edit")
    public String editCategory(@RequestParam(name = "id") int id,
            @RequestParam(name = "name") String name,
            @RequestParam(name = "description", defaultValue = "") String description) {
        CategoryDAO dao = new CategoryDAO();
        dao.updateCategory(id, name, description);
        return "redirect:/admin/categories";
    }

    @PostMapping("/hide")
    public String hideCategory(@RequestParam(name = "id") int id) {
        CategoryDAO dao = new CategoryDAO();
        dao.hideCategory(id);
        return "redirect:/admin/categories";
    }

    @PostMapping("/show")
    public String showCategory(@RequestParam(name = "id") int id) {
        CategoryDAO dao = new CategoryDAO();
        dao.showCategory(id);
        return "redirect:/admin/categories";
    }
}
