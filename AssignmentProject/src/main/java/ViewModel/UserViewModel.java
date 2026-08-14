package ViewModel;

import java.sql.Timestamp;
import java.time.format.DateTimeFormatter;

public class UserViewModel {

    private int id;
    private String username;
    private String email;
    private String fullName;
    private String phoneNum;
    private String role;
    private boolean active;
    private Timestamp createdAt;
    private int orderCount;
    private double totalSpent;

    public UserViewModel() {
    }

    public UserViewModel(int id, String username, String email, String fullName,
            String phoneNum, String role, boolean active,
            Timestamp createdAt, int orderCount, double totalSpent) {
        this.id = id;
        this.username = username;
        this.email = email;
        this.fullName = fullName;
        this.phoneNum = phoneNum;
        this.role = role;
        this.active = active;
        this.createdAt = createdAt;
        this.orderCount = orderCount;
        this.totalSpent = totalSpent;
    }

    // -------- Display helpers --------

    /** Chữ cái đầu tên để hiển thị avatar */
    public String getAvatarLetter() {
        if (fullName != null && !fullName.trim().isEmpty())
            return String.valueOf(fullName.trim().charAt(0)).toUpperCase();
        if (username != null && !username.isEmpty())
            return String.valueOf(username.charAt(0)).toUpperCase();
        return "?";
    }

    /** Màu avatar ổn định theo id */
    public String getAvatarColor() {
        String[] COLORS = {
                "#6366f1", "#8b5cf6", "#ec4899", "#f43f5e",
                "#f97316", "#eab308", "#22c55e", "#14b8a6",
                "#3b82f6", "#06b6d4", "#a855f7", "#84cc16"
        };
        return COLORS[Math.abs(id) % COLORS.length];
    }

    /** Ngày tham gia định dạng yyyy-MM-dd */
    public String getCreatedAtDisplay() {
        if (createdAt == null)
            return "";
        return createdAt.toLocalDateTime()
                .format(DateTimeFormatter.ofPattern("dd-MM-yyyy"));
    }

    /** Tổng chi hiển thị dạng "890k đ" */
    public String getTotalSpentDisplay() {
        if (totalSpent <= 0)
            return "0đ";
        return String.format("%,d", (long) totalSpent).replace(',', '.') + "đ";
    }

    // -------- Getters & Setters --------
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getFullName() {
        return fullName;
    }

    public void setFullName(String fullName) {
        this.fullName = fullName;
    }

    public String getPhoneNum() {
        return phoneNum;
    }

    public void setPhoneNum(String phoneNum) {
        this.phoneNum = phoneNum;
    }

    public String getRole() {
        return role;
    }

    public void setRole(String role) {
        this.role = role;
    }

    public boolean isActive() {
        return active;
    }

    public void setActive(boolean active) {
        this.active = active;
    }

    public Timestamp getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }

    public int getOrderCount() {
        return orderCount;
    }

    public void setOrderCount(int orderCount) {
        this.orderCount = orderCount;
    }

    public double getTotalSpent() {
        return totalSpent;
    }

    public void setTotalSpent(double totalSpent) {
        this.totalSpent = totalSpent;
    }
}
