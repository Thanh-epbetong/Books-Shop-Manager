package dal;

import Utils.DBContext;
import ViewModel.AuthorViewModel;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

public class AuthorDAO extends DBContext {

    private static final Logger LOGGER = Logger.getLogger(AuthorDAO.class.getName());
    public static final int PAGE_SIZE = 10;

    private static final String BASE_SQL = "SELECT a.id, a.name, a.bio, a.nationality, a.status, COUNT(b.id) AS bookCount "
            +
            "FROM Authors a LEFT JOIN Books b ON b.author_id = a.id ";
    private static final String GROUP_ORDER = "GROUP BY a.id, a.name, a.bio, a.nationality, a.status ORDER BY a.id ";
    private static final String PAGE_CLAUSE = "OFFSET ? ROWS FETCH NEXT ? ROWS ONLY";

    // -------- Count --------
    public int getTotalCount(String keyword) {
        boolean hasKw = keyword != null && !keyword.isEmpty();
        String sql = hasKw
                ? "SELECT COUNT(*) FROM Authors WHERE name LIKE ?"
                : "SELECT COUNT(*) FROM Authors";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            if (hasKw)
                ps.setNString(1, "%" + keyword + "%");
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next())
                    return rs.getInt(1);
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi getTotalCount", e);
        }
        return 0;
    }

    // -------- Query (phân trang) --------
    public List<AuthorViewModel> getAllAuthors(int page) {
        String sql = BASE_SQL + GROUP_ORDER + PAGE_CLAUSE;
        List<AuthorViewModel> list = new ArrayList<>();
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, (page - 1) * PAGE_SIZE);
            ps.setInt(2, PAGE_SIZE);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next())
                    list.add(mapRow(rs));
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi getAllAuthors: " + e.getMessage(), e);
        }
        return list;
    }

    public List<AuthorViewModel> searchAuthors(String keyword, int page) {
        String sql = BASE_SQL + "WHERE a.name LIKE ? " + GROUP_ORDER + PAGE_CLAUSE;
        List<AuthorViewModel> list = new ArrayList<>();
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setNString(1, "%" + keyword + "%");
            ps.setInt(2, (page - 1) * PAGE_SIZE);
            ps.setInt(3, PAGE_SIZE);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next())
                    list.add(mapRow(rs));
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi searchAuthors: " + e.getMessage(), e);
        }
        return list;
    }

    // -------- CRUD --------
    public boolean addAuthor(String name, String bio, String nationality) {
        String sql = "INSERT INTO Authors (name, bio, nationality, status) VALUES (?, ?, ?, N'ACTIVE')";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setNString(1, name);
            ps.setNString(2, bio);
            ps.setNString(3, nationality);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi addAuthor", e);
            return false;
        }
    }

    public boolean updateAuthor(int id, String name, String bio, String nationality) {
        String sql = "UPDATE Authors SET name = ?, bio = ?, nationality = ? WHERE id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setNString(1, name);
            ps.setNString(2, bio);
            ps.setNString(3, nationality);
            ps.setInt(4, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi updateAuthor id=" + id, e);
            return false;
        }
    }

    public boolean hideAuthor(int id) {
        return toggleStatus(id, "INACTIVE");
    }

    public boolean showAuthor(int id) {
        return toggleStatus(id, "ACTIVE");
    }

    private boolean toggleStatus(int id, String newStatus) {
        String sql = "UPDATE Authors SET status = N'" + newStatus + "' WHERE id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi toggleStatus id=" + id, e);
            return false;
        }
    }

    private AuthorViewModel mapRow(ResultSet rs) throws SQLException {
        return new AuthorViewModel(
                rs.getInt("id"),
                rs.getString("name"),
                rs.getString("bio"),
                rs.getString("nationality"),
                rs.getString("status"),
                rs.getInt("bookCount"));
    }

    /** Chỉ lấy tác giả ACTIVE — dùng cho dropdown */
    public List<AuthorViewModel> getActiveAuthors() {
        List<AuthorViewModel> list = new ArrayList<>();
        String sql = "SELECT id, name, bio, nationality, status, 0 AS bookCount "
                + "FROM Authors WHERE status = N'ACTIVE' ORDER BY name";
        try (PreparedStatement ps = connection.prepareStatement(sql);
                ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(new AuthorViewModel(
                        rs.getInt("id"),
                        rs.getString("name"),
                        rs.getString("bio"),
                        rs.getString("nationality"),
                        rs.getString("status"),
                        0));
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi getActiveAuthors", e);
        }
        return list;
    }
}
