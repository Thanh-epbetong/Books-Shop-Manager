package Controller;

import ViewModel.PublisherViewModel;
import dal.PublisherDAO;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import java.util.List;

@Controller
@RequestMapping("/admin/publishers")
public class PublisherController {

    @GetMapping({ "", "/" })
    public String listPublishers(Model model,
            @RequestParam(name = "keyword", defaultValue = "") String keyword,
            @RequestParam(name = "page", defaultValue = "1") int page) {

        PublisherDAO dao = new PublisherDAO();
        int totalCount = dao.getTotalCount(keyword);
        int totalPages = (int) Math.ceil((double) totalCount / PublisherDAO.PAGE_SIZE);
        if (totalPages < 1)
            totalPages = 1;
        if (page < 1)
            page = 1;
        if (page > totalPages)
            page = totalPages;

        List<PublisherViewModel> publishers = keyword.isEmpty()
                ? dao.getAllPublishers(page)
                : dao.searchPublishers(keyword, page);

        model.addAttribute("publishers", publishers);
        model.addAttribute("keyword", keyword);
        model.addAttribute("totalCount", totalCount);
        model.addAttribute("currentPage", page);
        model.addAttribute("totalPages", totalPages);
        return "admin_publishers";
    }

    @PostMapping("/add")
    public String addPublisher(@RequestParam(name = "name") String name,
            @RequestParam(name = "phone", defaultValue = "") String phone,
            @RequestParam(name = "address", defaultValue = "") String address) {
        new PublisherDAO().addPublisher(name, phone, address);
        return "redirect:/admin/publishers";
    }

    @PostMapping("/edit")
    public String editPublisher(@RequestParam(name = "id") int id,
            @RequestParam(name = "name") String name,
            @RequestParam(name = "phone", defaultValue = "") String phone,
            @RequestParam(name = "address", defaultValue = "") String address) {
        new PublisherDAO().updatePublisher(id, name, phone, address);
        return "redirect:/admin/publishers";
    }

    @PostMapping("/hide")
    public String hidePublisher(@RequestParam(name = "id") int id) {
        new PublisherDAO().hidePublisher(id);
        return "redirect:/admin/publishers";
    }

    @PostMapping("/show")
    public String showPublisher(@RequestParam(name = "id") int id) {
        new PublisherDAO().showPublisher(id);
        return "redirect:/admin/publishers";
    }
}
