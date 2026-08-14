package Utils;

import java.security.MessageDigest;
import java.security.SecureRandom;
import java.util.Base64;

/**
 * Tiện ích mã hóa mật khẩu bằng SHA-256 + random salt.
 *
 * Format lưu DB: "salt$hash" (cả hai đều là Base64 URL-safe)
 *
 * Sử dụng:
 * String hashed = PasswordUtil.hash("myPassword"); // khi tạo tài khoản
 * boolean ok = PasswordUtil.verify("myPassword", hashed); // khi đăng nhập
 */
public class PasswordUtil {

    private static final String ALGORITHM = "SHA-256";
    private static final int SALT_BYTES = 16; // 128-bit salt

    /** Tạo hash từ plain-text password. Trả về chuỗi "salt$hash". */
    public static String hash(String plainPassword) {
        try {
            byte[] salt = generateSalt();
            byte[] hash = sha256(plainPassword, salt);
            String saltB64 = Base64.getUrlEncoder().withoutPadding().encodeToString(salt);
            String hashB64 = Base64.getUrlEncoder().withoutPadding().encodeToString(hash);
            return saltB64 + "$" + hashB64;
        } catch (Exception e) {
            throw new RuntimeException("Lỗi hash mật khẩu", e);
        }
    }

    /**
     * Xác minh plain-text so với chuỗi "salt$hash" lưu trong DB.
     * 
     * @return true nếu khớp, false nếu không
     */
    public static boolean verify(String plainPassword, String storedHash) {
        if (storedHash == null || !storedHash.contains("$"))
            return false;
        try {
            String[] parts = storedHash.split("\\$", 2);
            byte[] salt = Base64.getUrlDecoder().decode(parts[0]);
            byte[] expected = Base64.getUrlDecoder().decode(parts[1]);
            byte[] actual = sha256(plainPassword, salt);
            return MessageDigest.isEqual(expected, actual); // constant-time so sánh
        } catch (Exception e) {
            return false;
        }
    }

    /**
     * Kiểm tra xem chuỗi có phải plain-text (chưa hash) hay không.
     * Dùng khi migrate dữ liệu cũ: nếu password trong DB chưa có "$" thì là
     * plain-text.
     */
    public static boolean isPlainText(String stored) {
        return stored != null && !stored.contains("$");
    }

    // -------- private helpers --------

    private static byte[] generateSalt() {
        SecureRandom rng = new SecureRandom();
        byte[] salt = new byte[SALT_BYTES];
        rng.nextBytes(salt);
        return salt;
    }

    private static byte[] sha256(String password, byte[] salt) throws Exception {
        MessageDigest md = MessageDigest.getInstance(ALGORITHM);
        md.reset();
        md.update(salt);
        return md.digest(password.getBytes("UTF-8"));
    }
}
