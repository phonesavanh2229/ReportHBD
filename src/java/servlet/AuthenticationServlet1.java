package servlet;

import database.config.DatabaseConnection;
import database.dao.RoleDAO;
import javax.servlet.ServletException;
//import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import org.apache.log4j.Logger;

//@WebServlet({"/login", "/logout"})
public class AuthenticationServlet1 extends HttpServlet {

    private static final Logger logger = Logger.getLogger(AuthenticationServlet1.class);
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
  
        try (Connection conn = DatabaseConnection.getConnection();
                PreparedStatement pstmt = conn.prepareStatement("SELECT * FROM user_roles WHERE username=?")) {

            pstmt.setString(1, username);
            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                String storedPassword = rs.getString("password");
                String role = rs.getString("role");
                String department = rs.getString("department");
                java.sql.Date roleEndDate = rs.getDate("end_date");
                java.util.Date currentDate = new java.util.Date();
                if (roleEndDate != null && currentDate.after(roleEndDate)) {
                    response.sendRedirect("login.jsp?error=Role has expired");
                    request.setAttribute("error", "user has expired");
                    return;
                }
                if (storedPassword.equals(password)) {
                    HttpSession session = request.getSession();
                    session.setAttribute("user", username);
                    session.setAttribute("role", role);
                    session.setAttribute("department", department);
                    switch (role) {
                        case "Admin":
                            response.sendRedirect("admin/pages/dashboard.jsp");
                            break;
                        case "Member":
                            response.sendRedirect("member/dashboard.jsp");
                            break;
                        default:
                            request.setAttribute("error", ERROR_UNKNOWN_ROLE);
                            response.sendRedirect("login.jsp?error=" + ERROR_UNKNOWN_ROLE);
                    }
                } else {
                    request.setAttribute("error", ERROR_INVALID_CREDENTIALS);
                    response.sendRedirect("login.jsp?error=" + ERROR_INVALID_CREDENTIALS);
                }
            } else {
                request.setAttribute("error", ERROR_USER_NOT_FOUND);
                response.sendRedirect("login.jsp?error=" + ERROR_USER_NOT_FOUND);
            }
        } catch (Exception e) {
            logger.error("Error during login:", e);
            response.sendRedirect("login.jsp?error=" + ERROR_DATABASE);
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
