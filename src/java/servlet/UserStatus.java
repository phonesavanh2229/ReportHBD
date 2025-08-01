/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package servlet;

import database.dao.RoleDAO;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 *
 * @author stl_sdd_phonesavanh
 */
public class UserStatus extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String staffcode = request.getParameter("staffcode");
        String statusParam = request.getParameter("status");
        int status = Integer.parseInt(statusParam);
        boolean updateStatus = RoleDAO.updateStatus(staffcode, status);

        if (staffcode == null || statusParam == null) {
            request.getSession().setAttribute("error", "empty!");
        }
        if (updateStatus) {
            request.getSession().setAttribute("message", "update status successfully!");
        } else {
            request.getSession().setAttribute("error", "update status wrong!");
        }
        response.sendRedirect(request.getContextPath() + "/admin/pages/roles.jsp");
    }
}
