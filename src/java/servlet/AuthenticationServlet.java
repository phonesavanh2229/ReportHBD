package servlet;

import database.dao.RoleDAO;
import database.obj.UserRole;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.text.SimpleDateFormat;
import org.apache.log4j.Logger;

//@WebServlet({"/login", "/logout"})
public class AuthenticationServlet extends HttpServlet {

    private static final Logger logger = Logger.getLogger(AuthenticationServlet.class);
    private static final String ERROR_USER_NOT_FOUND = "User not found";
    private static final String ERROR_INVALID_CREDENTIALS = "user and password is not valid";
    private static final String ERROR_DATABASE = "Database error";
    private static final String ERROR_UNKNOWN_ROLE = "Unknown role";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getServletPath();

        if ("/login".equals(action)) {
            handleLogin(request, response);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getServletPath();

        if ("/logout".equals(action)) {
            handleLogout(request, response);
        }
    }

    private void handleLogin(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        try {
            UserRole userRole = RoleDAO.getUserRoleByUsername(username);

            if (userRole != null) {
                String storedPassword = userRole.getPassword();
                String role = userRole.getRole();
                String department = userRole.getDepartment();
                String endDateStr = userRole.getEndDate();
                int status = userRole.getStatus();
                java.util.Date currentDate = new java.util.Date();
                java.util.Date roleEndDate = null;

                if (endDateStr != null && !endDateStr.isEmpty()) {
                    SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd");
                    roleEndDate = dateFormat.parse(endDateStr);
                }

                if (roleEndDate != null && currentDate.after(roleEndDate)) {
                    response.sendRedirect("login.jsp?error=Role has expired");
                    return;
                }
                // Check if the user status is active
                if (status != 1) {
                    response.sendRedirect("login.jsp?error=Account is inactive");
                    return;
                }

                if (storedPassword.equals(password)) {
                    HttpSession session = request.getSession();
                    session.setAttribute("user", username);
                    session.setAttribute("role", role);
                    session.setAttribute("department", department);
                    response.sendRedirect(getRedirectUrlBasedOnRole(role));
                } else {
                    response.sendRedirect("login.jsp?error=" + ERROR_INVALID_CREDENTIALS);
                }
            } else {
                response.sendRedirect("login.jsp?error=" + ERROR_USER_NOT_FOUND);
            }
        } catch (Exception e) {
            logger.error("Error during login:", e);
            response.sendRedirect("login.jsp?error=" + ERROR_DATABASE);
        }
    }

    private String getRedirectUrlBasedOnRole(String role) {
        switch (role) {
            case "Admin":
                return "admin/pages/dashboard.jsp";
            case "Member":
                return "member/dashboard.jsp";
            default:
                return "login.jsp?error=" + ERROR_UNKNOWN_ROLE;
        }
    }

    private void handleLogout(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession(false);
        if (session != null) {
            session.invalidate();
        }
        response.sendRedirect("login.jsp");
    }
}
