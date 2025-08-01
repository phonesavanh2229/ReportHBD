<%@page import="database.obj.GetListHappyBirthday"%>
<%@page import="Process.ProcessHBD"%>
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
                    <div class="container-fluid px-4 mt-4">
                        <div class="card shadow-sm">
                            <div class="card-header bg-success text-white">
                                <h4 class="mb-0"><i class="fas fa-file-excel me-2"></i> Import Reminder List (Excel)</h4>
                            </div>
                            <div class="card-body">
                                <form action="${pageContext.request.contextPath}/admin/ImportExcelServlet" method="post" enctype="multipart/form-data">
                                    <div class="mb-3">
                                        <label for="excelFile" class="form-label">Select Excel File (.xlsx)</label>
                                        <input type="file" class="form-control" id="excelFile" name="excelFile" accept=".xlsx" required>
                                    </div>
                                    <button type="submit" class="btn btn-dark">
                                        <i class="fas fa-upload me-1"></i> Upload & Import
                                    </button>
                                </form>
                            </div>
                        </div>
                        <div class="card shadow-sm">
                            <div class="card-header bg-success text-white">
                                <h4 class="mb-0"><i class="fas fa-file-excel me-2"></i> Import Staff List (Excel)</h4>
                            </div>
                            <div class="card-body">
                                <form action="${pageContext.request.contextPath}/admin/ImportStaff" method="post" enctype="multipart/form-data">
                                    <div class="mb-3">
                                        <label for="excelFile" class="form-label">Select Excel File (.xlsx)</label>
                                        <input type="file" class="form-control" id="excelFile" name="excelFile" accept=".xlsx" required>
                                    </div>
                                    <button type="submit" class="btn btn-dark">
                                        <i class="fas fa-upload me-1"></i> Upload & Import
                                    </button>
                                </form>
                            </div>
                        </div>
                    </div>
                </main>

            </div>
            <%--<jsp:include page="formAdd.jsp"/>--%>
        </div>
    </body>
</html>
