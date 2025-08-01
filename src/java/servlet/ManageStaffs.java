package servlet;

import common.Common;
import database.dao.DbHappyBirthday;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

//@WebServlet("/admin/manageStaff")
public class ManageStaffs extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        Map<String, String> staffDetails = new HashMap<>();
        staffDetails.put("action", request.getParameter("action"));
        staffDetails.put("staffCode", request.getParameter("staffCode"));
        staffDetails.put("name", request.getParameter("name"));
        staffDetails.put("gender", request.getParameter("gender"));
        staffDetails.put("birthday", request.getParameter("birthday"));
        staffDetails.put("position", request.getParameter("position"));
        staffDetails.put("department", request.getParameter("department"));
        staffDetails.put("email", request.getParameter("email"));
        staffDetails.put("phone", request.getParameter("phone"));
        staffDetails.put("oldStaffCode", request.getParameter("oldStaffCode"));

        String action = staffDetails.get("action");
        String staffCode = staffDetails.get("staffCode");
        String name = staffDetails.get("name");
        String gender = staffDetails.get("gender");
        String birthday = staffDetails.get("birthday");
        String position = staffDetails.get("position");
        String department = staffDetails.get("department");
        String email = staffDetails.get("email");
        String phone = staffDetails.get("phone");
        String oldStaffCode = staffDetails.get("oldStaffCode");
        String msisdn = Common.standardISDN(phone);

        try {
            DbHappyBirthday dbHappyBirthday = new DbHappyBirthday();
            if ("add".equals(action)) {
                boolean staffExists = dbHappyBirthday.checkStaff(staffCode);

                if (staffExists) {
                    request.getSession().setAttribute("error", "Staff code already exists. Please use a different staff code.");
                    response.sendRedirect(request.getContextPath() + "/admin/pages/staffs.jsp");
                    return;
                } else {

                    boolean insertStaff = dbHappyBirthday.insertStaff(staffCode, name, gender, birthday, position, department, email, msisdn);
                    if (insertStaff) {
                        request.getSession().setAttribute("message", "Staff added successfully!");
                    } else {
                        request.getSession().setAttribute("error", "Error adding staff member.");
                    }
                }
            } else if ("edit".equals(action)) {
                boolean staffExists = dbHappyBirthday.checkStaff(oldStaffCode);
                if (staffExists) {
                    boolean updateSuccess = dbHappyBirthday.updateStaff(oldStaffCode, name, gender, birthday, position, department, email, msisdn);

                    if (updateSuccess) {
                        request.getSession().setAttribute("message", "Staff updated successfully!");
                    } else {
                        request.getSession().setAttribute("error", "Error updating staff member.");
                    }
                }
            } else if (("delete".equals(action))) {
                dbHappyBirthday.deleteStaff(staffCode);
                request.getSession().setAttribute("message", "deleted successfully!");
            }

            // Redirect back to the staff page after processing
            response.sendRedirect(request.getContextPath() + "/admin/pages/staffs.jsp");

        } catch (Exception e) {
            e.printStackTrace(); // Log the exception for debugging
            request.getSession().setAttribute("error", "An error occurred: " + e.getMessage());
            response.sendRedirect(request.getContextPath() + "/admin/staffs.jsp");
        }
    }
}
