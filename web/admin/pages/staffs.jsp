
<%@page import="database.obj.StaffDepartment"%>
<%@page import="database.obj.GetListHappyBirthday"%>
<%@page import="database.dao.DbHappyBirthday"%>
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
    language = (language != null) ? language : (String) request.getAttribute("lang");
    language = (language != null) ? language : "en";

    Locale locale = new Locale(language);
    ResourceBundle bundle = ResourceBundle.getBundle("messages", locale);

%>


<!DOCTYPE html>
<html lang="en">
    <jsp:include page="header.jsp"/>
    <body class="sb-nav-fixed main">
        <jsp:include page="navbar.jsp"/>
        <div id="layoutSidenav">
            <nav class="sb-sidenav accordion sb-sidenav-dark" id="sidenavAccordion">
                <div class="sb-sidenav-menu">
                    <jsp:include page="sidebar.jsp"/>
                </div>
            </nav>

            <div id="layoutSidenav_content">
                <main>
                    <div class="container-fluid px-4">
                        <h1 class="mt-4"><%= bundle.getString("title_manage_staff")%></h1>
                        <div class="row mb-3">
                            <div class="col">
                                <form action="staffs.jsp" method="get" style="width: 20%;">
                                    <select class="form-select" id="department" name="department" onchange="this.form.submit()">
                                        <option value="" disabled selected><%= bundle.getString("title_select_department")%></option>
                                        <option value="BOSS" <%= "BOSS".equals(request.getAttribute("department")) ? "selected" : ""%>>BOSS</option>
                                        <option value="BOIT" <%= "BOIT".equals(request.getAttribute("department")) ? "selected" : ""%>>BOIT</option>                             
                                        <option value="SMC" <%= "SMC".equals(request.getAttribute("department")) ? "selected" : ""%>>SMC</option>
                                        <option value="ASSET" <%= "ASSET".equals(request.getAttribute("department")) ? "selected" : ""%>>ASSET</option>
                                        <option value="BONS" <%= "BONS".equals(request.getAttribute("department")) ? "selected" : ""%>>BONS</option>
                                        <option value="SDD" <%= "SDD".equals(request.getAttribute("department")) ? "selected" : ""%>>SDD</option>
                                        <option value="OTHER" <%= "OTHER".equals(request.getAttribute("department")) ? "selected" : ""%>>OTHER</option>
                                        <option value="TOC" <%= "TOC".equals(request.getAttribute("department")) ? "selected" : ""%>>TOC</option>

                                    </select>
                                </form>
                            </div>
                        </div>
                        <div class="row mb-3">
                            <div class="col text-end">
                                <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#addStaffModal">
                                    <i class="fas fa-user-plus me-1"></i> <%= bundle.getString("add_staff")%>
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
                                    <table id="myTable" class="table table-bordered table-hover align-middle">
                                        <thead class="table-light">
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
                                                <th><%= bundle.getString("edit")%></th>
                                                <th><%= bundle.getString("delete")%></th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <%
                                                String userDepartment = (String) session.getAttribute("department");
                                                String selectedDepartment = request.getParameter("departments");
                                                try {
                                                    DbHappyBirthday dbHappyBirthday = new DbHappyBirthday();
                                                    List<GetListHappyBirthday> lstStaff;
                                                    List<StaffDepartment> lststaffDepartment = dbHappyBirthday.getStaffDepartment(userDepartment);

                                                    if (selectedDepartment == null || selectedDepartment.isEmpty() || "all".equals(selectedDepartment)) {
                                                        lststaffDepartment = dbHappyBirthday.getStaffDepartment("");
                                                        lstStaff = dbHappyBirthday.getListHBD(userDepartment);
                                                    } else {
                                                        lststaffDepartment = dbHappyBirthday.getStaffDepartment(selectedDepartment);
                                                        lstStaff = dbHappyBirthday.getListHBDByDepartment(selectedDepartment);
                                                    }

                                                    int rowCount = 1;
                                                    if (lststaffDepartment != null && !lststaffDepartment.isEmpty()) {
                                                        for (StaffDepartment staff : lststaffDepartment) {
                                            %>
                                            <tr>
                                                <td><%= rowCount++%></td>
                                                <td><%= staff.getStaff_code()%></td>
                                                <td><%= staff.getName()%></td>
                                                <td><%= staff.getGender()%></td>
                                                <td><%= staff.getBirthday()%></td>
                                                <td><%= staff.getPosition()%></td>
                                                <td><%= staff.getDepartment()%></td>
                                                <td><%= staff.getPhone_number()%></td>
                                                <td><%= staff.getEmail()%></td>
                                                <td>
                                                    <button type="button" class="btn btn-sm btn-primary d-flex align-items-center"
                                                            data-bs-toggle="modal" data-bs-target="#editModal"
                                                            data-staffCode="<%= staff.getStaff_code()%>"
                                                            data-name="<%= staff.getName()%>"
                                                            data-gender="<%= staff.getGender()%>"
                                                            data-birthday="<%= staff.getBirthday()%>"
                                                            data-position="<%= staff.getPosition()%>"
                                                            data-department="<%= staff.getDepartment()%>"
                                                            data-email="<%= staff.getEmail()%>"
                                                            data-phone="<%= staff.getPhone_number()%>">
                                                        <i class="fas fa-edit"></i>
                                                    </button>
                                                </td>
                                                <td>
                                                    <form action="${pageContext.request.contextPath}/admin/manageStaff" method="post" style="display: inline;" onsubmit="deleteConfirmation(event)">
                                                        <input type="hidden" name="action" value="delete">
                                                        <input type="hidden" name="staffCode" value="<%= staff.getStaff_code()%>">
                                                        <button type="submit" class="btn btn-sm btn-danger d-flex align-items-center">
                                                            <i class="fas fa-trash-alt"></i>
                                                        </button>
                                                    </form>
                                                </td>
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
                                            %>
                                            <tr>
                                                <td colspan="11" class="text-center text-danger">Error retrieving data.</td>
                                            </tr>
                                            <%
                                                    e.printStackTrace();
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
            <jsp:include page="formEdit.jsp"/>
            <jsp:include page="formAdd.jsp"/>
        </div>
        <script>
            $(document).ready(function () {

                $('[data-bs-toggle="modal"]').click(function () {

                    var staffCode = $(this).data('staffcode');
                    var name = $(this).data('name');
                    var gender = $(this).data('gender');
                    var birthday = $(this).data('birthday');
                    var position = $(this).data('position');
                    var department = $(this).data('department');
                    var email = $(this).data('email');
                    var phone = $(this).data('phone');


                    $('#editModal #staffCode').val(staffCode);
                    $('#editModal #name').val(name);
                    $('#editModal #gender').val(gender);
                    $('#editModal #birthday').val(birthday);
                    $('#editModal #position').val(position);
                    $('#editModal #department').val(department);
                    $('#editModal #email').val(email);
                    $('#editModal #phone').val(phone);
                });
            });

            document.addEventListener('DOMContentLoaded', function () {
                const editButtons = document.querySelectorAll('.edit-btn');

                editButtons.forEach(button => {
                    button.addEventListener('click', function () {

                        const staffCode = this.dataset.staffcode;
                        const name = this.dataset.name;
                        const gender = this.dataset.gender;
                        const position = this.dataset.position;
                        const department = this.dataset.department;
                        const email = this.dataset.email;
                        const phone = this.dataset.phone;


                        document.getElementById('editStaffCode').value = staffCode;
                        document.getElementById('editStaffName').value = name;
                        document.getElementById('editStaffEmail').value = email;
                        document.getElementById('editStaffPhone').value = phone;

                        const genderSelect = document.getElementById('editStaffGender');
                        for (const option of genderSelect.options) {
                            option.selected = option.value === gender;
                        }


                        const positionSelect = document.getElementById('editStaffPosition');
                        for (const option of positionSelect.options) {
                            option.selected = option.value === position;
                        }


                        const departmentSelect = document.getElementById('editStaffDepartment');
                        for (const option of departmentSelect.options) {
                            option.selected = option.value === department;
                        }
                    });
                });
            });
            document.addEventListener('DOMContentLoaded', function () {

                function showAlert(title, message, icon, buttonColor) {
                    Swal.fire({
                        title: title,
                        text: message,
                        icon: icon,
                        confirmButtonText: 'OK',
                        confirmButtonColor: buttonColor,
                        allowOutsideClick: false,
                        focusConfirm: true,
                    });
                }

                const successMessage = "<%= (successMessage != null) ? successMessage : ""%>";
                const errorMessage = "<%= (errorMessage != null) ? errorMessage : ""%>";

                if (successMessage) {
                    showAlert('Success!', successMessage, 'success', '#28a745');
                } else if (errorMessage) {
                    showAlert('Error!', errorMessage, 'error', '#dc3545');
                }

                const form = document.getElementById('addStaffForm');
                form.addEventListener('submit', function (event) {
                    if (!form.checkValidity()) {
                        event.preventDefault();
                        event.stopPropagation();
                    }
                    form.classList.add('was-validated');
                });
            });
            function deleteConfirmation(event) {
                event.preventDefault();
                Swal.fire({
                    icon: "warning",
                    title: "Are you sure?",
                    text: "This action will delete the staff permanently!",
                    showCancelButton: true,
                    confirmButtonText: "Yes, delete it!",
                    cancelButtonText: "Cancel"
                }).then(result => {
                    if (result.isConfirmed) {
                        event.target.submit();
                    }
                });
            }


        </script>

    </body>
</html>

