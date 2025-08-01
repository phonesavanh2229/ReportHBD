package servlet;



import java.io.IOException;
import java.io.PrintWriter;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import database.obj.GetListHappyBirthday;
import Process.ProcessHBD;

//@WebServlet({"/member/exportExcel", "/admin/exportExcel"})
public class ExcelExportServlet extends HttpServlet {

    private static final String DATE_INPUT_FORMAT = "yyyy-MM-dd";
    private static final String DATE_OUTPUT_FORMAT = "dd-MM-yyyy"; 

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
          String userDepartment = (String) request.getAttribute("department");

        setResponseHeaders(response);
        List<GetListHappyBirthday> birthdaysToday = ProcessHBD.process(null,userDepartment);

        try (PrintWriter out = response.getWriter()) {
            writeExcelHeader(out);
            writeBirthdayData(out, birthdaysToday);
        } catch (IOException e) {
            System.err.println("Error writing to response: " + e.getMessage());
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, 
                               "Unable to generate report.");
        }
    }

    private boolean hasExportPermission(String role) {
        return "admin".equals(role) || "member".equals(role);
    }

    private void setResponseHeaders(HttpServletResponse response) {
        response.setContentType("application/vnd.ms-excel");
        response.setHeader("Content-Disposition", "attachment; filename=\"birthday_report.xls\"");
    }

    private void writeExcelHeader(PrintWriter out) {
        out.println("No.\tStaff Code\tName\tGender\tBirthday\tPosition\tDepartment\tEmail\tPhone");
    }

    private void writeBirthdayData(PrintWriter out, List<GetListHappyBirthday> birthdaysToday) {
        SimpleDateFormat inputFormat = new SimpleDateFormat(DATE_INPUT_FORMAT);
        SimpleDateFormat outputFormat = new SimpleDateFormat(DATE_OUTPUT_FORMAT);
        int rowNumber = 1;

        for (GetListHappyBirthday birthdayInfo : birthdaysToday) {
            String formattedBirthday = "'" + formatBirthday(birthdayInfo.getBirthday(), inputFormat, outputFormat) + "'";

            out.printf("%d\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n",
                    rowNumber++,
                    birthdayInfo.getStaff_code(),
                    birthdayInfo.getName(),
                    birthdayInfo.getGender(),
                    formattedBirthday,
                    birthdayInfo.getPosition(),
                    birthdayInfo.getDepartment(),
                    birthdayInfo.getEmail(),
                    birthdayInfo.getPhone_number());
        }
    }

    private String formatBirthday(String birthday, SimpleDateFormat inputFormat, SimpleDateFormat outputFormat) {
        try {
            Date birthdayDate = inputFormat.parse(birthday);
            return outputFormat.format(birthdayDate);
        } catch (ParseException e) {
            System.err.println("Date parsing error for: " + birthday);
            return "Invalid date";
        }
    }
}
