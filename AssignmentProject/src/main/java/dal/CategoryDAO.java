package dal;

import Utils.DBContext;
import ViewModel.CategoryViewModel;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

public class CategoryDAO extends DBContext {

    private static final Logger LOGGER = Logger.getLogger(CategoryDAO.class.getName());

    public List<CategoryViewModel> getAllCategories() {
        List<CategoryViewModel> list = new ArrayList<>();
        String sql = "SELECT c.id, c.name, c.description, c.status, "
                + "       COUNT(b.id) AS bookCount "
                + "FROM Categories c "
                + "LEFT JOIN Books b ON b.cat_id = c.id "
                + "GROUP BY c.id, c.name, c.description, c.status "
                + "ORDER BY c.id";
        try (PreparedStatement ps = connection.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(new CategoryViewModel(
                        rs.getInt("id"),
                        rs.getString("name"),
                        rs.getString("description"),
                        rs.getString("status"),
                        rs.getInt("bookCount")));
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi getAllCategories", e);
        }
        return list;
    }

    public List<CategoryViewModel> searchCategories(String keyword) {
        List<CategoryViewModel> list = new ArrayList<>();
        String sql = "SELECT c.id, c.name, c.description, c.status, "
                + "       COUNT(b.id) AS bookCount "
                + "FROM Categories c "
                + "LEFT JOIN Books b ON b.cat_id = c.id "
                + "WHERE c.name LIKE ? "
                + "GROUP BY c.id, c.name, c.description, c.status "
                + "ORDER BY c.id";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setNString(1, "%" + keyword + "%");
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(new CategoryViewModel(
                            rs.getInt("id"),
                            rs.getString("name"),
                            rs.getString("description"),
                            rs.getString("status"),
                            rs.getInt("bookCount")));
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi searchCategories", e);
        }
        return list;
    }

    public boolean addCategory(String name, String description) {
        String sql = "INSERT INTO Categories (name, description, status) VALUES (?, ?, N'ACTIVE')";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setNString(1, name);
            ps.setNString(2, description);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi addCategory", e);
            return false;
        }
    }

    public boolean updateCategory(int id, String name, String description) {
        String sql = "UPDATE Categories SET name = ?, description = ? WHERE id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setNString(1, name);
            ps.setNString(2, description);
            ps.setInt(3, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi updateCategory id=" + id, e);
            return false;
        }
    }

    public boolean hideCategory(int id) {
        String sql = "UPDATE Categories SET status = N'INACTIVE' WHERE id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi hideCategory id=" + id, e);
            return false;
        }
    }

    public boolean showCategory(int id) {
        String sql = "UPDATE Categories SET status = N'ACTIVE' WHERE id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi showCategory id=" + id, e);
            return false;
        }
    }

    /** Chỉ lấy danh mục ACTIVE — dùng cho dropdown */
    public List<CategoryViewModel> getActiveCategories() {
        List<CategoryViewModel> list = new ArrayList<>();
        String sql = "SELECT id, name, description, status, 0 AS bookCount "
                + "FROM Categories WHERE status = N'ACTIVE' ORDER BY name";
        try (PreparedStatement ps = connection.prepareStatement(sql);
                ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(new CategoryViewModel(
                        rs.getInt("id"),
                        rs.getString("name"),
                        rs.getString("description"),
                        rs.getString("status"),
                        0));
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi getActiveCategories", e);
        }
        return list;
    }
}
