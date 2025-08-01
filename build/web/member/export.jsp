<%@page import="Process.ProcessHBD"%>
<%@page import="database.obj.GetListHappyBirthday"%>
<%@page import="database.obj.GetListHappyBirthday"%>
<%@page import="java.util.Locale"%>
<%@page import="java.util.Date"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.util.List"%>
<%@page import="java.util.ResourceBundle"%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String userDepartment = (String) request.getAttribute("department");
    String message = (String) request.getSession().getAttribute("message");
    String error = (String) request.getSession().getAttribute("error");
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
    <jsp:include page="header.jsp"/>

    <body class="sb-nav-fixed main">
        <jsp:include page="navbar.jsp"/>
        <div id="layoutSidenav">
            <div id="layoutSidenav_nav">
                <nav class="sb-sidenav accordion sb-sidenav-dark" id="sidenavAccordion">
                    <div class="sb-sidenav-menu">
                        <jsp:include page="sidebar.jsp"/>
                    </div>

                </nav>
            </div>
            <div id="layoutSidenav_content">
                <%                    if (message != null) {
                %>
                <script>
                    Swal.fire({
                        title: 'Success!',
                        text: '<%= message%>',
                        icon: 'success',
                        confirmButtonText: 'OK'
                    });
                </script>
                <%
                    request.getSession().removeAttribute("message");
                } else if (error != null) {
                %>
                <script>
                    Swal.fire({
                        title: 'Error!',
                        text: '<%= error%>',
                        icon: 'error',
                        confirmButtonText: 'OK'
                    });
                </script>
                <%
                        request.getSession().removeAttribute("error");
                    }
                %>
                <main>
                    <div class="container-fluid px-4">
                        <div class="content-header">
                            <div class="container-fluid">
                                <h1 class="m-3 text-center"><%= bundle.getString("birthday_report")%></h1>
                            </div>
                        </div>
                        <div class="text-center mb-3">
                            <a href="<%=request.getContextPath()%>/admin/exportExcel" class="btn btn-success">
                                <i class="fas fa-file-excel"></i> <%= bundle.getString("download_report")%>
                            </a>
                        </div>
                        <div class="card mb-4">
                            <div class="card-header">
                                <i class="fas fa-table me-1"></i>
                                <%= bundle.getString("add_staff")%>
                            </div>
                            <div class="card-body">
                                <div class="table-content">
                                    <table id="datatablesSimple" class="table table-responsive">
                                        <thead>
                                            <tr>
                                                <th><%= bundle.getString("no")%></th>
                                                <th><%= bundle.getString("staff_code")%></th>
                                                <th><%= bundle.getString("name")%></th>
                                                <th><%= bundle.getString("gender")%></th>
                                                <th><%= bundle.getString("birthday")%></th>
                                                <th><%= bundle.getString("position")%></th>
                                                <th><%= bundle.getString("department")%></th>
                                                <!--<th><%= bundle.getString("email")%></th>-->
                                                <th><%= bundle.getString("phone")%></th>
                                            </tr>
                                        </thead>

                                        <tbody>
                                            <%
                                                List<GetListHappyBirthday> birthdays = ProcessHBD.process(null, userDepartment);
                                                int rowNumber = 1;
                                                SimpleDateFormat dateFormat = new SimpleDateFormat("dd-MM-yyyy");
                                                if (birthdays != null && !birthdays.isEmpty()) {
                                                    for (GetListHappyBirthday birthday : birthdays) {
                                                        String formattedDate = "";
                                                        try {
                                                            Date date = new SimpleDateFormat("yyyy-MM-dd").parse(birthday.getBirthday());
                                                            formattedDate = dateFormat.format(date);
                                                        } catch (Exception e) {
                                                            formattedDate = "Invalid Date";
                                                        }
                                            %>
                                            <tr>
                                                <td><%= rowNumber++%></td>
                                                <td><%= birthday.getStaff_code()%></td>
                                                <td><%= birthday.getName()%></td>
                                                <td><%= birthday.getGender()%></td>
                                                <td><%= formattedDate%></td>
                                                <td><%= birthday.getPosition()%></td>
                                                <td><%= birthday.getDepartment()%></td>
                                                <!--<td><%= birthday.getEmail()%></td>-->
                                                <td><%= birthday.getPhone_number()%></td>
                                            </tr>
                                            <%      }
                                            } else {%>
                                            <tr>
                                                <td colspan="9" class="text-center"><%= bundle.getString("warning_no_birthday")%></td>
                                            </tr>
                                            <% }%>

                                        </tbody>
                                    </table>
                                </div>

                            </div>

                        </div>
                    </div>
                </main>

            </div>

        </div>
        <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
        <!-- Include SweetAlert -->
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js" crossorigin="anonymous"></script>
        <script src="./js/scripts.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/simple-datatables@7.1.2/dist/umd/simple-datatables.min.js" crossorigin="anonymous"></script>
        <!--<script src="js/datatables-simple-demo.js"></script>-->
    </body>
</html>
