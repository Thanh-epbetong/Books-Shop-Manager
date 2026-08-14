package Entity;

import Enum.UserRole;
import org.springframework.stereotype.Component;
import java.sql.Timestamp;

@Component
public class User {

    private int id;
    private String username;
    private String password;
    private String email;
    private String fullName;
    private String phoneNum;
    private UserRole role;
    private boolean isActive;
    private Timestamp createdAt;

    public User() {
    }

    public User(int id, String username, String password, String email,
            String fullName, String phoneNum, UserRole role,
            boolean isActive, Timestamp createdAt) {
        this.id = id;
        this.username = username;
        this.password = password;
        this.email = email;
        this.fullName = fullName;
        this.phoneNum = phoneNum;
        this.role = role;
        this.isActive = isActive;
        this.createdAt = createdAt;
    }

    public User(String username, String password, String email,
            String fullName, String phoneNum) {
        this.username = username;
        this.password = password;
        this.email = email;
        this.fullName = fullName;
        this.phoneNum = phoneNum;
        this.role = UserRole.CUSTOMER;
        this.isActive = true;
    }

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

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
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

    public UserRole getRole() {
        return role;
    }

    public void setRole(UserRole role) {
        this.role = role;
    }

    public boolean isActive() {
        return isActive;
    }

    public void setActive(boolean active) {
        isActive = active;
    }

    public Timestamp getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }

    @Override
    public String toString() {
        return "User{"
                + "id=" + id
                + ", username='" + username + '\''
                + ", email='" + email + '\''
                + ", fullName='" + fullName + '\''
                + ", role=" + role
                + ", isActive=" + isActive
                + '}';
    }
}
