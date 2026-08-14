package dal;

import Utils.DBContext;
import ViewModel.ReviewStatsViewModel;
import ViewModel.ReviewViewModel;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

public class ReviewDAO extends DBContext {

    private static final Logger LOGGER = Logger.getLogger(ReviewDAO.class.getName());

    /**
     * Lấy danh sách review theo book_id, sắp xếp mới nhất trước.
     */
    public List<ReviewViewModel> getReviewsByBookId(int bookId) {
        String sql = "SELECT r.id, ISNULL(u.full_name, N'Khách hàng') AS userName, " +
                "       r.rating, r.comment, r.created_at " +
                "FROM Reviews r " +
                "LEFT JOIN Users u ON u.id = r.user_id " +
                "WHERE r.book_id = ? " +
                "ORDER BY r.created_at DESC";

        List<ReviewViewModel> list = new ArrayList<>();
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, bookId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(new ReviewViewModel(
                            rs.getInt("id"),
                            rs.getString("userName"),
                            rs.getInt("rating"),
                            rs.getString("comment"),
                            rs.getTimestamp("created_at")));
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi getReviewsByBookId bookId=" + bookId, e);
        }
        return list;
    }

    /**
     * Tính toán thống kê review (avgRating, totalCount, phân phối sao) cho một cuốn
     * sách.
     */
    public ReviewStatsViewModel getReviewStats(int bookId) {
        // 1) aggregate
        String aggSql = "SELECT COUNT(*) AS total, " +
                "       AVG(CAST(rating AS FLOAT)) AS avg " +
                "FROM Reviews WHERE book_id = ?";

        // 2) distribution per star level
        String distSql = "SELECT rating, COUNT(*) AS cnt " +
                "FROM Reviews WHERE book_id = ? " +
                "GROUP BY rating";

        int total = 0;
        double avg = 0.0;
        int[] dist = new int[5]; // index 0 = 5-star, index 4 = 1-star

        try (PreparedStatement ps = connection.prepareStatement(aggSql)) {
            ps.setInt(1, bookId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    total = rs.getInt("total");
                    avg = rs.getDouble("avg");
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi getReviewStats agg bookId=" + bookId, e);
        }

        try (PreparedStatement ps = connection.prepareStatement(distSql)) {
            ps.setInt(1, bookId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    int star = rs.getInt("rating"); // 1–5
                    int cnt = rs.getInt("cnt");
                    if (star >= 1 && star <= 5) {
                        dist[5 - star] = cnt; // 5-star → index 0
                    }
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi getReviewStats dist bookId=" + bookId, e);
        }

        return new ReviewStatsViewModel(avg, total, dist);
    }

    /**
     * Lấy danh sách review có phân trang.
     * pageSize = 6 cho book_detail.
     */
    public List<ReviewViewModel> getReviewsByBookIdPaged(int bookId, int page, int pageSize) {
        String sql = "SELECT r.id, ISNULL(u.full_name, N'Khách hàng') AS userName, " +
                "       r.rating, r.comment, r.created_at " +
                "FROM Reviews r " +
                "LEFT JOIN Users u ON u.id = r.user_id " +
                "WHERE r.book_id = ? " +
                "ORDER BY r.created_at DESC " +
                "OFFSET ? ROWS FETCH NEXT ? ROWS ONLY";

        List<ReviewViewModel> list = new ArrayList<>();
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, bookId);
            ps.setInt(2, (page - 1) * pageSize);
            ps.setInt(3, pageSize);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(new ReviewViewModel(
                            rs.getInt("id"),
                            rs.getString("userName"),
                            rs.getInt("rating"),
                            rs.getString("comment"),
                            rs.getTimestamp("created_at")));
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi getReviewsByBookIdPaged bookId=" + bookId, e);
        }
        return list;
    }

    /** Đếm tổng số review của 1 cuốn sách (để tính số trang). */
    public int countReviewsByBookId(int bookId) {
        String sql = "SELECT COUNT(*) FROM Reviews WHERE book_id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, bookId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next())
                    return rs.getInt(1);
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi countReviewsByBookId bookId=" + bookId, e);
        }
        return 0;
    }

    /**
     * Thêm đánh giá mới.
     * 
     * @param userId  ID user (0 nếu guest, nhưng chỉ logged-in được review)
     * @param bookId  ID sách
     * @param rating  1–5
     * @param comment Nhận xét (có thể null/rỗng)
     * @return true nếu thành công
     */
    public boolean addReview(int userId, int bookId, int rating, String comment) {
        String sql = "INSERT INTO Reviews (user_id, book_id, rating, comment, created_at) " +
                "VALUES (?, ?, ?, ?, GETDATE())";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setInt(2, bookId);
            ps.setInt(3, rating);
            if (comment != null && !comment.isBlank()) {
                ps.setNString(4, comment.trim());
            } else {
                ps.setNull(4, java.sql.Types.NVARCHAR);
            }
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi addReview bookId=" + bookId, e);
            return false;
        }
    }

    /** Kiểm tra user đã review cuốn sách này từ đơn hàng đó chưa. */
    public boolean hasReviewed(int userId, int bookId) {
        String sql = "SELECT 1 FROM Reviews WHERE user_id = ? AND book_id = ?";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setInt(2, bookId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "Lỗi hasReviewed", e);
            return false;
        }
    }
}
