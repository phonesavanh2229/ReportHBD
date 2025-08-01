package servlet;



import database.dao.RoleDAO;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.logging.Level;
import java.util.logging.Logger;

//@WebServlet("/admin/manageUserRole")
public class UserRoleServlet extends HttpServlet {

    private static final Logger LOGGER = Logger.getLogger(UserRoleServlet.class.getName());

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        String action = request.getParameter("action");
        String staffCode = request.getParameter("staffCode");
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String department = request.getParameter("department");
        String role = request.getParameter("role");

        RoleDAO roleDAO = new RoleDAO();

        try {
            switch (action) {
                case "add":
                    if (roleDAO.checkIfRoleExists(staffCode, role)) {
                        request.getSession().setAttribute("error", "This user already has the selected role!");
                    } else {
                        roleDAO.addRole(staffCode, username, password, department, role);
                        request.getSession().setAttribute("message", "User role added successfully!");
                    }
                    break;

                case "edit":
                    if (roleDAO.updateUserRole(staffCode, username, role, department )) {
                        request.getSession().setAttribute("message", "User role updated successfully!");
                    } else {
                        request.getSession().setAttribute("error", "Failed to update the user role!");
                    }
                    break;

                case "delete":
                    if (roleDAO.deleteRole(staffCode)) {
                        request.getSession().setAttribute("message", "User role deleted successfully!");
                    } else {
                        request.getSession().setAttribute("error", "Failed to delete the user role!");
                    }
                    break;

                default:
                    request.getSession().setAttribute("error", "Invalid action!");
            }

            response.sendRedirect(request.getContextPath() + "/admin/pages/roles.jsp");

        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Error processing user role", e);
            request.getSession().setAttribute("error", "Error occurred while processing the role.");
            response.sendRedirect(request.getContextPath() + "/admin/pages/roles.jsp");
        }
    }
}
