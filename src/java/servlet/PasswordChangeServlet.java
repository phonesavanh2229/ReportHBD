package servlet;

import database.dao.PasswordService;
import database.dao.RoleDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/PasswordChange")
public class PasswordChangeServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    // Change to doPost for form submission
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String staffCode = request.getParameter("staffCode");
        String newPassword = request.getParameter("newPassword");
        String confirmPassword = request.getParameter("confirmPassword");

        if (newPassword.equals(confirmPassword)) {
            RoleDAO userDAO = new RoleDAO();
            boolean isUpdated = userDAO.resetPassword(staffCode, newPassword);

            if (isUpdated) {
                request.getSession().setAttribute("message", "Password reset successfully.");
            } else {
                request.getSession().setAttribute("error", "Failed to reset password. Try again.");
            }
        } else {
            request.getSession().setAttribute("error", "Passwords do not match.");
        }

        response.sendRedirect(request.getContextPath() + "/admin/pages/roles.jsp");
    }
}
