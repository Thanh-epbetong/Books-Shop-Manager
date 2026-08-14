package dal;

import Utils.DBContext;
import ViewModel.OrderDetailViewModel;
import ViewModel.OrderItemDetailViewModel;
import ViewModel.OrderViewModel;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

public class OrderDAO extends DBContext {

    private static final Logger LOGGER = Logger.getLogger(OrderDAO.class.getName());
    public static final int PAGE_SIZE = 10;

    // ======== Count helpers ========

    public int getTotalCount(String keyword, String statusFilter) {
        String where = buildWhere(keyword, statusFilter);
        String sql = "SELECT COUNT(*) FROM Orders o LEFT JOIN Users u ON u.id = o.user_id" + where;
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            bindParams(ps, keyword, statusFilter, 1);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next())
                    return rs.getInt(1);
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi getTotalCount orders", e);
        }
        return 0;
    }

    /** Đếm theo từng status để hiển thị số lượng trên filter tabs */
    public int countByStatus(String status) {
        String sql = "SELECT COUNT(*) FROM Orders WHERE status = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, status);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next())
                    return rs.getInt(1);
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi countByStatus=" + status, e);
        }
        return 0;
    }

    // ======== List ========

    public List<OrderViewModel> getOrders(String keyword, String statusFilter, int page) {
        String where = buildWhere(keyword, statusFilter);
        String sql = "SELECT o.id, u.full_name, u.email, " +
                "       ISNULL(i.cnt, 0) AS itemCount, " +
                "       o.total_amount, o.order_date, o.status " +
                "FROM Orders o " +
                "LEFT JOIN Users u ON u.id = o.user_id " +
                "LEFT JOIN (SELECT order_id, SUM(quantity) AS cnt FROM OrderItems GROUP BY order_id) i " +
                "    ON i.order_id = o.id" +
                where +
                " ORDER BY o.order_date DESC " +
                " OFFSET ? ROWS FETCH NEXT ? ROWS ONLY";

        List<OrderViewModel> list = new ArrayList<>();
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            int idx = bindParams(ps, keyword, statusFilter, 1);
            ps.setInt(idx, (page - 1) * PAGE_SIZE);
            ps.setInt(idx + 1, PAGE_SIZE);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapRow(rs));
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi getOrders", e);
        }
        return list;
    }

    // ======== Update status ========

    public boolean updateStatus(int id, String newStatus) {
        String sql = "UPDATE Orders SET status = ? WHERE id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, newStatus);
            ps.setInt(2, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi updateStatus order id=" + id, e);
            return false;
        }
    }

    // ======== Order Detail ========

    /**
     * Lấy chi tiết 1 đơn hàng: thông tin order, khách hàng, và tất cả items.
     * Trả về null nếu không tìm thấy.
     */
    public OrderDetailViewModel getOrderDetail(int orderId) {
        // 1. Order header + customer
        String sqlHeader = "SELECT o.id, o.status, o.order_date, o.total_amount, o.shipping_address, o.note, " +
                "       u.full_name, u.email, u.phone_num " +
                "FROM Orders o " +
                "LEFT JOIN Users u ON u.id = o.user_id " +
                "WHERE o.id = ?";

        String customerName = null, customerEmail = null, customerPhone = null;
        String status = null, shippingAddress = null, note = null;
        Timestamp orderDate = null;
        java.math.BigDecimal totalAmount = null;
        int id = 0;

        try (PreparedStatement ps = connection.prepareStatement(sqlHeader)) {
            ps.setInt(1, orderId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    id = rs.getInt("id");
                    status = rs.getString("status");
                    orderDate = rs.getTimestamp("order_date");
                    totalAmount = rs.getBigDecimal("total_amount");
                    shippingAddress = rs.getNString("shipping_address");
                    note = rs.getNString("note");
                    customerName = rs.getNString("full_name");
                    customerEmail = rs.getNString("email");
                    customerPhone = rs.getString("phone_num");
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi getOrderDetail header id=" + orderId, e);
            return null;
        }
        if (id == 0)
            return null;

        // 2. Order items with book + author info
        String sqlItems = "SELECT oi.id, oi.book_id, oi.quantity, oi.price_at_purchase, " +
                "       b.title AS bookTitle, a.name AS authorName, b.cover_image " +
                "FROM OrderItems oi " +
                "LEFT JOIN Books   b ON b.id = oi.book_id " +
                "LEFT JOIN Authors a ON a.id = b.author_id " +
                "WHERE oi.order_id = ? " +
                "ORDER BY oi.id";

        List<OrderItemDetailViewModel> items = new ArrayList<>();
        try (PreparedStatement ps = connection.prepareStatement(sqlItems)) {
            ps.setInt(1, orderId);
            try (ResultSet rs = ps.executeQuery()) {
                int row = 1;
                while (rs.next()) {
                    items.add(new OrderItemDetailViewModel(
                            row++,
                            rs.getInt("id"),
                            rs.getInt("book_id"),
                            rs.getNString("bookTitle"),
                            rs.getNString("authorName"),
                            rs.getString("cover_image"),
                            rs.getInt("quantity"),
                            rs.getBigDecimal("price_at_purchase")));
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi getOrderDetail items id=" + orderId, e);
        }

        return new OrderDetailViewModel(id, status, orderDate, totalAmount,
                shippingAddress, note, customerName, customerEmail, customerPhone, items);
    }

    // ======== Private helpers ========

    private OrderViewModel mapRow(ResultSet rs) throws SQLException {
        return new OrderViewModel(
                rs.getInt("id"),
                rs.getNString("full_name"),
                rs.getNString("email"),
                rs.getInt("itemCount"),
                rs.getBigDecimal("total_amount"),
                rs.getTimestamp("order_date"),
                rs.getString("status"));
    }

    /** Xây WHERE clause cho search + filter */
    private String buildWhere(String keyword, String statusFilter) {
        StringBuilder sb = new StringBuilder(" WHERE 1=1");
        if (keyword != null && !keyword.isBlank()) {
            // Tìm theo mã đơn (số) hoặc tên khách hàng / email
            sb.append(" AND (CAST(o.id AS NVARCHAR) LIKE ? OR u.full_name LIKE ? OR u.email LIKE ?)");
        }
        if (statusFilter != null && !statusFilter.isBlank()) {
            sb.append(" AND o.status = ?");
        }
        return sb.toString();
    }

    /** Bind params và trả về index tiếp theo */
    private int bindParams(PreparedStatement ps, String keyword, String statusFilter, int start) throws SQLException {
        int i = start;
        if (keyword != null && !keyword.isBlank()) {
            String like = "%" + keyword.trim() + "%";
            ps.setNString(i++, like);
            ps.setNString(i++, like);
            ps.setNString(i++, like);
        }
        if (statusFilter != null && !statusFilter.isBlank()) {
            ps.setString(i++, statusFilter);
        }
        return i;
    }

    // ======== Customer-facing (profile page) ========

    /** Tất cả đơn hàng của 1 user, mới nhất trước */
    public List<OrderViewModel> getOrdersByUserId(int userId) {
        String sql = "SELECT o.id, u.full_name, u.email, " +
                "       ISNULL(i.cnt, 0) AS itemCount, " +
                "       o.total_amount, o.order_date, o.status " +
                "FROM Orders o " +
                "LEFT JOIN Users u ON u.id = o.user_id " +
                "LEFT JOIN (SELECT order_id, SUM(quantity) AS cnt FROM OrderItems GROUP BY order_id) i " +
                "    ON i.order_id = o.id " +
                "WHERE o.user_id = ? " +
                "ORDER BY o.order_date DESC";

        List<OrderViewModel> list = new ArrayList<>();
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next())
                    list.add(mapRow(rs));
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi getOrdersByUserId uid=" + userId, e);
        }
        return list;
    }

    /** Chi tiết đơn hàng — kiểm tra quyền owner */
    public OrderDetailViewModel getOrderDetailForUser(int orderId, int userId) {
        OrderDetailViewModel detail = getOrderDetail(orderId);
        if (detail == null)
            return null;
        // security: only return if order belongs to this user
        String sql = "SELECT 1 FROM Orders WHERE id=? AND user_id=?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, orderId);
            ps.setInt(2, userId);
            try (ResultSet rs = ps.executeQuery()) {
                if (!rs.next())
                    return null;
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi security check order id=" + orderId, e);
            return null;
        }
        return detail;
    }

    /** Hủy đơn hàng — chỉ khi status = PENDING và thuộc user */
    public boolean cancelOrder(int orderId, int userId) {
        String sql = "UPDATE Orders SET status='CANCELLED' WHERE id=? AND user_id=? AND status='PENDING'";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, orderId);
            ps.setInt(2, userId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi cancelOrder id=" + orderId, e);
            return false;
        }
    }

    // ======== Checkout ========

    /**
     * Tạo đơn hàng mới, trả về id đơn hàng (OUTPUT INSERTED.id).
     * userId = 0 nghĩa là guest (user_id = NULL trong DB).
     */
    public int createOrder(int userId, String shippingAddress, String note, java.math.BigDecimal totalAmount) {
        String sql = "INSERT INTO Orders (user_id, order_date, total_amount, shipping_address, note, status) " +
                "OUTPUT INSERTED.id " +
                "VALUES (?, GETDATE(), ?, ?, ?, 'PENDING')";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            if (userId > 0)
                ps.setInt(1, userId);
            else
                ps.setNull(1, java.sql.Types.INTEGER);
            ps.setBigDecimal(2, totalAmount);
            ps.setNString(3, shippingAddress);
            ps.setNString(4, note != null ? note : "");
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next())
                    return rs.getInt(1);
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi createOrder", e);
        }
        return -1;
    }

    /**
     * Tạo các OrderItems từ danh sách CartItemViewModel.
     */
    public boolean createOrderItems(int orderId, java.util.List<ViewModel.CartItemViewModel> items) {
        String sql = "INSERT INTO OrderItems (order_id, book_id, quantity, price_at_purchase) VALUES (?,?,?,?)";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            for (ViewModel.CartItemViewModel item : items) {
                ps.setInt(1, orderId);
                ps.setInt(2, item.getBookId());
                ps.setInt(3, item.getQuantity());
                ps.setBigDecimal(4, java.math.BigDecimal.valueOf(item.getPrice()));
                ps.addBatch();
            }
            ps.executeBatch();
            return true;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi createOrderItems orderId=" + orderId, e);
            return false;
        }
    }

    /** Xóa tất cả CartItems sau khi đặt hàng thành công */
    public boolean clearCartAfterOrder(int cartId) {
        String sql = "DELETE FROM CartItems WHERE cart_id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, cartId);
            ps.executeUpdate();
            return true;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi clearCartAfterOrder cartId=" + cartId, e);
            return false;
        }
    }

    // ======== Dashboard stats ========

    /** Tổng doanh thu từ các đơn DELIVERED */
    public double getTotalRevenue() {
        String sql = "SELECT ISNULL(SUM(CAST(total_amount AS FLOAT)), 0) FROM Orders WHERE status = 'DELIVERED'";
        try (PreparedStatement ps = connection.prepareStatement(sql);
                ResultSet rs = ps.executeQuery()) {
            if (rs.next())
                return rs.getDouble(1);
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi getTotalRevenue", e);
        }
        return 0;
    }

    /** Tổng số đơn hàng */
    public int countAllOrders() {
        String sql = "SELECT COUNT(*) FROM Orders";
        try (PreparedStatement ps = connection.prepareStatement(sql);
                ResultSet rs = ps.executeQuery()) {
            if (rs.next())
                return rs.getInt(1);
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi countAllOrders", e);
        }
        return 0;
    }

    /** 5 đơn hàng gần nhất */
    public List<OrderViewModel> getRecentOrders(int limit) {
        String sql = "SELECT TOP(" + limit + ") o.id, u.full_name, u.email, " +
                "       ISNULL(i.cnt, 0) AS itemCount, " +
                "       o.total_amount, o.order_date, o.status " +
                "FROM Orders o " +
                "LEFT JOIN Users u ON u.id = o.user_id " +
                "LEFT JOIN (SELECT order_id, SUM(quantity) AS cnt FROM OrderItems GROUP BY order_id) i " +
                "    ON i.order_id = o.id " +
                "ORDER BY o.order_date DESC";
        List<OrderViewModel> list = new ArrayList<>();
        try (PreparedStatement ps = connection.prepareStatement(sql);
                ResultSet rs = ps.executeQuery()) {
            while (rs.next())
                list.add(mapRow(rs));
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi getRecentOrders", e);
        }
        return list;
    }

    /**
     * Doanh thu theo tháng trong năm hiện tại (chỉ đơn DELIVERED).
     * Trả về mảng double[12], index 0 = tháng 1.
     */
    public double[] getMonthlyRevenue() {
        double[] result = new double[12];
        String sql = "SELECT MONTH(order_date) AS m, " +
                "       SUM(CAST(total_amount AS FLOAT)) AS rev " +
                "FROM Orders " +
                "WHERE status = 'DELIVERED' AND YEAR(order_date) = YEAR(GETDATE()) " +
                "GROUP BY MONTH(order_date)";
        try (PreparedStatement ps = connection.prepareStatement(sql);
                ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                int m = rs.getInt("m");
                if (m >= 1 && m <= 12)
                    result[m - 1] = rs.getDouble("rev");
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi getMonthlyRevenue", e);
        }
        return result;
    }

    /**
     * Số lượng sách bán được theo danh mục (từ các đơn DELIVERED).
     * Trả về list của String[2]: [categoryName, count].
     */
    public List<String[]> getCategorySales() {
        String sql = "SELECT TOP 6 c.name, SUM(oi.quantity) AS cnt " +
                "FROM OrderItems oi " +
                "JOIN Orders o ON o.id = oi.order_id " +
                "JOIN Books b ON b.id = oi.book_id " +
                "JOIN Categories c ON c.id = b.cat_id " +
                "WHERE o.status = 'DELIVERED' " +
                "GROUP BY c.name " +
                "ORDER BY cnt DESC";
        List<String[]> list = new ArrayList<>();
        try (PreparedStatement ps = connection.prepareStatement(sql);
                ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(new String[] { rs.getNString("name"), String.valueOf(rs.getInt("cnt")) });
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi getCategorySales", e);
        }
        return list;
    }
}
