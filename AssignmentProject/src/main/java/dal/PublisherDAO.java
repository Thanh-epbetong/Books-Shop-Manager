package dal;

import Utils.DBContext;
import ViewModel.PublisherViewModel;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

public class PublisherDAO extends DBContext {

    private static final Logger LOGGER = Logger.getLogger(PublisherDAO.class.getName());
    public static final int PAGE_SIZE = 10;

    private static final String BASE_SQL = "SELECT p.id, p.name, p.address, p.phone, p.status, COUNT(b.id) AS bookCount "
            + "FROM Publishers p LEFT JOIN Books b ON b.publisher_id = p.id ";
    private static final String GROUP_ORDER = "GROUP BY p.id, p.name, p.address, p.phone, p.status ORDER BY p.id ";
    private static final String PAGE_CLAUSE = "OFFSET ? ROWS FETCH NEXT ? ROWS ONLY";

    public int getTotalCount(String keyword) {
        boolean hasKw = keyword != null && !keyword.isEmpty();
        String sql = hasKw
                ? "SELECT COUNT(*) FROM Publishers WHERE name LIKE ?"
                : "SELECT COUNT(*) FROM Publishers";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            if (hasKw) {
                ps.setNString(1, "%" + keyword + "%");
            }
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi getTotalCount", e);
        }
        return 0;
    }

    public List<PublisherViewModel> getAllPublishers(int page) {
        String sql = BASE_SQL + GROUP_ORDER + PAGE_CLAUSE;
        List<PublisherViewModel> list = new ArrayList<>();
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, (page - 1) * PAGE_SIZE);
            ps.setInt(2, PAGE_SIZE);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapRow(rs));
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi getAllPublishers: " + e.getMessage(), e);
        }
        return list;
    }

    public List<PublisherViewModel> searchPublishers(String keyword, int page) {
        String sql = BASE_SQL + "WHERE p.name LIKE ? " + GROUP_ORDER + PAGE_CLAUSE;
        List<PublisherViewModel> list = new ArrayList<>();
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setNString(1, "%" + keyword + "%");
            ps.setInt(2, (page - 1) * PAGE_SIZE);
            ps.setInt(3, PAGE_SIZE);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapRow(rs));
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi searchPublishers: " + e.getMessage(), e);
        }
        return list;
    }

    private PublisherViewModel mapRow(ResultSet rs) throws SQLException {
        return new PublisherViewModel(
                rs.getInt("id"),
                rs.getString("name"),
                rs.getString("address"),
                rs.getString("phone"),
                rs.getString("status"),
                rs.getInt("bookCount"));
    }

    public boolean addPublisher(String name, String phone, String address) {
        String sql = "INSERT INTO Publishers (name, address, phone, status) VALUES (?, ?, ?, N'ACTIVE')";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setNString(1, name);
            ps.setNString(2, address);
            ps.setNString(3, phone);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi addPublisher", e);
            return false;
        }
    }

    public boolean updatePublisher(int id, String name, String phone, String address) {
        String sql = "UPDATE Publishers SET name=?, address=?, phone=? WHERE id=?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setNString(1, name);
            ps.setNString(2, address);
            ps.setNString(3, phone);
            ps.setInt(4, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi updatePublisher id=" + id, e);
            return false;
        }
    }

    public boolean hidePublisher(int id) {
        return toggleStatus(id, "INACTIVE");
    }

    public boolean showPublisher(int id) {
        return toggleStatus(id, "ACTIVE");
    }

    private boolean toggleStatus(int id, String newStatus) {
        String sql = "UPDATE Publishers SET status = N'" + newStatus + "' WHERE id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi toggleStatus id=" + id, e);
            return false;
        }
    }

    /** Chỉ lấy nhà xuất bản ACTIVE — dùng cho dropdown */
    public List<PublisherViewModel> getActivePublishers() {
        List<PublisherViewModel> list = new ArrayList<>();
        String sql = "SELECT id, name, address, phone, status, 0 AS bookCount "
                + "FROM Publishers WHERE status = N'ACTIVE' ORDER BY name";
        try (PreparedStatement ps = connection.prepareStatement(sql);
                ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(new PublisherViewModel(
                        rs.getInt("id"),
                        rs.getString("name"),
                        rs.getString("address"),
                        rs.getString("phone"),
                        rs.getString("status"),
                        0));
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi getActivePublishers", e);
        }
        return list;
    }
}
