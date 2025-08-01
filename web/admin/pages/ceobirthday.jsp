
<%@page import="java.util.Map"%>
<%@page import="java.util.ArrayList"%>
<%@page import="java.util.HashMap"%>
<%@page import="java.util.Calendar"%>
<%@page import="java.util.Calendar"%>
<%@page import="Process.ProcessHBD"%>
<%@page import="java.util.Date"%>
<%@page import="java.util.List"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="database.obj.GetListHappyBirthday"%>
<%@page import="java.util.ResourceBundle"%>
<%@page import="java.util.Locale"%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    String userDepartment = (String) session.getAttribute("department");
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
            language = "en";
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
                <main>
                    <div class="container-fluid px-4 pt-4">
                        <div class="card mb-4">
                            <div class="card-header">
                                   <!--<h3 class="card-title"><%= bundle.getString("title_birth")%></h3>-->
                            </div>
                            <div class="card-header">
                                <i class="fas fa-table me-1"></i>
                                <%= bundle.getString("title_birth")%>
                            </div>
                            <div class="card-body">
                                <div class="table-content">
                                    <table id="datatablesSimple" class="table">
                                        <thead>
                                            <tr>
                                                <th><%=bundle.getString("no")%></th>
                                                <th><%=bundle.getString("name")%></th>
                                                <th><%=bundle.getString("gender")%></th>
                                                <th><%=bundle.getString("birthday")%></th>
                                                <th><%=bundle.getString("position")%></th>
                                                <th><%=bundle.getString("phone")%></th>
                                            </tr>
                                        </thead>

                                        <tbody>
                                            <%
                                                List<GetListHappyBirthday> birthdaysToday = ProcessHBD.process("CEO", userDepartment);
                                                try {
                                                    int rowNumber = 1;
                                                    if (birthdaysToday != null && !birthdaysToday.isEmpty()) {
                                                        SimpleDateFormat originalFormat = new SimpleDateFormat("yyyy-MM-dd");
                                                        SimpleDateFormat newFormat = new SimpleDateFormat("dd-MM-yyyy");
                                                        for (GetListHappyBirthday birthdayInfo : birthdaysToday) {
                                                            String formattedBirthday = "";
                                                            try {
                                                                Date date = originalFormat.parse(birthdayInfo.getBirthday());
                                                                formattedBirthday = newFormat.format(date);
                                                            } catch (Exception e) {
                                                                formattedBirthday = "Invalid date";
                                                            }
                                            %>
                                            <tr class="birthday-highlight">
                                                <td><%= rowNumber++%></td>
                                                <td><%= birthdayInfo.getName() != null ? birthdayInfo.getName() : "N/A"%></td>
                                                <td><%= birthdayInfo.getGender() != null ? birthdayInfo.getGender() : "N/A"%></td>
                                                <td><%= formattedBirthday%></td>
                                                <td><%= birthdayInfo.getPosition() != null ? birthdayInfo.getPosition() : "N/A"%></td>
                                                <td><%= birthdayInfo.getPhone_number() != null ? birthdayInfo.getPhone_number() : "N/A"%></td>
                                            </tr>
                                            <%
                                                }
                                            } else {
                                            %>
                                            <tr>
                                                <td colspan="6" class="no-birthdays text-center"><%= bundle.getString("warning_no_birthday")%></td>
                                            </tr>
                                            <%
                                                    }
                                                } catch (Exception e) {
                                                    out.println("<tr><td colspan='6' class='no-birthdays'>Error retrieving data.</td></tr>");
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
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js" crossorigin="anonymous"></script>
        <script src="../js/scripts.js"></script>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/Chart.js/2.8.0/Chart.min.js" crossorigin="anonymous"></script>

        <script src="https://cdn.jsdelivr.net/npm/simple-datatables@7.1.2/dist/umd/simple-datatables.min.js" crossorigin="anonymous"></script>
        <!--        <script src="js/datatables-simple-demo.js"></script>-->
    </body>
</html>
