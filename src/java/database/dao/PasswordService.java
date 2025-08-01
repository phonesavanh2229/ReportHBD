/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package database.dao;

import database.config.DatabaseConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

/**
 *
 * @author stl_sdd_phonesavanh
 */
public class PasswordService {

    public boolean changePassword(String username, String currentPassword, String newPassword) {
        boolean isUpdated = false;

        try (Connection conn = DatabaseConnection.getConnection()) {
            // Verify current password
            String query = "SELECT password FROM user_roles WHERE username = ?";
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setString(1, username);
            ResultSet rs = ps.executeQuery();

            if (rs.next() && rs.getString("password").equals(currentPassword)) {
                // Update password
                query = "UPDATE user_roles SET password = ? WHERE username = ?";
                ps = conn.prepareStatement(query);
                ps.setString(1, newPassword); // Use hashed password for security
                ps.setString(2, username);

                int rowsUpdated = ps.executeUpdate();
                isUpdated = (rowsUpdated > 0);
            }

            rs.close();
            ps.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return isUpdated;
    }

}
