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

@WebServlet("/admin/ImportStaff")
public class ImportStaff extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");

        if (!ServletFileUpload.isMultipartContent(request)) {
            response.getWriter().println("❌ Error: Form must have enctype=multipart/form-data.");
            return;
        }

        Connection conn = null;
        PreparedStatement psStaff = null;
        XSSFWorkbook workbook = null;

        int successCount = 0;
        int failCount = 0;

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
                request.getSession().setAttribute("error", "No valid Excel file uploaded.");
                response.sendRedirect(request.getContextPath() + "/admin/pages/import.jsp");
                return;
            }

            InputStream inputStream = fileItem.getInputStream();
            workbook = new XSSFWorkbook(inputStream);
            Sheet sheet = workbook.getSheetAt(0);

            conn = DatabaseConnection.getConnection();

            String sql = "INSERT INTO staff (staff_code, name, gender, birthday, position, department, email, phone_number) "
                    + "VALUES (?, ?, ?, ?, ?, ?, ?, ?) "
                    + "ON DUPLICATE KEY UPDATE name=VALUES(name), gender=VALUES(gender), birthday=VALUES(birthday), "
                    + "position=VALUES(position), department=VALUES(department), email=VALUES(email), phone_number=VALUES(phone_number)";
            psStaff = conn.prepareStatement(sql);

            for (int i = 1; i <= sheet.getLastRowNum(); i++) {
                Row row = sheet.getRow(i);
                if (row == null) {
                    continue;
                }

                try {
                    String staffCode = getCellValueAsString(row.getCell(0));
                    String name = getCellValueAsString(row.getCell(1));
                    String gender = getCellValueAsString(row.getCell(2));
                    String birthdayRaw = getCellValueAsString(row.getCell(3)); // can be date or string
                    String position = getCellValueAsString(row.getCell(4));
                    String department = getCellValueAsString(row.getCell(5));
                    String email = getCellValueAsString(row.getCell(6));
                    String phone = getCellValueAsString(row.getCell(7));
                    if (staffCode.isEmpty() || name.isEmpty() || gender.isEmpty() || birthdayRaw.isEmpty()) {
                        failCount++;
                        continue;
                    }

                    psStaff.setString(1, staffCode);
                    psStaff.setString(2, name);
                    psStaff.setString(3, gender);

                    String birthday = convertDateFormat(row.getCell(3));
                    if (birthday != null && !birthday.isEmpty()) {
                        psStaff.setDate(4, java.sql.Date.valueOf(birthday));
                    } else {
                        psStaff.setNull(4, Types.DATE);
                    }

                    psStaff.setString(5, position);
                    psStaff.setString(6, department);
                    psStaff.setString(7, email);
                    psStaff.setString(8, phone);

                    psStaff.executeUpdate();
                    successCount++;

                } catch (Exception rowEx) {
                    System.err.println("❌ Error at row " + (i + 1) + ": " + rowEx.getMessage());
                    failCount++;
                }
            }

            request.getSession().setAttribute("message", "✅ Imported: " + successCount + " | ❌ Failed: " + failCount);
            response.sendRedirect(request.getContextPath() + "/admin/pages/import.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            request.getSession().setAttribute("error", "❌ Import failed: " + e.getMessage());
            response.sendRedirect(request.getContextPath() + "/admin/pages/import.jsp");

        } finally {
            try {
                if (psStaff != null) {
                    psStaff.close();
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


    private String convertDateFormat(Cell cell) {
        if (cell == null) {
            return null;
        }

        try {
            if (cell.getCellType() == CellType.NUMERIC && DateUtil.isCellDateFormatted(cell)) {
                java.util.Date date = cell.getDateCellValue();
                java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("yyyy-MM-dd");
                return sdf.format(date);
            } else if (cell.getCellType() == CellType.STRING) {
                String raw = cell.getStringCellValue().trim();
                if (raw.matches("\\d{2}/\\d{2}/\\d{4}")) {
                    java.text.SimpleDateFormat inputFormat = new java.text.SimpleDateFormat("dd/MM/yyyy");
                    java.text.SimpleDateFormat outputFormat = new java.text.SimpleDateFormat("yyyy-MM-dd");
                    java.util.Date parsedDate = inputFormat.parse(raw);
                    return outputFormat.format(parsedDate);
                }
            }
        } catch (Exception e) {
            return null;
        }
        return null;
    }

    private String getCellValueAsString(Cell cell) {
        if (cell == null) {
            return "";
        }
        try {
            switch (cell.getCellType()) {
                case STRING:
                    return cell.getStringCellValue().trim();
                case NUMERIC:
                    if (DateUtil.isCellDateFormatted(cell)) {
                        java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("yyyy-MM-dd");
                        return sdf.format(cell.getDateCellValue());
                    } else {
                        return String.valueOf((long) cell.getNumericCellValue()); 
                    }
                case BOOLEAN:
                    return String.valueOf(cell.getBooleanCellValue());
                case FORMULA:
                    return cell.getCellFormula();
                default:
                    return "";
            }
        } catch (Exception e) {
            return "";
        }
    }
}
