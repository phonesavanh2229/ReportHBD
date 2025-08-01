package servlet;

import common.Common;
import database.dao.ReminderSmsDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/admin/remind")
public class ReminderServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        String staff_code = request.getParameter("staffCode");
        String name = request.getParameter("name");
        String department = request.getParameter("department");
        String phone = request.getParameter("phone");
        String formatPhone = Common.standardISDN(phone);
        String staffCodeOld = request.getParameter("oldStaffCode");

        if (action.equals("add")) {
            boolean insertRemind = ReminderSmsDAO.insertRemind(staff_code, name, department, formatPhone);
            if (insertRemind) {
                request.getSession().setAttribute("message", "added seccessfuly");
                response.sendRedirect(request.getContextPath() + "/admin/pages/reminderSms.jsp");
                return;
            } else {
                request.getSession().setAttribute("error", "check somthing went wrong");
            }
        }
        if (action.equals("edit")) {
            boolean editRemind = ReminderSmsDAO.editRemindData(staff_code, name, department, formatPhone);
            if (editRemind) {
                request.getSession().setAttribute("message", "updated successfully");
                response.sendRedirect(request.getContextPath() + "/admin/pages/reminderSms.jsp");
                return;

            } else {
                request.getSession().setAttribute("error", "update failed");
            }
        }
        if (action.equals("delete")) {
            boolean insertRemind = ReminderSmsDAO.deleteRemind(staff_code);
            if (insertRemind) {
                request.getSession().setAttribute("message", "delete");
            }
        }
        response.sendRedirect(request.getContextPath() + "/admin/pages/reminderSms.jsp");
    }
}
