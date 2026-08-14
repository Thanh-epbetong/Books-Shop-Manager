package dal;

import Utils.DBContext;
import ViewModel.CartItemViewModel;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

public class CartDAO extends DBContext {

    private static final Logger LOGGER = Logger.getLogger(CartDAO.class.getName());

    /** Lấy cart_id của user, tạo mới nếu chưa có. */
    public int getOrCreateCart(int userId) {
        String sel = "SELECT id FROM Carts WHERE user_id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sel)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next())
                    return rs.getInt(1);
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi getCart userId=" + userId, e);
        }

        String ins = "INSERT INTO Carts (user_id) OUTPUT INSERTED.id VALUES (?)";
        try (PreparedStatement ps = connection.prepareStatement(ins)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next())
                    return rs.getInt(1);
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi createCart userId=" + userId, e);
        }
        return -1;
    }

    /** Lấy tất cả sản phẩm trong giỏ (JOIN Books, Authors, Publishers). */
    public List<CartItemViewModel> getCartItems(int cartId) {
        String sql = "SELECT ci.book_id, b.title, " +
                "ISNULL(a.name,'') AS author_name, " +
                "ISNULL(p.name,'') AS publisher_name, " +
                "ISNULL(b.cover_image,'') AS cover_image, " +
                "ci.price_at_add, ci.quantity " +
                "FROM CartItems ci " +
                "JOIN Books b ON b.id = ci.book_id " +
                "LEFT JOIN Authors a ON a.id = b.author_id " +
                "LEFT JOIN Publishers p ON p.id = b.publisher_id " +
                "WHERE ci.cart_id = ? " +
                "ORDER BY ci.created_at DESC";
        List<CartItemViewModel> list = new ArrayList<>();
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, cartId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(new CartItemViewModel(
                            rs.getInt("book_id"),
                            rs.getString("title"),
                            rs.getString("author_name"),
                            rs.getString("publisher_name"),
                            rs.getString("cover_image"),
                            rs.getDouble("price_at_add"),
                            rs.getInt("quantity")));
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi getCartItems cartId=" + cartId, e);
        }
        return list;
    }

    /** Thêm sản phẩm (hoặc cộng thêm số lượng nếu đã có). */
    public boolean addOrUpdateItem(int cartId, int bookId, double price, int qty) {
        // Kiểm tra đã có chưa
        String chk = "SELECT quantity FROM CartItems WHERE cart_id=? AND book_id=?";
        try (PreparedStatement ps = connection.prepareStatement(chk)) {
            ps.setInt(1, cartId);
            ps.setInt(2, bookId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    // Đã có → cộng thêm
                    int newQty = rs.getInt("quantity") + qty;
                    return updateQuantity(cartId, bookId, newQty);
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi check CartItem", e);
        }

        // Chưa có → insert mới
        String ins = "INSERT INTO CartItems (cart_id, book_id, quantity, price_at_add) VALUES (?,?,?,?)";
        try (PreparedStatement ps = connection.prepareStatement(ins)) {
            ps.setInt(1, cartId);
            ps.setInt(2, bookId);
            ps.setInt(3, qty);
            ps.setBigDecimal(4, java.math.BigDecimal.valueOf(price));
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi insertCartItem", e);
        }
        return false;
    }

    /** Cập nhật số lượng. */
    public boolean updateQuantity(int cartId, int bookId, int qty) {
        String sql = "UPDATE CartItems SET quantity=? WHERE cart_id=? AND book_id=?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, qty);
            ps.setInt(2, cartId);
            ps.setInt(3, bookId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi updateQuantity", e);
        }
        return false;
    }

    /** Xóa 1 sản phẩm khỏi giỏ. */
    public boolean removeItem(int cartId, int bookId) {
        String sql = "DELETE FROM CartItems WHERE cart_id=? AND book_id=?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, cartId);
            ps.setInt(2, bookId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi removeItem", e);
        }
        return false;
    }

    /** Tổng số lượng sản phẩm (sum of quantity) trong giỏ. */
    public int getCartItemCount(int cartId) {
        String sql = "SELECT ISNULL(SUM(quantity),0) FROM CartItems WHERE cart_id=?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, cartId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next())
                    return rs.getInt(1);
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi getCartItemCount", e);
        }
        return 0;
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
}
