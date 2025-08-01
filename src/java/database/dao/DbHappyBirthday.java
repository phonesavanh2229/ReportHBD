package database.dao;

import database.config.DatabaseConnection;
import static database.config.DatabaseConnection.getConnection;
import database.obj.BirthdayOfMonthOBJ;
import database.obj.GetListHappyBirthday;
import database.obj.GetListHappyBirthdayCEO;
import database.obj.StaffDepartment;
import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import java.text.SimpleDateFormat;

public  class DbHappyBirthday {

    private final static String queryStaffs = "SELECT staff_code, name, gender, birthday, department, phone_number, email, position FROM staff WHERE MONTH(birthday) = ?";
    private final static String queryStaffsDepartment = "SELECT staff_code, name, gender, birthday, department, phone_number, email, position FROM staff WHERE department = ?";

    public static List<BirthdayOfMonthOBJ> getBirthMonth() {
        List<BirthdayOfMonthOBJ> lstBirthdayOfMonthOBJ = new ArrayList<BirthdayOfMonthOBJ>();
        try (Connection connection = DatabaseConnection.getConnection();
                PreparedStatement pstmt = connection.prepareStatement(queryStaffs)) {

            int currentMonth = LocalDate.now().getMonthValue();
            pstmt.setInt(1, currentMonth);

            ResultSet resultSet = pstmt.executeQuery();

            while (resultSet.next()) {
                BirthdayOfMonthOBJ birthdayOfMonthOBJ = new BirthdayOfMonthOBJ();
                birthdayOfMonthOBJ.setStaff_code(resultSet.getString("staff_code"));
                birthdayOfMonthOBJ.setName(resultSet.getString("name"));
                birthdayOfMonthOBJ.setGender(resultSet.getString("gender"));
                birthdayOfMonthOBJ.setBirthday(resultSet.getDate("birthday").toString());
                birthdayOfMonthOBJ.setDepartment(resultSet.getString("department"));
                birthdayOfMonthOBJ.setPhone_number(resultSet.getString("phone_number"));
                birthdayOfMonthOBJ.setEmail(resultSet.getString("email"));
                birthdayOfMonthOBJ.setPosition(resultSet.getString("position"));

                String birthday = resultSet.getDate("birthday").toString();
                SimpleDateFormat targetFormat = new SimpleDateFormat("d MMMM yyyy");
                Date date = java.sql.Date.valueOf(birthday);
                String formattedBirthday = targetFormat.format(date);
//                birthdayOfMonthOBJ.setFormattedBirthday(formattedBirthday);
                lstBirthdayOfMonthOBJ.add(birthdayOfMonthOBJ);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return lstBirthdayOfMonthOBJ;
    }

    public List<GetListHappyBirthday> getListHBDByDepartment(String department) {
        List<GetListHappyBirthday> staffList = new ArrayList<>();
        String query = "SELECT * FROM staff WHERE department = ?";

        try (Connection conn = getConnection(); PreparedStatement pstmt = conn.prepareStatement(query)) {
            pstmt.setString(1, department);
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                GetListHappyBirthday staff = new GetListHappyBirthday();
                staff.setStaff_code(rs.getString("staff_code"));
                staff.setName(rs.getString("name"));
                staff.setGender(rs.getString("gender"));
                staff.setBirthday(rs.getString("birthday"));
                staff.setPosition(rs.getString("position"));
                staff.setDepartment(rs.getString("department"));
                staff.setPhone_number(rs.getString("phone_number"));
                staff.setEmail(rs.getString("email"));
                staffList.add(staff);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return staffList;
    }

    public static List<StaffDepartment> getStaffDepartment(String department) {
        String sql = "";
        if (department == null || department.isEmpty()) {
            sql = "SELECT staff_code, name, gender, birthday, department, phone_number, email, position FROM staff";
        } else {
            sql = "SELECT staff_code, name, gender, birthday, department, phone_number, email, position FROM staff WHERE department = ?";
        }

        List<StaffDepartment> lst = new ArrayList<StaffDepartment>();
        try (Connection connection = DatabaseConnection.getConnection();
                PreparedStatement pstmt = connection.prepareStatement(sql)) {
            if (department != null && !department.isEmpty()) {
                pstmt.setString(1, department);
            }

            ResultSet resultSet = pstmt.executeQuery();

            while (resultSet.next()) {
                StaffDepartment staff = new StaffDepartment();
                staff.setStaff_code(resultSet.getString("staff_code"));
                staff.setName(resultSet.getString("name"));
                staff.setGender(resultSet.getString("gender"));
                Date birthdayDate = resultSet.getDate("birthday");
                if (birthdayDate != null) {
                    staff.setBirthday(birthdayDate.toString());
                } else {
                    staff.setBirthday("No Birthday");
                }
                staff.setDepartment(resultSet.getString("department"));
                staff.setPhone_number(resultSet.getString("phone_number"));
                staff.setEmail(resultSet.getString("email"));
                staff.setPosition(resultSet.getString("position"));
                lst.add(staff);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return lst;
    }

    public static List<GetListHappyBirthday> getListHBD(String department) {
        List<GetListHappyBirthday> lstBirthdays = new ArrayList<>();
        Connection connection = null;
        PreparedStatement pstmt = null;
        ResultSet resultSet = null;

        String sql;

        if (department == null || department.isEmpty()) {
            sql = "SELECT * FROM staff";
        } else {
            sql = "SELECT * FROM staff WHERE department = ?";
        }

        try {
            connection = DatabaseConnection.getConnection();
            pstmt = connection.prepareStatement(sql);

            if (department != null && !department.isEmpty()) {
                pstmt.setString(1, department);
            }

            resultSet = pstmt.executeQuery();

            while (resultSet.next()) {
                GetListHappyBirthday birthdayObj = new GetListHappyBirthday();
                birthdayObj.setStaff_code(resultSet.getString("staff_code"));
                birthdayObj.setName(resultSet.getString("name"));
                birthdayObj.setGender(resultSet.getString("gender"));
                birthdayObj.setBirthday(resultSet.getDate("birthday").toString());
                birthdayObj.setDepartment(resultSet.getString("department"));
                birthdayObj.setPhone_number(resultSet.getString("phone_number"));
                birthdayObj.setEmail(resultSet.getString("email"));
                birthdayObj.setPosition(resultSet.getString("position"));
                lstBirthdays.add(birthdayObj);
            }
        } catch (SQLException e) {
            System.err.println("Operation failed: " + e.getMessage());
        } finally {
            try {
                if (resultSet != null) {
                    resultSet.close();
                }
                if (pstmt != null) {
                    pstmt.close();
                }
                if (connection != null) {
                    connection.close();
                }
            } catch (SQLException e) {
                System.err.println("Failed to close resources: " + e.getMessage());
            }
        }
        return lstBirthdays;
    }

    public static boolean isBirthdayInsertedToday(String staff_code, LocalDate today) {
        boolean isInserted = false;
        String query = "SELECT COUNT(*) FROM staff WHERE staff_code = ? AND DATE(insert_date) = ?";
        try (Connection connection = getConnection();
                PreparedStatement stmt = connection.prepareStatement(query)) {
            stmt.setString(1, staff_code);
            stmt.setString(2, today.toString());

            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next() && rs.getInt(1) > 0) {
                    isInserted = true;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return isInserted;
    }

    public static boolean isHbdExists(String staff_Code) {
        String sql = "SELECT COUNT(*) FROM listhbd WHERE staff_code = ?";

        try (Connection conn = getConnection();
                PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, staff_Code);

            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1) > 0;
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }

    public boolean insertStaff(String staff_Code, String name, String gender, String birthday, String position, String department, String email, String phone) {
        String sql = "INSERT INTO staff (staff_code, name, gender, birthday, position, department, email, phone_number) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = getConnection();
                PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, staff_Code);
            pstmt.setString(2, name);
            pstmt.setString(3, gender);
            pstmt.setString(4, birthday);
            pstmt.setString(5, position);
            pstmt.setString(6, department);
            pstmt.setString(7, email);
            pstmt.setString(8, phone);

            int rowsAffected = pstmt.executeUpdate();
            return rowsAffected > 0; // returns true if the insert was successful

        } catch (SQLException e) {
            e.printStackTrace(); // Handle exceptions properly in production code
            return false;
        }
    }

    public boolean updateStaff(String staffCode, String name, String gender, String birthday, String position, String department, String email, String phone) throws SQLException {
        String sql = "UPDATE staff SET name = ?, gender = ?, birthday = ?, position = ?, department = ?, email = ?, phone_number = ? WHERE staff_code = ?";
        try (Connection conn = getConnection();
                PreparedStatement preparedStatement = conn.prepareStatement(sql)) {
            preparedStatement.setString(1, name);
            preparedStatement.setString(2, gender);
            preparedStatement.setString(3, birthday);
            preparedStatement.setString(4, position);
            preparedStatement.setString(5, department);
            preparedStatement.setString(6, email);
            preparedStatement.setString(7, phone);
            preparedStatement.setString(8, staffCode);

            int rowsAffected = preparedStatement.executeUpdate();
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public void deleteStaff(String staffCode) throws SQLException {
        String sql = "DELETE FROM staff WHERE staff_code = ?";
        try (Connection conn = getConnection(); // Assume getConnection() retrieves the database connection
                PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, staffCode);
            pstmt.executeUpdate();
        }

    }

    public boolean checkStaff(String staffCode) {

        String checkSql = "SELECT COUNT(*) FROM staff WHERE staff_code = ?";
        try (Connection connection = DatabaseConnection.getConnection();
                PreparedStatement preparedStatement = connection.prepareStatement(checkSql)) {
            preparedStatement.setString(1, staffCode);

            ResultSet resultSet = preparedStatement.executeQuery();
            if (resultSet.next()) {
                int count = resultSet.getInt(1);
                return count > 0;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

}
