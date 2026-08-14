package dal;

import Utils.DBContext;
import ViewModel.BookViewModel;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

public class BookDAO extends DBContext {

    private static final Logger LOGGER = Logger.getLogger(BookDAO.class.getName());
    public static final int PAGE_SIZE = 10;

    private static final String SELECT_COLS = "SELECT b.id, b.title, " +
            "  b.author_id,    a.name  AS authorName, " +
            "  b.publisher_id, p.name  AS publisherName, " +
            "  b.cat_id,       c.name  AS categoryName, " +
            "  b.price, b.page_count, b.status, " +
            "  b.description, b.cover_image, b.publication_year, " +
            "  ISNULL(rev.avgRating, 0) AS avgRating, " +
            "  ISNULL(rev.reviewCount, 0) AS reviewCount ";

    private static final String JOIN_CLAUSE = "FROM Books b " +
            "LEFT JOIN Authors    a ON a.id = b.author_id " +
            "LEFT JOIN Publishers p ON p.id = b.publisher_id " +
            "LEFT JOIN Categories c ON c.id = b.cat_id " +
            "LEFT JOIN (SELECT book_id, AVG(CAST(rating AS FLOAT)) AS avgRating, COUNT(*) AS reviewCount " +
            "           FROM Reviews GROUP BY book_id) rev ON rev.book_id = b.id ";

    // ======== Count ========

