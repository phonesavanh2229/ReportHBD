package database.dao;

import database.config.DatabaseConnection;
import database.obj.UserRole;
import java.sql.*;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.List;

public class RoleDAO {

    public static boolean updateStatus(String staffCode, int status) {
        // Define the SQL query
        String sql = "UPDATE user_role SET status = ? WHERE staff_code = ?";

        // Use try-with-resources for resource management
        try (Connection connection = DatabaseConnection.getConnection();
                PreparedStatement ps = connection.prepareStatement(sql)) {

            // Set the parameters
            ps.setInt(1, status);
            ps.setString(2, staffCode);

            // Execute the update and check the affected rows
            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            // Log the exception (replace with proper logging in production)
            System.err.println("Error updating status for staff code: " + staffCode);
            e.printStackTrace();
            return false;
        }
    }

    public boolean resetPassword(String staffCode, String newPassword) {
        try (Connection connection = DatabaseConnection.getConnection();
                PreparedStatement ps = connection.prepareStatement("UPDATE user_role SET password = ? WHERE staff_code = ?")) {
            ps.setString(1, newPassword); // Consider hashing the password
            ps.setString(2, staffCode);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public static UserRole getUserRoleByUsername(String username) throws SQLException {
        UserRole userRole = null;
        String sql = "SELECT * FROM user_role WHERE username=?";

        try (Connection conn = DatabaseConnection.getConnection();
                PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, username);
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    userRole = new UserRole();
                    userRole.setUsername(rs.getString("username"));
                    userRole.setPassword(rs.getString("password"));
                    userRole.setRole(rs.getString("role"));
                    userRole.setDepartment(rs.getString("department"));
                    userRole.setPhone(rs.getString("phone"));
                    Date endDate = rs.getDate("end_date");
                    userRole.setStatus(rs.getInt("status"));
                    if (endDate != null) {
                        // Create a SimpleDateFormat instance with the desired format
                        SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd");
                        // Format the Date object to a String
                        String endDateStr = dateFormat.format(endDate);
                        // Set the formatted string as the end date
                        userRole.setEndDate(endDateStr); // Assuming you have a String field for the end date
                    }

                }
            }
        }
        return userRole;
    }

    public List<UserRole> getAllRoles() throws ParseException {
        List<UserRole> roles = new ArrayList<>();
        String query = "SELECT staff_code, username, role, department, created_at,end_date, phone, status FROM user_role";
        SimpleDateFormat targetFormat = new SimpleDateFormat("dd-MM-yyyy");
        try (Connection connection = DatabaseConnection.getConnection();
                Statement statement = connection.createStatement();
                ResultSet resultSet = statement.executeQuery(query)) {

            while (resultSet.next()) {
                // Create a new UserRole object for each row in the result set
                UserRole userRole = new UserRole();
                userRole.setStaffCode(resultSet.getString("staff_code"));
                userRole.setUsername(resultSet.getString("username"));
                userRole.setRole(resultSet.getString("Role"));
                userRole.setDepartment(resultSet.getString("department"));
                userRole.setPhone(resultSet.getString("phone"));

                java.sql.Date createdDate = resultSet.getDate("created_at");
                java.sql.Date end_date = resultSet.getDate("end_date");
                userRole.setStatus(resultSet.getInt("status"));

                String createdDateString = (createdDate != null) ? targetFormat.format(createdDate) : null;
                String createdEnd_dateString = (end_date != null) ? targetFormat.format(end_date) : "";
                userRole.setCreated_at(createdDateString);
                userRole.setEndDate(createdEnd_dateString);
                roles.add(userRole);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return roles;
    }

    // Method to add a new user role to the database
    public void addRole(String staffCode, String username, String password, String department, String role) {
        String query = "INSERT INTO user_role (staff_code, username,password, department, role) VALUES (?, ?, ?, ?, ?)";
        try (Connection connection = DatabaseConnection.getConnection();
                PreparedStatement preparedStatement = connection.prepareStatement(query)) {

            preparedStatement.setString(1, staffCode); // Corrected index to 1
            preparedStatement.setString(2, username);
            preparedStatement.setString(3, password);
            preparedStatement.setString(4, department);
            preparedStatement.setString(5, role);

            preparedStatement.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    // Method to delete a user role from the database
    public boolean deleteRole(String staffCode) {
        String query = "DELETE FROM user_role WHERE staff_code = ?";
        try (Connection connection = DatabaseConnection.getConnection();
                PreparedStatement preparedStatement = connection.prepareStatement(query)) {

            preparedStatement.setString(1, staffCode);
            int rowsAffected = preparedStatement.executeUpdate();

            return rowsAffected > 0; // Return true if a row was deleted
        } catch (SQLException e) {
            e.printStackTrace();
            return false; // Return false if an exception occurs
        }
    }

    // Method to check if a role already exists for a user
    // Check if a staffCode exists in the database
    public boolean doesStaffCodeExist(String staffCode) {
        String sql = "SELECT COUNT(*) FROM user_role WHERE staff_code = ?";
        try (Connection conn = DatabaseConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, staffCode);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
//

    public boolean checkIfRoleExists(String staffCode, String role) {
        String query = "SELECT COUNT(*) FROM user_role WHERE staff_code = ? AND role = ?";
        try (Connection connection = DatabaseConnection.getConnection();
                PreparedStatement preparedStatement = connection.prepareStatement(query)) {
            preparedStatement.setString(1, staffCode);
            preparedStatement.setString(2, role);

            ResultSet resultSet = preparedStatement.executeQuery();
            if (resultSet.next()) {
                int count = resultSet.getInt(1);
                return count > 0; // Return true if the role already exists
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean isUsernameTaken(String username) {
        String sql = "SELECT COUNT(*) FROM user_role WHERE username = ?";
        try (Connection conn = DatabaseConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, username);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean isUsernameTakenForEdit(String username, String staffCode) {
        String sql = "SELECT COUNT(*) FROM user_role WHERE username = ? AND staff_code != ?";
        try (Connection conn = DatabaseConnection.getConnection();
                PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, username);
            stmt.setString(2, staffCode);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean updateUserRole(String staffCode, String username, String role, String department) {
        String sql = "UPDATE user_role SET username=?, role=?, department=? WHERE staff_code=?";
        String departments = "";
        if (username.equals("admin")) {
            if (department != null) {
                department = "";
            }
        } else {
            departments = department;
        }
        try (Connection conn = DatabaseConnection.getConnection();
                PreparedStatement preparedStatement = conn.prepareStatement(sql)) {

            // Set the parameters for the PreparedStatement
            preparedStatement.setString(1, username); // Set the username
            preparedStatement.setString(2, role);// Set the role
            preparedStatement.setString(3, departments);
            preparedStatement.setString(4, staffCode); // Set the staff code to identify the record to update

            // Execute the update
            int rowsAffected = preparedStatement.executeUpdate();

            // Return true if one or more rows were affected, false otherwise
            return rowsAffected > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
