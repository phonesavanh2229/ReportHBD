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
    String successMessage = (String) session.getAttribute("message");
    String errorMessage = (String) session.getAttribute("error");
    if (session == null || session.getAttribute("user") == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
    SimpleDateFormat newFormat = new SimpleDateFormat("dd-MM-yyyy");
    Date currentDate = new Date();
    String formattedDate = newFormat.format(currentDate);
    List<GetListHappyBirthday> birthdaysToday = ProcessHBD.process(null, userDepartment);
    int size = (birthdaysToday != null) ? birthdaysToday.size() : 0;
    int maleCount = 0;
    int femaleCount = 0;
    if (birthdaysToday != null) {
        for (GetListHappyBirthday staff : birthdaysToday) {
            String gender = staff.getGender();
            if ("Male".equalsIgnoreCase(gender)) {
                maleCount++;
            } else if ("Female".equalsIgnoreCase(gender)) {
                femaleCount++;
            }
        }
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
        <% if (successMessage != null) {%>
        <script>
            Swal.fire({
                icon: "success",
                title: "Success",
                text: "<%= successMessage%>",
            });</script>
            <% session.removeAttribute("message");
            } else if (errorMessage != null) {%>
        <script>
            Swal.fire({
                icon: "error",
                title: "Failed",
                text: "<%= errorMessage%>",
            });
        </script>
        <% session.removeAttribute("error");
            }%>
        <jsp:include page="navbar.jsp"/>
        <div id="layoutSidenav" >

            <div id="layoutSidenav_nav">
                <nav class="sb-sidenav accordion sb-sidenav-dark" id="sidenavAccordion">
                    <div class="sb-sidenav-menu">
                        <jsp:include page="sidebar.jsp"/>
                    </div>

                </nav>
            </div>
            <div id="layoutSidenav_content">
                <main>
                    <div class="container-fluid px-4">
                        <h1 class="mt-4"><%= bundle.getString("dashboard")%></h1>

                        <div class="row">
                            <div class="col-xl-4 col-md-6">
                                <div class="card bg-primary text-white mb-4">
                                    <div class="card-body text-center d-flex align-items-center justify-content-between">
                                        <span class="fs-2 fw-bold"><%= size%></span>
                                        <i class="ion ion-person fs-1"></i>
                                    </div>
                                    <div class="card-footer text-center">
                                        <span><%= bundle.getString("Total_Birthdays")%></span>
                                    </div>
                                </div>
                            </div>

                            <div class="col-xl-4 col-md-6">
                                <div class="card bg-warning text-white mb-4">
                                    <div class="card-body text-center d-flex align-items-center justify-content-between">
                                        <span class="fs-2 fw-bold"><%= maleCount%></span>
                                        <i class="ion ion-male fs-1"></i>
                                    </div>
                                    <div class="card-footer text-center">
                                        <span><%= bundle.getString("male")%></span>
                                    </div>
                                </div>
                            </div>

                            <div class="col-xl-4 col-md-6">
                                <div class="card bg-success text-white mb-4">
                                    <div class="card-body text-center d-flex align-items-center justify-content-between">
                                        <span class="fs-2 fw-bold"><%= femaleCount%></span>
                                        <i class="ion ion-female fs-1"></i>
                                    </div>
                                    <div class="card-footer text-center">
                                        <span><%= bundle.getString("female")%></span>
                                    </div>
                                </div>
                            </div>


                        </div>

                        <div class="card mb-4">
                            <div class="card-header">
                                <i class="fas fa-table me-1"></i>
                                <h3><%= bundle.getString("list_staff_name")%></h3>
                            </div>
                            <div class="card-body">
                                <div class="table-content">
                                    <table id="datatablesSimple" class="table table-head-fixed">
                                        <thead>
                                            <tr>
                                                <th>#</th>
                                                <th><%= bundle.getString("name")%></th>
                                                <th><%= bundle.getString("gender")%></th>
                                                <th><%= bundle.getString("birthday")%></th>
                                                <th><%= bundle.getString("position")%></th>
                                                <th><%= bundle.getString("department")%></th>
                                                <th><%= bundle.getString("email")%></th>
                                                <th><%= bundle.getString("phone")%></th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <% if (birthdaysToday != null && !birthdaysToday.isEmpty()) {
                                                    int rowNumber = 1;
                                                    for (GetListHappyBirthday staff : birthdaysToday) {%>
                                            <tr>
                                                <td><%= rowNumber++%></td>
                                                <td><%= staff.getName()%></td>
                                                <td><%= staff.getGender()%></td>
                                                <td><%=formattedDate%></td>
                                                <td><%= staff.getPosition()%></td>
                                                <td><%= staff.getDepartment()%></td>
                                                <td><%= staff.getEmail()%></td>
                                                <td><%= staff.getPhone_number()%></td>
                                            </tr>
                                            <%  }
                                            } else {%>
                                            <tr>
                                                <td class="text-center" colspan="8"><%= bundle.getString("warning_no_birthday")%></td>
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
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js" crossorigin="anonymous"></script>
        <script src="./js/scripts.js"></script>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/Chart.js/2.8.0/Chart.min.js" crossorigin="anonymous"></script>
        <script src="https://cdn.jsdelivr.net/npm/simple-datatables@7.1.2/dist/umd/simple-datatables.min.js" crossorigin="anonymous"></script>
    </body>
</html>
