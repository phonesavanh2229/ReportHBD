

<%@page import="database.obj.UserRole"%>
<%@page import="database.dao.RoleDAO"%>
<%@page import="java.util.List"%>
<%@page import="java.util.ResourceBundle"%>
<%@page import="java.util.Locale"%>
<%@include file="resourceBundle.jsp" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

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
                <%                    String message = (String) request.getSession().getAttribute("message");
                    String error = (String) request.getSession().getAttribute("error");
                    if (message != null) {
                %>
                <script>
                    Swal.fire({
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
                        <div class="content-header text-center pt-5">
                            <h1 class="m-0"><%=bundle.getString("title_role_manage")%></h1>
                        </div>
                        <div class="row mb-3">
                            <div class="col text-end">
                                <button class="btn btn-success mb-4" data-bs-toggle="modal" data-bs-target="#addModal">
                                    <i class="fas fa-plus-circle me-1"></i> <%=bundle.getString("title_add_role")%>
                                </button>
                            </div>
                        </div>
                        <div class="card mb-4">
                            <div class="card-header">
                                <i class="fas fa-table me-1"></i>
                                <%= bundle.getString("add_staff")%>
                            </div>
                            <div class="card-body">
                                <div class="table-responsive">
                                    <table id="myTable" class="table table-bordered table-hover">
                                        <thead class="table-light">
                                            <tr>
                                                <th><%=bundle.getString("staff_code")%></th>
                                                <th><%=bundle.getString("name")%></th>
                                                <th><%=bundle.getString("role")%></th>
                                                <th><%=bundle.getString("department")%></th>
                                                <th><%=bundle.getString("phone")%></th>
                                                <th>Created Date</th>
                                                <th>End Expire</th>
                                                <th>Status</th>
                                                <th><%=bundle.getString("action")%></th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <%
                                                RoleDAO roleDAO = new RoleDAO();
                                                List<UserRole> roles = roleDAO.getAllRoles();
                                                if (roles.isEmpty()) {
                                            %>
                                            <tr>
                                                <td colspan="9" class="text-center">No roles found.</td>
                                            </tr>
                                            <%
                                            } else {
                                                for (UserRole userRole : roles) {
                                            %>
                                            <tr>
                                                <td><%= userRole.getStaffCode()%></td>
                                                <td><%= userRole.getUsername()%></td>
                                                <td><%= userRole.getRole()%></td>
                                                <td><%= userRole.getDepartment()%></td>
                                                <td><%= userRole.getPhone()%></td>
                                                <td><%= userRole.getCreated_at()%></td>
                                                <td class="text-danger"><%= userRole.getEndDate()%></td>
                                                <td>
                                                    <form action="${pageContext.request.contextPath}/UserStatus" method="post">
                                                        <input type="hidden" name="staffcode" value="<%= userRole.getStaffCode()%>" />
                                                        <select name="status" class="form-select form-select-sm" onchange="this.form.submit()">
                                                            <option value="1" <%= userRole.getStatus() == 1 ? "selected" : ""%>>Active</option>
                                                            <option value="0" <%= userRole.getStatus() == 0 ? "selected" : ""%>>Disable</option>
                                                        </select>
                                                    </form>
                                                </td>
                                                <td>
                                                    <div class="d-flex gap-2">
                                                        <!-- Reset Password Button -->
                                                        <button class="btn btn-outline-warning rounded-pill px-3 py-1 shadow-sm d-flex align-items-center gap-1"
                                                                data-bs-toggle="modal"
                                                                data-bs-target="#resetPasswordModal"
                                                                data-username="<%= userRole.getUsername()%>" 
                                                                data-staffcode="<%= userRole.getStaffCode()%>"
                                                                title="Reset Password">
                                                            <i class="fas fa-unlock-alt"></i> <span class="d-none d-md-inline">Reset</span>
                                                        </button>

                                                        <!-- Edit User Button -->
                                                        <button class="btn btn-outline-primary rounded-pill px-3 py-1 shadow-sm d-flex align-items-center gap-1"
                                                                data-bs-toggle="modal"
                                                                data-bs-target="#editModal"
                                                                data-staffcode="<%= userRole.getStaffCode()%>"
                                                                data-username="<%= userRole.getUsername()%>"
                                                                data-department="<%= userRole.getDepartment()%>"
                                                                data-role="<%= userRole.getRole()%>"
                                                                data-phone="<%= userRole.getPhone()%>"
                                                                title="Edit User">
                                                            <i class="fas fa-edit"></i> <span class="d-none d-md-inline">Edit</span>
                                                        </button>

                                                        <!-- Delete User Button -->
                                                        <form action="${pageContext.request.contextPath}/admin/manageUserRole" method="post" class="m-0 p-0">
                                                            <input type="hidden" name="action" value="delete">
                                                            <input type="hidden" name="staffCode" value="<%= userRole.getStaffCode()%>">
                                                            <button type="button"
                                                                    class="btn btn-outline-danger rounded-pill px-3 py-1 shadow-sm d-flex align-items-center gap-1"
                                                                    onclick="confirmDelete(event);"
                                                                    title="Delete User">
                                                                <i class="fas fa-trash-alt"></i> <span class="d-none d-md-inline">Delete</span>
                                                            </button>
                                                        </form>
                                                    </div>


                                                </td>
                                            </tr>
                                            <%
                                                    }
                                                }
                                            %>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                            <jsp:include page="formAddRoles.jsp"/>
                            <jsp:include page="resetPassword.jsp"/>
                            <jsp:include page="formEditRoles.jsp"/>
                        </div>
                    </div>
                </main>
            </div>
            <%--<jsp:include page="formAdd.jsp"/>--%>


        </div>


        <script>
            const tooltipTriggerList = document.querySelectorAll('[data-bs-toggle="tooltip"]');
            const tooltipList = [...tooltipTriggerList].map(el => new bootstrap.Tooltip(el));
            const editModal = document.getElementById('editModal');

            editModal.addEventListener('show.bs.modal', function (event) {
                // ปุ่มที่กดเพื่อเปิด modal
                const button = event.relatedTarget;

                // ดึงข้อมูลจาก data attribute
                const staffCode = button.getAttribute('data-staffcode') || "";
                const username = button.getAttribute('data-username') || "";
                const department = button.getAttribute('data-department') || "";
                const role = button.getAttribute('data-role') || "";
                const phone = button.getAttribute('data-phone') || "";

                // ใส่ข้อมูลลงในฟิลด์ modal
                document.getElementById('editStaffCode').value = staffCode;
                document.getElementById('editUsername').value = username;
                document.getElementById('editDepartment').value = department;
                document.getElementById('editRole').value = role;
                document.getElementById('editPhone').value = phone;
            });

            document.getElementById('resetPasswordModal').addEventListener('show.bs.modal', function (event) {
                const button = event.relatedTarget;
                const username = button.getAttribute('data-username');
                const staffCode = button.getAttribute('data-staffcode');
                document.getElementById('resetUsername').value = username;
                document.getElementById('resetStaffCode').value = staffCode;
            });
            function confirmDelete(event) {
                const staffCode = event.target.getAttribute('data-staffcode');
                Swal.fire({
                    title: 'Are you sure?',
                    text: 'You won\'t be able to revert this!',
                    icon: 'warning',
                    showCancelButton: true,
                    confirmButtonText: 'Yes, delete it!',
                    cancelButtonText: 'Cancel',
                    reverseButtons: true
                }).then((result) => {
                    if (result.isConfirmed) {
                        const form = event.target.closest('form');
                        form.submit();
                    }
                });
            }
        </script>
    </body>
</html>
