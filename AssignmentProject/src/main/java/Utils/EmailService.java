package Utils;

import jakarta.mail.*;
import jakarta.mail.internet.*;
import java.util.Properties;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * EmailService — gửi email qua Gmail SMTP (TLS port 587).
 *
 * Cấu hình:
 * SMTP_USER = địa chỉ Gmail dùng để gửi (VD: noreply.sachlane@gmail.com)
 * SMTP_PASS = App Password 16 ký tự (không phải mật khẩu Gmail thông thường)
 * Tạo tại: Google Account → Security → 2-Step Verification → App passwords
 */
public class EmailService {

    private static final Logger LOGGER = Logger.getLogger(EmailService.class.getName());

    /* ── CẤU HÌNH GMAIL ── (thay bằng thông tin thật của bạn) ── */
    private static final String SMTP_USER = "goiladatcam@gmail.com";
    private static final String SMTP_PASS = "aematbqrkfoiajgl";
    private static final String SMTP_HOST = "smtp.gmail.com";
    private static final String SMTP_PORT = "587";
    private static final String SENDER_NAME = "Sách Lane";

    /**
     * Gửi email văn bản HTML.
     *
     * @param toEmail  địa chỉ người nhận
     * @param subject  tiêu đề email
     * @param htmlBody nội dung HTML
     * @return true nếu gửi thành công
     */
    public static boolean sendHtml(String toEmail, String subject, String htmlBody) {
        Properties props = new Properties();
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");
        props.put("mail.smtp.host", SMTP_HOST);
        props.put("mail.smtp.port", SMTP_PORT);
        props.put("mail.smtp.ssl.protocols", "TLSv1.2");

        Session session = Session.getInstance(props, new Authenticator() {
            @Override
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(SMTP_USER, SMTP_PASS);
            }
        });

        try {
            MimeMessage msg = new MimeMessage(session);
            msg.setFrom(new InternetAddress(SMTP_USER, SENDER_NAME, "UTF-8"));
            msg.addRecipient(Message.RecipientType.TO, new InternetAddress(toEmail));
            msg.setSubject(subject, "UTF-8");
            msg.setContent(htmlBody, "text/html; charset=UTF-8");
            Transport.send(msg);
            LOGGER.info("Email sent to " + toEmail);
            return true;
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Failed to send email to " + toEmail, e);
            return false;
        }
    }

    /** Tạo nội dung email quên mật khẩu (HTML đẹp). */
    public static String buildForgotPasswordBody(String fullName, String tempPassword) {
        return "<!DOCTYPE html><html lang='vi'><head><meta charset='UTF-8'></head><body style='margin:0;padding:0;background:#f5f1ee;font-family:Inter,Arial,sans-serif'>"
                + "<div style='max-width:520px;margin:40px auto;background:#fff;border-radius:14px;overflow:hidden;box-shadow:0 4px 24px rgba(0,0,0,.08)'>"
                + "<div style='background:#7b1f35;padding:28px 36px;text-align:center'>"
                + "<span style='color:#fff;font-size:1.2rem;font-weight:800;letter-spacing:.3px'>📚 Sách Lane</span>"
                + "</div>"
                + "<div style='padding:36px'>"
                + "<h2 style='margin:0 0 8px;color:#1a1a1a;font-size:1.1rem'>Xin chào, " + escapeHtml(fullName)
                + "!</h2>"
                + "<p style='color:#5a4034;font-size:.9rem;line-height:1.7;margin:0 0 24px'>Bạn vừa yêu cầu đặt lại mật khẩu. Dưới đây là mật khẩu tạm thời của bạn:</p>"
                + "<div style='background:#fdf4f6;border:2px dashed #c9a99b;border-radius:10px;padding:18px;text-align:center;margin-bottom:24px'>"
                + "<span style='font-size:1.5rem;font-weight:800;color:#7b1f35;letter-spacing:2px'>"
                + escapeHtml(tempPassword) + "</span>"
                + "</div>"
                + "<p style='color:#9a8a7a;font-size:.82rem;line-height:1.6;margin:0 0 20px'>Vui lòng đăng nhập và <strong>đổi mật khẩu ngay</strong> trong phần Tài khoản → Đổi mật khẩu để bảo vệ tài khoản của bạn.</p>"
                + "<p style='color:#b0a09a;font-size:.78rem;margin:0'>Nếu bạn không yêu cầu điều này, hãy bỏ qua email này.</p>"
                + "</div>"
                + "<div style='background:#faf8f6;padding:16px 36px;text-align:center;font-size:.75rem;color:#b0a09a;border-top:1px solid #f0ece8'>"
                + "© 2025 Sách Lane — Nền tảng sách trực tuyến"
                + "</div>"
                + "</div></body></html>";
    }

    private static String escapeHtml(String s) {
        if (s == null)
            return "";
        return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;");
    }
}
