package servlet;

import database.config.DatabaseConnection;
import java.io.*;
import java.sql.*;
import java.util.List;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import org.apache.poi.ss.usermodel.*;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;

import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.disk.DiskFileItemFactory;
import org.apache.commons.fileupload.servlet.ServletFileUpload;

@WebServlet("/admin/ImportExcelServlet")
public class ImportExcelServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

        if (!ServletFileUpload.isMultipartContent(request)) {
            response.getWriter().println("❌ Error: Form must have enctype=multipart/form-data.");
            return;
        }

        Connection conn = null;
        PreparedStatement ps = null;
        XSSFWorkbook workbook = null;

        try {

            DiskFileItemFactory factory = new DiskFileItemFactory();
            ServletFileUpload upload = new ServletFileUpload(factory);


            List<FileItem> items = upload.parseRequest(request);
            FileItem fileItem = null;

            for (FileItem item : items) {
                if (!item.isFormField() && item.getName().endsWith(".xlsx")) {
                    fileItem = item;
                    break;
                }
            }

            if (fileItem == null) {
                response.getWriter().println("❌ No valid Excel file uploaded.");
                return;
            }


            InputStream inputStream = fileItem.getInputStream();
            workbook = new XSSFWorkbook(inputStream);
            Sheet sheet = workbook.getSheetAt(0);


            conn = DatabaseConnection.getConnection();

            String sql = "INSERT INTO remind (staff_code, name, department, phone_number) VALUES (?, ?, ?, ?)";
            ps = conn.prepareStatement(sql);


            for (int i = 1; i <= sheet.getLastRowNum(); i++) {
                Row row = sheet.getRow(i);
                if (row == null) {
                    continue;
                }

                String staffCode = getCellStringValue(row.getCell(0));
                String name = getCellStringValue(row.getCell(1));
                String department = getCellStringValue(row.getCell(2));
                String phone = getCellStringValue(row.getCell(3));

                if (staffCode.isEmpty() && name.isEmpty() && department.isEmpty() && phone.isEmpty()) {
                    continue;
                }

                ps.setString(1, staffCode);
                ps.setString(2, name);
                ps.setString(3, department);
                ps.setString(4, phone);

                ps.executeUpdate();
            }
            request.getSession().setAttribute("message", "inserted successfully!");
            response.sendRedirect(request.getContextPath() + "/admin/pages/import.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("❌ Import failed: " + e.getMessage());
        } finally {
            try {
                if (ps != null) {
                    ps.close();
                }
            } catch (Exception ignored) {
            }
            try {
                if (conn != null) {
                    conn.close();
                }
            } catch (Exception ignored) {
            }
            try {
                if (workbook != null) {
                    workbook.close();
                }
            } catch (Exception ignored) {
            }
        }
    }
    private String getCellStringValue(Cell cell) {
        if (cell == null) {
            return "";
        }
        cell.setCellType(CellType.STRING);
        return cell.getStringCellValue().trim();
    }
}
