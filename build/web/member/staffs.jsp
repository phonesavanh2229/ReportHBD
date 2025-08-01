<%@page import="database.dao.DbHappyBirthday"%>
<%@page import="database.obj.GetListHappyBirthday"%>
<%@page import="database.obj.StaffDepartment"%>
<%@page import="java.util.List"%>
<%@page import="java.util.ResourceBundle"%>
<%@page import="java.util.Locale"%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String successMessage = (String) session.getAttribute("message");
    String errorMessage = (String) session.getAttribute("error");
    if (successMessage != null) {
        session.removeAttribute("message");
    }
    if (errorMessage != null) {
        session.removeAttribute("error");
    }
    if (session == null || session.getAttribute("user") == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
    String language = request.getParameter("lang");
    if (language != null) {
        session.setAttribute("lang", language);
    } else {
        language = (String) session.getAttribute("lang");
        if (language == null) {
            language = "en"; // Default to English if no language is set
        }
    }

    Locale locale = new Locale(language);
    ResourceBundle bundle = ResourceBundle.getBundle("messages", locale);

%>


<!DOCTYPE html>
<html lang="en">
    <head>
        <jsp:include page="header.jsp" />
    </head>
    <body class="sb-nav-fixed main">
        <jsp:include page="navbar.jsp"/>
        <div id="layoutSidenav">
            <jsp:include page="sidebar.jsp"/>

            <div id="layoutSidenav_content">

                <main>
                    <div class="container-fluid px-4 pt-5">
                        <h1 class="mt-4"><%= bundle.getString("title_manage_staff")%></h1>


                        <div class="row mb-3">

                        </div>
                        <div class="card mb-4">
                            <div class="card-header">
                                <i class="fas fa-table me-1"></i>

                            </div>

                            <div class="card-body">
                                <!-- Wrapping the table with a container for scrolling -->
                                <div class="table-content">
                                    <table id="example" class="table table-condensed">
                                        <thead>
                                            <tr>
                                                <th><%= bundle.getString("no")%></th>
                                                <th><%= bundle.getString("staff_code")%></th>
                                                <th><%= bundle.getString("name")%></th>
                                                <th><%= bundle.getString("gender")%></th>
                                                <th><%= bundle.getString("birthday")%></th>
                                                <th><%= bundle.getString("position")%></th>
                                                <th><%= bundle.getString("department")%></th>
                                                <th><%= bundle.getString("phone")%></th>
                                                <th><%= bundle.getString("email")%></th>

                                            </tr>
                                        </thead>
                                        <tbody>
                                            <%
                                                String userDepartment = (String) session.getAttribute("department");
                                                String selectedDepartment = request.getParameter("departments");
                                                try {
                                                    DbHappyBirthday dbHappyBirthday = new DbHappyBirthday();
                                                    List<GetListHappyBirthday> lstStaff;
                                                    List<StaffDepartment> lststaffDepartment = dbHappyBirthday.getStaffDepartment(userDepartment);;

                                                    try {
                                                        if (selectedDepartment == null || selectedDepartment.isEmpty() || "all".equals(selectedDepartment)) {
                                                            lststaffDepartment = dbHappyBirthday.getStaffDepartment("");
                                                            lstStaff = dbHappyBirthday.getListHBD(userDepartment);
                                                        } else {
                                                            lststaffDepartment = dbHappyBirthday.getStaffDepartment(selectedDepartment);
                                                            lstStaff = dbHappyBirthday.getListHBDByDepartment(selectedDepartment);
                                                        }
                                                    } catch (Exception e) {
                                                        e.printStackTrace();
                                                    }

                                                    int rowCount = 1;
                                                    if (lststaffDepartment != null && !lststaffDepartment.isEmpty()) {
                                                        for (StaffDepartment staff : lststaffDepartment) {
                                                            String staffCode = staff.getStaff_code();
                                                            String name = staff.getName();
                                                            String gender = staff.getGender();
                                                            String birthday = staff.getBirthday();
                                                            String position = staff.getPosition();
                                                            String department = staff.getDepartment();
                                                            String phoneNumber = staff.getPhone_number();
                                                            String email = staff.getEmail();
                                            %>
                                            <tr>
                                                <td><%= rowCount++%></td>
                                                <td><%= staffCode%></td>
                                                <td><%= name%></td>
                                                <td><%= gender%></td>
                                                <td><%= birthday%></td>
                                                <td><%= position%></td>
                                                <td><%= department%></td>
                                                <td><%= phoneNumber%></td>
                                                <td><%= email%></td>

                                            </tr>
                                            <%
                                                }
                                            } else {
                                            %>
                                            <tr>
                                                <td colspan="11" class="text-center">No staff found.</td>
                                            </tr>
                                            <%
                                                    }
                                                } catch (Exception e) {
                                                    out.println("<tr><td colspan='11' class='text-center'>Error retrieving data.</td></tr>");
                                                }
                                            %>

                                        </tbody>
                                    </table>
                                </div>
                            </div>

                        </div>
                    </div>
                </main>
            </div>
        </div>

        <script>
            $(document).ready(function () {
                $('#example').DataTable({
                    paging: true, // Enable pagination
                    searching: true, // Enable search
                    ordering: true, // Enable column sorting
                    info: true, // Show table information
                    lengthMenu: [5, 10, 25, 50], // Rows per page
                    language: {
                        search: "Search:",
                        lengthMenu: "Show _MENU_ entries"

                    }
                });
            });
        </script>
        <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js" crossorigin="anonymous"></script>
        <script src="./js/scripts.js"></script>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/Chart.js/2.8.0/Chart.min.js" crossorigin="anonymous"></script>
    </body>
</html>