    public int getTotalCount(String keyword) {
        boolean hasKw = keyword != null && !keyword.isEmpty();
        String sql = hasKw
                ? "SELECT COUNT(*) FROM Books WHERE title LIKE ?"
                : "SELECT COUNT(*) FROM Books";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            if (hasKw)
                ps.setNString(1, "%" + keyword + "%");
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next())
                    return rs.getInt(1);
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi getTotalCount books", e);
        }
        return 0;
    }

    // ======== Queries ========

    public List<BookViewModel> getBooks(String keyword, int page) {
        boolean hasKw = keyword != null && !keyword.isEmpty();
        String where = hasKw ? "WHERE b.title LIKE ? " : "";
        String sql = SELECT_COLS + JOIN_CLAUSE + where
                + "ORDER BY b.id DESC "
                + "OFFSET ? ROWS FETCH NEXT ? ROWS ONLY";

        List<BookViewModel> list = new ArrayList<>();
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            int idx = 1;
            if (hasKw)
                ps.setNString(idx++, "%" + keyword + "%");
            ps.setInt(idx++, (page - 1) * PAGE_SIZE);
            ps.setInt(idx, PAGE_SIZE);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next())
                    list.add(mapRow(rs));
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi getBooks SQL=" + sql + " | ERR=" + e.getMessage(), e);
        }
        return list;
    }

    /** Lấy sách theo danh mục cho trang home (catId rỗng = tất cả) */
    public List<BookViewModel> getBooksByCategory(String catId, int page, int limit) {
        boolean hasCat = catId != null && !catId.isBlank();
        String where = hasCat ? "WHERE b.cat_id = ? AND b.status = 'AVAILABLE' "
                : "WHERE b.status = 'AVAILABLE' ";
        String sql = SELECT_COLS + JOIN_CLAUSE + where
                + "ORDER BY b.id DESC "
                + "OFFSET ? ROWS FETCH NEXT ? ROWS ONLY";
        List<BookViewModel> list = new ArrayList<>();
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            int idx = 1;
            if (hasCat)
                ps.setInt(idx++, Integer.parseInt(catId));
            ps.setInt(idx++, (page - 1) * limit);
            ps.setInt(idx, limit);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next())
                    list.add(mapRow(rs));
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi getBooksByCategory", e);
        }
        return list;
    }

    /** Lấy sách liên quan: cùng danh mục, bỏ qua sách hiện tại */
    public List<BookViewModel> getRelatedBooks(int catId, int excludeId, int limit) {
        String sql = SELECT_COLS + JOIN_CLAUSE
                + "WHERE b.cat_id = ? AND b.id <> ? AND b.status = 'AVAILABLE' "
                + "ORDER BY b.id DESC "
                + "OFFSET 0 ROWS FETCH NEXT ? ROWS ONLY";
        List<BookViewModel> list = new ArrayList<>();
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, catId);
            ps.setInt(2, excludeId);
            ps.setInt(3, limit);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next())
                    list.add(mapRow(rs));
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi getRelatedBooks", e);
        }
        return list;
    }

    public BookViewModel getById(int id) {
        String sql = SELECT_COLS + JOIN_CLAUSE + "WHERE b.id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next())
                    return mapRow(rs);
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi getById " + id, e);
        }
        return null;
    }

    // ======== CRUD ========

    public boolean addBook(String title, int authorId, int publisherId, int categoryId,
            double price, int pageCount, String status,
            String description, String coverImage, Integer publicationYear) {
        String sql = "INSERT INTO Books (title, author_id, publisher_id, cat_id, "
                + "price, page_count, status, description, cover_image, publication_year) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setNString(1, title);
            ps.setInt(2, authorId);
            ps.setInt(3, publisherId);
            ps.setInt(4, categoryId);
            ps.setDouble(5, price);
            ps.setInt(6, pageCount);
            ps.setNString(7, status);
            ps.setNString(8, description);
            ps.setNString(9, coverImage);
            if (publicationYear != null)
                ps.setInt(10, publicationYear);
            else
                ps.setNull(10, Types.INTEGER);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi addBook", e);
            return false;
        }
    }

    public boolean updateBook(int id, String title, int authorId, int publisherId,
            int categoryId, double price, int pageCount,
            String status, String description, String coverImage,
            Integer publicationYear) {
        String sql = "UPDATE Books SET title=?, author_id=?, publisher_id=?, cat_id=?, "
                + "price=?, page_count=?, status=?, description=?, cover_image=?, publication_year=? "
                + "WHERE id=?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setNString(1, title);
            ps.setInt(2, authorId);
            ps.setInt(3, publisherId);
            ps.setInt(4, categoryId);
            ps.setDouble(5, price);
            ps.setInt(6, pageCount);
            ps.setNString(7, status);
            ps.setNString(8, description);
            ps.setNString(9, coverImage);
            if (publicationYear != null)
                ps.setInt(10, publicationYear);
            else
                ps.setNull(10, Types.INTEGER);
            ps.setInt(11, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi updateBook id=" + id, e);
            return false;
        }
    }

    /**
     * \u1ea8n/hi\u1ec7n s\u00e1ch:
     * - N\u1ebfu status \u0111ang l\u00e0 'AVAILABLE', 'OUT_OF_STOCK',
     * 'COMING_SOON' → \u0111\u1ed5i sang 'INACTIVE'
     * - N\u1ebfu status \u0111ang l\u00e0 'INACTIVE' → \u0111\u1ed5i v\u1ec1
     * 'AVAILABLE'
     *
     * Y\u00eau c\u1ea7u: ch\u1ea1y SQL n\u00e0y trong SSMS \u0111\u1ec3 th\u00eam
     * INACTIVE v\u00e0o constraint:
     * ALTER TABLE Books DROP CONSTRAINT CK__Books__status__403A8C7D;
     * ALTER TABLE Books ADD CONSTRAINT CK_Books_status
     * CHECK (status IN
     * ('AVAILABLE','OUT_OF_STOCK','COMING_SOON','ACTIVE','INACTIVE'));
     */
    public boolean toggleActive(int id) {
        String sql = "UPDATE Books SET status = " +
                "CASE WHEN status = 'INACTIVE' THEN 'AVAILABLE' ELSE 'INACTIVE' END " +
                "WHERE id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi toggleActive id=" + id, e);
            return false;
        }
    }

    public boolean deleteBook(int id) {
        String sql = "DELETE FROM Books WHERE id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi deleteBook id=" + id, e);
            return false;
        }
    }

    // ======== Search / Filter ========

    /**
     * Search sách với bộ lọc động.
     * priceRange: "lt100k" | "100k-200k" | "200k-300k" | "gt300k" | ""
     * sort: "price_asc" | "price_desc" | "rating_desc" | "newest"
     */
    public List<BookViewModel> searchBooks(
            String keyword, Integer catId,
            String priceRange, String status,
            Integer minRating, String sort,
            int page, int pageSize) {

        StringBuilder where = new StringBuilder("WHERE 1=1 ");
        List<Object> params = new ArrayList<>();

        appendFilters(where, params, keyword, catId, priceRange, status, minRating);

        String orderBy;
        if (sort == null)
            sort = "";
        switch (sort) {
            case "price_asc":
                orderBy = "b.price ASC";
                break;
            case "price_desc":
                orderBy = "b.price DESC";
                break;
            case "rating_desc":
                orderBy = "avgRating DESC, b.id DESC";
                break;
            default:
                orderBy = "b.id DESC";
        }

        String sql = SELECT_COLS + JOIN_CLAUSE + where
                + "ORDER BY " + orderBy + " "
                + "OFFSET ? ROWS FETCH NEXT ? ROWS ONLY";

        List<BookViewModel> list = new ArrayList<>();
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            int idx = bindParams(ps, params, 1);
            ps.setInt(idx++, (page - 1) * pageSize);
            ps.setInt(idx, pageSize);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next())
                    list.add(mapRow(rs));
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi searchBooks", e);
        }
        return list;
    }

    public int countSearchBooks(
            String keyword, Integer catId,
            String priceRange, String status,
            Integer minRating) {

        StringBuilder where = new StringBuilder("WHERE 1=1 ");
        List<Object> params = new ArrayList<>();

        appendFilters(where, params, keyword, catId, priceRange, status, minRating);

        String sql = "SELECT COUNT(*) " + JOIN_CLAUSE + where;
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            bindParams(ps, params, 1);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next())
                    return rs.getInt(1);
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi countSearchBooks", e);
        }
        return 0;
    }

    private void appendFilters(StringBuilder where, List<Object> params,
            String keyword, Integer catId, String priceRange,
            String status, Integer minRating) {

        if (keyword != null && !keyword.isBlank()) {
            where.append("AND (b.title LIKE ? OR a.name LIKE ?) ");
            String kw = "%" + keyword.trim() + "%";
            params.add(kw);
            params.add(kw);
        }
        if (catId != null) {
            where.append("AND b.cat_id = ? ");
            params.add(catId);
        }
        if (priceRange != null) {
            switch (priceRange) {
                case "lt100k":
                    where.append("AND b.price < 100000 ");
                    break;
                case "100k-200k":
                    where.append("AND b.price >= 100000 AND b.price < 200000 ");
                    break;
                case "200k-300k":
                    where.append("AND b.price >= 200000 AND b.price < 300000 ");
                    break;
                case "gt300k":
                    where.append("AND b.price >= 300000 ");
                    break;
                default:
                    break;
            }
        }
        if (status != null && !status.isBlank()) {
            where.append("AND b.status = ? ");
            params.add(status);
        }
        if (minRating != null && minRating > 0) {
            where.append("AND ISNULL(rev.avgRating, 0) >= ? ");
            params.add((double) minRating);
        }
    }

    private int bindParams(PreparedStatement ps, List<Object> params, int startIdx)
            throws SQLException {
        int idx = startIdx;
        for (Object p : params) {
            if (p instanceof String)
                ps.setNString(idx++, (String) p);
            else if (p instanceof Integer)
                ps.setInt(idx++, (Integer) p);
            else if (p instanceof Double)
                ps.setDouble(idx++, (Double) p);
        }
        return idx;
    }

    // ======== Private helpers ========

    private BookViewModel mapRow(ResultSet rs) throws SQLException {
        int yearVal = rs.getInt("publication_year");
        Integer publicationYear = rs.wasNull() ? null : yearVal;

        return new BookViewModel(
                rs.getInt("id"),
                rs.getString("title"),
                rs.getInt("author_id"),
                rs.getString("authorName"),
                rs.getInt("publisher_id"),
                rs.getString("publisherName"),
                rs.getInt("cat_id"),
                rs.getString("categoryName"),
                rs.getDouble("price"),
                rs.getInt("page_count"),
                rs.getString("status"),
                rs.getDouble("avgRating"),
                rs.getInt("reviewCount"),
                rs.getString("description"),
                rs.getString("cover_image"),
                publicationYear);
    }
}
