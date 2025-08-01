/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package database.dao;

import database.config.DatabaseConnection;
import static database.config.DatabaseConnection.getConnection;
import database.obj.ReminderSms;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

/**
 *
 * @author stl_sdd_phonesavanh
 */
public class ReminderSmsDAO {
    public static List<ReminderSms> getReminder() {
        List<ReminderSms> remindList = new ArrayList<>();
        Connection connection = null;
        Statement statement = null;
        ResultSet resultSet = null;

        try {
            connection = DatabaseConnection.getConnection();
            statement = connection.createStatement();
            String sql = "SELECT staff_code, name, department, phone_number FROM remind";
            resultSet = statement.executeQuery(sql);

            while (resultSet.next()) {
                ReminderSms reminderSms = new ReminderSms();
                reminderSms.setStaff_code(resultSet.getString("staff_code"));
                reminderSms.setName(resultSet.getString("name"));
                reminderSms.setDepartment(resultSet.getString("department"));
                reminderSms.setPhone_number(resultSet.getString("phone_number"));
                remindList.add(reminderSms); // Add the object to the list

            }
        } catch (SQLException e) {
            System.err.println("Operation failed: " + e.getMessage());
        } finally {
            // Close resources
            try {
                if (resultSet != null) {
                    resultSet.close();
                }
                if (statement != null) {
                    statement.close();
                }
                if (connection != null) {
                    connection.close();
                }
            } catch (SQLException e) {
                System.err.println("Failed to close resources: " + e.getMessage());
            }
        }

        return remindList; // Return the list of ReminderSms objects
    }

    public static boolean insertRemind(String staff_Code, String name, String department, String phone) {
        String sql = "INSERT INTO remind (staff_code, name, department, phone_number) VALUES (?, ?, ?, ?)";

        try (Connection conn = getConnection();
                PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, staff_Code);
            pstmt.setString(2, name);
            pstmt.setString(3, department);
            pstmt.setString(4, phone);

            int rowsAffected = pstmt.executeUpdate();
            return rowsAffected > 0; // returns true if the insert was successful

        } catch (SQLException e) {
            e.printStackTrace(); // Handle exceptions properly in production code
            return false;
        }
    }

    public static boolean editRemindData(String staff_Code, String name, String department, String phone) {
        String sql = "UPDATE remind SET name = ?, department = ?, phone_number = ? WHERE staff_code = ?";

        try (Connection conn = getConnection();
                PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, name);
            pstmt.setString(2, department);
            pstmt.setString(3, phone);
            pstmt.setString(4, staff_Code);

            int rowsAffected = pstmt.executeUpdate();
            return rowsAffected > 0; // returns true if the update was successful

        } catch (SQLException e) {
            e.printStackTrace(); // Handle exceptions properly in production code
            return false;
        }
    }

    public static boolean deleteRemind(String staff_Code) {
        String sql = "DELETE FROM remind WHERE staff_code = ?";

        try (Connection conn = getConnection();
                PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, staff_Code); // Set the staff_code parameter

            int rowsAffected = pstmt.executeUpdate();
            return rowsAffected > 0; // Returns true if the delete was successful

        } catch (SQLException e) {
            e.printStackTrace(); // Handle exceptions properly in production code
            return false;
        }
    }

}
