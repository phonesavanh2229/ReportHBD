<%@page import="database.dao.ReminderSmsDAO"%>
<%@page import="database.obj.ReminderSms"%>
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
    language = (language != null) ? language : (String) session.getAttribute("lang");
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
                <main class="bg-light py-4">
                    <div class="container-fluid px-4">
                        <h1 class="mb-4 text-primary fw-bold">
                            <i class="fas fa-sms me-2"></i><%= bundle.getString("sent_sms")%>
                        </h1>

                        <div class="card shadow rounded-4 border-0">
                            <div class="card-header bg-white d-flex justify-content-between align-items-center rounded-top-4 border-bottom">
                                <div class="fw-semibold text-dark">
                                    <i class="fas fa-table me-2"></i><%= bundle.getString("sent_sms")%>
                                </div>
                                <div class="d-flex gap-2">
                                    <!-- ✅ Export Button -->
                                    <button onclick="exportTableToExcel('myTable', 'UserData')" class="btn btn-light border d-flex align-items-center gap-2 px-4 py-2 shadow-sm rounded-pill export-btn">
                                        <i class="fas fa-file-excel text-success fa-lg"></i>
                                        <span class="fw-semibold text-dark">Export to Excel</span>
                                    </button>



                                    <!-- Add Phone Number Button -->
                                    <button class="btn btn-light border d-flex align-items-center gap-2 shadow-sm px-3 py-2 rounded-pill fw-semibold" data-bs-toggle="modal" data-bs-target="#addStaffModal">
                                        <i class="fas fa-phone-alt text-success fa-sm"></i>
                                        <span class="text-dark">Add Phone Number</span>
                                    </button>
                                </div>
                            </div>

                            <div class="card-body">
                                <div class="table-responsive">
                                    <table class="table table-striped table-hover align-middle table-sm mb-0" id="myTable">
                                        <thead class="table-light text-dark">
                                            <tr>
                                                <th scope="col"><%= bundle.getString("no")%></th>
                                                <th scope="col"><%= bundle.getString("name")%></th>
                                                <th scope="col"><%= bundle.getString("department")%></th>
                                                <th scope="col"><%= bundle.getString("phone")%></th>
                                                <th scope="col"><%= bundle.getString("action")%></th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <%
                                                int rowCount = 1;
                                                List<ReminderSms> lst = ReminderSmsDAO.getReminder();
                                                if (lst != null && !lst.isEmpty()) {
                                                    for (ReminderSms reminderLst : lst) {
                                            %>
                                            <tr>
                                                <td><%= rowCount++%></td>
                                                <td><%= reminderLst.getName()%></td>
                                                <td><%= reminderLst.getDepartment()%></td>
                                                <td><%= reminderLst.getPhone_number()%></td>
                                                <td>
                                                    <div class="d-flex flex-wrap align-items-center gap-2">
                                                        <button type="button" class="btn btn-sm btn-outline-primary edit-btn px-3"
                                                                data-bs-toggle="modal" data-bs-target="#editModal"
                                                                data-staffcode="<%= reminderLst.getStaff_code()%>"
                                                                data-name="<%= reminderLst.getName()%>"
                                                                data-department="<%= reminderLst.getDepartment()%>"
                                                                data-phone="<%= reminderLst.getPhone_number()%>"
                                                                title="Edit Staff">
                                                            <i class="fas fa-pen"></i>
                                                            <span class="d-none d-md-inline ms-1">Edit</span>
                                                        </button>

                                                        <form action="<%= request.getContextPath()%>/admin/remind" method="post"
                                                              onsubmit="return deleteConfirmation(event);" class="m-0">
                                                            <input type="hidden" name="action" value="delete">
                                                            <input type="hidden" name="staffCode" value="<%= reminderLst.getStaff_code()%>">
                                                            <button type="submit" class="btn btn-sm btn-outline-danger px-3" title="Delete Staff">
                                                                <i class="fas fa-trash-alt"></i>
                                                                <span class="d-none d-md-inline ms-1">Delete</span>
                                                            </button>
                                                        </form>
                                                    </div>
                                                </td>
                                            </tr>
                                            <%
                                                }
                                            } else {
                                            %>
                                            <tr>
                                                <td colspan="5" class="text-center text-muted py-5">
                                                    <i class="fas fa-info-circle fa-2x mb-2 d-block"></i>
                                                    <div>No data found.</div>
                                                </td>
                                            </tr>
                                            <%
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
            <jsp:include page="formAddNotification.jsp"/>
            <jsp:include page="formNotificationEdit.jsp"/>
        </div>
        <script>
            function exportTableToExcel(tableID, filename = '') {
                const table = document.getElementById(tableID);
                const rows = table.querySelectorAll("tr");
                let csvContent = '';

                rows.forEach(row => {
                    const cols = row.querySelectorAll("th, td");
                    let rowData = [];
                    cols.forEach((cell, index) => {
                        // Export only column indexes 0,1,2,3 (No, Name, Department, Phone)
                        if (index <= 3) {
                            rowData.push('"' + cell.innerText.replace(/"/g, '""') + '"');
                        }
                    });
                    csvContent += rowData.join(",") + "\n";
                });

                // Download as CSV
                const blob = new Blob([csvContent], {type: "text/csv;charset=utf-8;"});
                const link = document.createElement("a");
                link.setAttribute("href", URL.createObjectURL(blob));
                link.setAttribute("download", filename + ".csv");
                document.body.appendChild(link);
                link.click();
                document.body.removeChild(link);
            }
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
                    $('#editModal #department').val(department);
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
                        document.getElementById('editStaffPhone').value = phone;


                        const genderSelect = document.getElementById('editStaffGender');
                        for (const option of genderSelect.options) {
                            option.selected = option.value === gender;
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

</html>

