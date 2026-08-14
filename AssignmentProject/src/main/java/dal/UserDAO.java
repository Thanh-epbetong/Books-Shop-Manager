package dal;

import Utils.DBContext;
import Utils.PasswordUtil;
import ViewModel.UserViewModel;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

public class UserDAO extends DBContext {

    private static final Logger LOGGER = Logger.getLogger(UserDAO.class.getName());
    public static final int PAGE_SIZE = 10;

    // ======== Count helpers ========

    public int getTotalCount(String keyword, String statusFilter) {
        String where = buildWhere(keyword, statusFilter);
        String sql = "SELECT COUNT(*) FROM Users u" + where;
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            bindParams(ps, keyword, statusFilter, 1);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next())
                    return rs.getInt(1);
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi getTotalCount users", e);
        }
        return 0;
    }

    public int getActiveCount() {
        try (PreparedStatement ps = connection.prepareStatement(
                "SELECT COUNT(*) FROM Users WHERE is_active = 1");
                ResultSet rs = ps.executeQuery()) {
            if (rs.next())
                return rs.getInt(1);
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi getActiveCount", e);
        }
        return 0;
    }

    public int getLockedCount() {
        try (PreparedStatement ps = connection.prepareStatement(
                "SELECT COUNT(*) FROM Users WHERE is_active = 0");
                ResultSet rs = ps.executeQuery()) {
            if (rs.next())
                return rs.getInt(1);
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi getLockedCount", e);
        }
        return 0;
    }

    // ======== Query ========

    public List<UserViewModel> getUsers(String keyword, String statusFilter, int page) {
        String where = buildWhere(keyword, statusFilter);
        String sql = "SELECT u.id, u.username, u.email, u.full_name, u.phone_num, " +
                "u.role, u.is_active, u.created_at, " +
                "ISNULL(o.orderCount,0) AS orderCount, " +
                "ISNULL(o.totalSpent,0) AS totalSpent " +
                "FROM Users u " +
                "LEFT JOIN (SELECT user_id, " +
                "           COUNT(CASE WHEN status = 'DELIVERED' THEN 1 END) AS orderCount, " +
                "           SUM(CASE WHEN status = 'DELIVERED' THEN CAST(total_amount AS FLOAT) ELSE 0 END) AS totalSpent " +
                "           FROM Orders GROUP BY user_id) o ON o.user_id = u.id" +
                where +
                " ORDER BY u.id DESC " +
                "OFFSET ? ROWS FETCH NEXT ? ROWS ONLY";

        List<UserViewModel> list = new ArrayList<>();
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            int idx = bindParams(ps, keyword, statusFilter, 1);
            ps.setInt(idx++, (page - 1) * PAGE_SIZE);
            ps.setInt(idx, PAGE_SIZE);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next())
                    list.add(mapRow(rs));
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi getUsers", e);
        }
        return list;
    }

    // ======== Uniqueness checks ========

    public boolean isUsernameTaken(String username) {
        return existsBy("username", username);
    }

    public boolean isEmailTaken(String email) {
        return existsBy("email", email);
    }

    public boolean isPhoneNumTaken(String phoneNum) {
        if (phoneNum == null || phoneNum.isBlank())
            return false;
        return existsBy("phone_num", phoneNum);
    }

    private boolean existsBy(String column, String value) {
        String sql = "SELECT 1 FROM Users WHERE " + column + " = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setNString(1, value.trim());
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (SQLException e) {
            LOGGER.log(Level.WARNING, "Lỗi existsBy " + column, e);
            return false;
        }
    }

    public boolean isEmailTakenByOther(String email, int excludeId) {
        return existsByOther("email", email, excludeId);
    }

    public boolean isPhoneNumTakenByOther(String phoneNum, int excludeId) {
        if (phoneNum == null || phoneNum.isBlank())
            return false;
        return existsByOther("phone_num", phoneNum, excludeId);
    }

    private boolean existsByOther(String column, String value, int excludeId) {
        String sql = "SELECT 1 FROM Users WHERE " + column + " = ? AND id != ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setNString(1, value.trim());
            ps.setInt(2, excludeId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (SQLException e) {
            LOGGER.log(Level.WARNING, "Lỗi existsByOther " + column, e);
            return false;
        }
    }

    // ======== CRUD ========

    public boolean addUser(String username, String password, String email,
            String fullName, String phoneNum, String role) {
        String sql = "INSERT INTO Users (username, password, email, full_name, phone_num, role) " +
                "VALUES (?, ?, ?, ?, ?, ?)";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setNString(1, username.trim());
            ps.setNString(2, PasswordUtil.hash(password)); // Mã hóa trước khi lưu
            ps.setNString(3, email);
            ps.setNString(4, fullName);
            ps.setNString(5, phoneNum.isBlank() ? null : phoneNum);
            ps.setNString(6, role);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi addUser", e);
            return false;
        }
    }

    /**
     * Tìm user theo username — dùng khi xác thực đăng nhập.
     * Hỗ trợ cả plain-text cũ (migration) và hash mới.
     * 
     * @return UserViewModel nếu tìm thấy và password khớp, null nếu không
     */
    public UserViewModel authenticate(String username, String plainPassword) {
        String sql = "SELECT id, username, password, email, full_name, phone_num, role, is_active, created_at " +
                "FROM Users WHERE username = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setNString(1, username.trim());
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    String stored = rs.getString("password");
                    boolean match;
                    // Hỗ trợ migration: nếu chưa hash (không có '$') thì so sánh thẳng
                    if (PasswordUtil.isPlainText(stored)) {
                        match = stored.equals(plainPassword);
                        if (match) {
                            // Tự động nâng cấp lên hash
                            upgradePassword(rs.getInt("id"), plainPassword);
                        }
                    } else {
                        match = PasswordUtil.verify(plainPassword, stored);
                    }
                    if (match) {
                        return new UserViewModel(
                                rs.getInt("id"),
                                rs.getString("username"),
                                rs.getString("email"),
                                rs.getString("full_name"),
                                rs.getString("phone_num"),
                                rs.getString("role"),
                                rs.getBoolean("is_active"),
                                rs.getTimestamp("created_at"),
                                0, 0.0);
                    }
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi authenticate username=" + username, e);
        }
        return null;
    }

    /** Nâng cấp plain-text password lên hash sau lần đăng nhập thành công */
    private void upgradePassword(int userId, String plainPassword) {
        try (PreparedStatement ps = connection.prepareStatement(
                "UPDATE Users SET password=? WHERE id=?")) {
            ps.setNString(1, PasswordUtil.hash(plainPassword));
            ps.setInt(2, userId);
            ps.executeUpdate();
            LOGGER.info("Tự động nâng cấp password hash cho user id=" + userId);
        } catch (SQLException e) {
            LOGGER.log(Level.WARNING, "Không thể nâng cấp password hash", e);
        }
    }

    /**
     * Tìm user theo email (dùng cho quên mật khẩu).
     * 
     * @return UserViewModel hoặc null nếu không tìm thấy / tài khoản bị khóa.
     */
    public UserViewModel getUserByEmail(String email) {
        String sql = "SELECT id, username, email, full_name, phone_num, role, is_active, created_at " +
                "FROM Users WHERE email = ? AND is_active = 1";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setNString(1, email.trim());
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new UserViewModel(
                            rs.getInt("id"),
                            rs.getString("username"),
                            rs.getString("email"),
                            rs.getString("full_name"),
                            rs.getString("phone_num"),
                            rs.getString("role"),
                            rs.getBoolean("is_active"),
                            rs.getTimestamp("created_at"),
                            0, 0.0);
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi getUserByEmail email=" + email, e);
        }
        return null;
    }

    /**
     * Đặt lại mật khẩu: lưu hash của tempPassword vào DB.
     * 
     * @param userId       ID user cần reset
     * @param tempPassword mật khẩu tạm thời (plain-text, sẽ được hash trước khi
     *                     lưu)
     * @return true nếu thành công
     */
    public boolean resetPasswordByEmail(int userId, String tempPassword) {
        return changePassword(userId, PasswordUtil.hash(tempPassword));
    }

    /** Toggle is_active: 1→0, 0→1 */
    public boolean toggleActive(int id) {
        String sql = "UPDATE Users SET is_active = CASE WHEN is_active=1 THEN 0 ELSE 1 END WHERE id=?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi toggleActive user id=" + id, e);
            return false;
        }
    }

    /** Cập nhật thông tin người dùng (không đổi password) */
    public boolean updateUser(int id, String email, String fullName, String phoneNum, String role) {
        String sql = "UPDATE Users SET email=?, full_name=?, phone_num=?, role=? WHERE id=?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setNString(1, email);
            ps.setNString(2, fullName);
            ps.setNString(3, phoneNum.isBlank() ? null : phoneNum);
            ps.setNString(4, role);
            ps.setInt(5, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi updateUser id=" + id, e);
            return false;
        }
    }

    // ======== Private helpers ========

    private String buildWhere(String keyword, String statusFilter) {
        List<String> conditions = new ArrayList<>();
        boolean hasKw = keyword != null && !keyword.trim().isEmpty();
        if (hasKw)
            conditions.add("(u.full_name LIKE ? OR u.email LIKE ? OR u.username LIKE ?)");
        if ("active".equalsIgnoreCase(statusFilter))
            conditions.add("u.is_active = 1");
        else if ("locked".equalsIgnoreCase(statusFilter))
            conditions.add("u.is_active = 0");

        return conditions.isEmpty() ? "" : " WHERE " + String.join(" AND ", conditions);
    }

    /** Bind keyword params và trả về idx tiếp theo */
    private int bindParams(PreparedStatement ps, String keyword,
            String statusFilter, int startIdx) throws SQLException {
        int idx = startIdx;
        boolean hasKw = keyword != null && !keyword.trim().isEmpty();
        if (hasKw) {
            String kw = "%" + keyword.trim() + "%";
            ps.setNString(idx++, kw);
            ps.setNString(idx++, kw);
            ps.setNString(idx++, kw);
        }
        return idx;
    }

    private UserViewModel mapRow(ResultSet rs) throws SQLException {
        return new UserViewModel(
                rs.getInt("id"),
                rs.getString("username"),
                rs.getString("email"),
                rs.getString("full_name"),
                rs.getString("phone_num"),
                rs.getString("role"),
                rs.getBoolean("is_active"),
                rs.getTimestamp("created_at"),
                rs.getInt("orderCount"),
                rs.getDouble("totalSpent"));
    }

    /** Lấy user theo ID (dùng cho profile page) */
    public UserViewModel getUserById(int id) {
        String sql = "SELECT id, username, email, full_name, phone_num, role, is_active, created_at " +
                "FROM Users WHERE id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new UserViewModel(
                            rs.getInt("id"), rs.getString("username"),
                            rs.getNString("email"), rs.getNString("full_name"),
                            rs.getString("phone_num"), rs.getString("role"),
                            rs.getBoolean("is_active"), rs.getTimestamp("created_at"), 0, 0.0);
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi getUserById id=" + id, e);
        }
        return null;
    }

    /** Cập nhật thông tin cá nhân */
    public boolean updateInfo(int id, String fullName, String email, String phoneNum) {
        String sql = "UPDATE Users SET full_name=?, email=?, phone_num=? WHERE id=?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setNString(1, fullName);
            ps.setNString(2, email);
            ps.setNString(3, phoneNum == null || phoneNum.isBlank() ? null : phoneNum);
            ps.setInt(4, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi updateInfo id=" + id, e);
            return false;
        }
    }

    /** Đổi mật khẩu — caller đã hash trước khi gọi */
    public boolean changePassword(int id, String hashedPassword) {
        String sql = "UPDATE Users SET password=? WHERE id=?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setNString(1, hashedPassword);
            ps.setInt(2, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi changePassword id=" + id, e);
            return false;
        }
    }
}
