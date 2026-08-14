package Controller;

import dal.AuthorDAO;
import dal.BookDAO;
import dal.CategoryDAO;
import dal.PublisherDAO;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import java.awt.Graphics2D;
import java.awt.RenderingHints;
import java.awt.image.BufferedImage;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.util.UUID;
import javax.imageio.ImageIO;

@Controller
@RequestMapping("/admin/books")
public class BookController {

    @GetMapping({ "", "/" })
    public String listBooks(Model model,
            @RequestParam(name = "keyword", defaultValue = "") String keyword,
            @RequestParam(name = "page", defaultValue = "1") int page) {

        BookDAO bookDAO = new BookDAO();
        int total = bookDAO.getTotalCount(keyword);
        int totalPages = (int) Math.ceil((double) total / BookDAO.PAGE_SIZE);
        if (page < 1)
            page = 1;
        if (totalPages > 0 && page > totalPages)
            page = totalPages;

        model.addAttribute("books", bookDAO.getBooks(keyword, page));
        model.addAttribute("totalCount", total);
        model.addAttribute("totalPages", Math.max(totalPages, 1));
        model.addAttribute("currentPage", page);
        model.addAttribute("keyword", keyword);

        // Dropdown data — chỉ ACTIVE
        model.addAttribute("authorList", new AuthorDAO().getActiveAuthors());
        model.addAttribute("publisherList", new PublisherDAO().getActivePublishers());
        model.addAttribute("categoryList", new CategoryDAO().getActiveCategories());

        return "admin_books";
    }

    // -------- POST add --------
    @PostMapping("/add")
    public String addBook(
            @RequestParam("title") String title,
            @RequestParam("authorId") int authorId,
            @RequestParam("publisherId") int publisherId,
            @RequestParam("categoryId") int categoryId,
            @RequestParam("price") double price,
            @RequestParam("pageCount") int pageCount,
            @RequestParam("status") String status,
            @RequestParam(name = "description", defaultValue = "") String description,
            @RequestParam(name = "coverFile", required = false) MultipartFile coverFile,
            @RequestParam(name = "publicationYear", required = false) Integer publicationYear) {

        String coverPath = saveCover(coverFile);
        new BookDAO().addBook(title, authorId, publisherId, categoryId,
                price, pageCount, status, description, coverPath, publicationYear);
        return "redirect:/admin/books";
    }

    // -------- POST edit --------
    @PostMapping("/edit")
    public String editBook(
            @RequestParam("id") int id,
            @RequestParam("title") String title,
            @RequestParam("authorId") int authorId,
@RequestParam("publisherId") int publisherId,
            @RequestParam("categoryId") int categoryId,
            @RequestParam("price") double price,
            @RequestParam("pageCount") int pageCount,
            @RequestParam("status") String status,
            @RequestParam(name = "description", defaultValue = "") String description,
            @RequestParam(name = "coverFile", required = false) MultipartFile coverFile,
            @RequestParam(name = "existingCover", defaultValue = "") String existingCover,
            @RequestParam(name = "publicationYear", required = false) Integer publicationYear) {

        String coverPath = (coverFile != null && !coverFile.isEmpty())
                ? saveCover(coverFile)
                : existingCover;
        new BookDAO().updateBook(id, title, authorId, publisherId, categoryId,
                price, pageCount, status, description, coverPath, publicationYear);
        return "redirect:/admin/books";
    }

    // -------- POST toggle (ẩn/hiện) --------
    @PostMapping("/toggle")
    public String toggleBook(@RequestParam("id") int id) {
        new BookDAO().toggleActive(id);
        return "redirect:/admin/books";
    }

    // -------- Helper: lưu ảnh bìa (auto resize) --------
    // Lưu ra ngoài WAR — tồn tại qua các lần redeploy
    private static final String UPLOAD_ROOT = "E:/uploads";
    /** Không vượt quá 300×400 px (tỉ lệ 3:4 giống bìa sách) */
    private static final int COVER_W = 300;
    private static final int COVER_H = 400;

    private String saveCover(MultipartFile file) {
        if (file == null || file.isEmpty())
            return "";
        try {
            File dir = new File(UPLOAD_ROOT + "/covers");
            if (!dir.exists())
                dir.mkdirs();

            String fileName = UUID.randomUUID().toString() + ".jpg";
            File dest = new File(dir, fileName);

            // Đọc ảnh gốc
            BufferedImage src;
            try (InputStream is = file.getInputStream()) {
                src = ImageIO.read(is);
            }

            if (src != null) {
                // Tính kích thước mới, giữ nguyên tỉ lệ gốc
                int origW = src.getWidth();
                int origH = src.getHeight();
                double ratio = Math.min((double) COVER_W / origW, (double) COVER_H / origH);
                // Chỉ thu nhỏ, không phóng to ảnh nhỏ hơn target
                if (ratio > 1.0)
                    ratio = 1.0;
                int newW = (int) (origW * ratio);
                int newH = (int) (origH * ratio);

                // Vẽ lại với chất lượng cao
                BufferedImage resized = new BufferedImage(newW, newH, BufferedImage.TYPE_INT_RGB);
                Graphics2D g = resized.createGraphics();
                g.setRenderingHint(RenderingHints.KEY_INTERPOLATION,
                        RenderingHints.VALUE_INTERPOLATION_BILINEAR);
g.setRenderingHint(RenderingHints.KEY_RENDERING,
                        RenderingHints.VALUE_RENDER_QUALITY);
                g.setRenderingHint(RenderingHints.KEY_ANTIALIASING,
                        RenderingHints.VALUE_ANTIALIAS_ON);
                g.drawImage(src, 0, 0, newW, newH, null);
                g.dispose();
                ImageIO.write(resized, "jpg", dest);
            } else {
                // Fallback: không parse được ảnh — lưu nguyên bản
                file.transferTo(dest);
            }

            return "uploads/covers/" + fileName;
        } catch (IOException e) {
            return "";
        }
    }
}
