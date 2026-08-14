package Controller;

import dal.UserDAO;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/admin/users")
public class UserController {

    private static final int PAGE_SIZE = UserDAO.PAGE_SIZE;

    // -------- GET list --------
    @GetMapping
    public String listUsers(
            @RequestParam(name = "keyword", defaultValue = "") String keyword,
            @RequestParam(name = "status", defaultValue = "") String statusFilter,
            @RequestParam(name = "page", defaultValue = "1") int page,
            Model model) {

        UserDAO dao = new UserDAO();

        int total = dao.getTotalCount(keyword, statusFilter);
        int totalPages = (int) Math.ceil((double) total / PAGE_SIZE);
        if (page < 1)
            page = 1;
        if (page > totalPages && totalPages > 0)
            page = totalPages;

        model.addAttribute("users", dao.getUsers(keyword, statusFilter, page));
        model.addAttribute("keyword", keyword);
        model.addAttribute("statusFilter", statusFilter);
        model.addAttribute("totalUsers", total);
        model.addAttribute("activeCount", dao.getActiveCount());
        model.addAttribute("lockedCount", dao.getLockedCount());
        model.addAttribute("currentPage", page);
        model.addAttribute("totalPages", totalPages);

        return "admin_users";
    }

    // -------- POST add --------
    @PostMapping("/add")
    public String addUser(
            @RequestParam("username") String username,
            @RequestParam("password") String password,
            @RequestParam("email") String email,
            @RequestParam(name = "fullName", defaultValue = "") String fullName,
            @RequestParam(name = "phoneNum", defaultValue = "") String phoneNum,
            @RequestParam(name = "role", defaultValue = "CUSTOMER") String role,
            @RequestParam(name = "keyword", defaultValue = "") String keyword,
            @RequestParam(name = "status", defaultValue = "") String statusFilter,
            @RequestParam(name = "page", defaultValue = "1") int page) {

        new UserDAO().addUser(username, password, email, fullName, phoneNum, role);
        return "redirect:/admin/users?keyword=" + keyword +
                "&status=" + statusFilter + "&page=" + page;
    }

    // -------- POST toggle --------
    @PostMapping("/toggle")
    public String toggleUser(
            @RequestParam("id") int id,
            @RequestParam(name = "keyword", defaultValue = "") String keyword,
            @RequestParam(name = "status", defaultValue = "") String statusFilter,
            @RequestParam(name = "page", defaultValue = "1") int page) {

        new UserDAO().toggleActive(id);
        return "redirect:/admin/users?keyword=" + keyword +
                "&status=" + statusFilter + "&page=" + page;
    }

    // -------- POST edit --------
    @PostMapping("/edit")
    public String editUser(
            @RequestParam("id") int id,
            @RequestParam("email") String email,
            @RequestParam(name = "fullName", defaultValue = "") String fullName,
            @RequestParam(name = "phoneNum", defaultValue = "") String phoneNum,
            @RequestParam(name = "role", defaultValue = "CUSTOMER") String role,
            @RequestParam(name = "keyword", defaultValue = "") String keyword,
            @RequestParam(name = "status", defaultValue = "") String statusFilter,
            @RequestParam(name = "page", defaultValue = "1") int page) {

        new UserDAO().updateUser(id, email, fullName, phoneNum, role);
        return "redirect:/admin/users?keyword=" + keyword +
                "&status=" + statusFilter + "&page=" + page;
    }
}
