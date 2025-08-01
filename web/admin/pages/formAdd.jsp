<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page import="java.util.*" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%
    String successMessage = (String) request.getAttribute("message");
    String errorMessage = (String) request.getAttribute("error");
    String language = request.getParameter("lang");
    if (language != null) {
        session.setAttribute("lang", language);  // เก็บค่า lang ใน session
    } else {
        language = (String) session.getAttribute("lang");
        if (language == null) {
            language = "en";
        }
    }
    Locale locale = new Locale(language);
    ResourceBundle bundle = ResourceBundle.getBundle("messages", locale);
%>

<style>
    input.is-invalid, select.is-invalid {
        border-color: red;
    }
</style>

<!-- Modal for adding staff -->

<div class="modal fade mt-3" id="addStaffModal" tabindex="-1" aria-labelledby="addStaffModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-lg mt-5">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="addStaffModalLabel">Add Staff</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <!-- Form to submit staff details -->
                <form action="${pageContext.request.contextPath}/admin/manageStaff" method="POST" id="addStaffForm" novalidate autocomplete="off">
                    <input type="hidden" name="action" value="add">

                    <div class="row mb-3">
                        <div class="col-md-6">
                            <label for="staffCode" class="form-label"><%= bundle.getString("staff_code")%></label>
                            <input type="text" class="form-control" id="staffCode" name="staffCode" 
                                   autocomplete="off" pattern="\d*" title="Please enter numbers only" 
                                   oninput="this.value = this.value.replace(/[^0-9]/g, '');" 
                                   value="<%= request.getAttribute("staffCode") != null ? request.getAttribute("staffCode") : ""%>" required>
                            <div class="invalid-feedback"><%= bundle.getString("warning_staff_code")%></div>
                        </div>
                        <div class="col-md-6">
                            <label for="name" class="form-label"><%= bundle.getString("name")%></label>
                            <input type="text" class="form-control" id="name" name="name" 
                                   autocomplete="name" oninput="this.value = this.value.replace(/[^A-Za-z\s]/g, '');"
                                   value="<%= request.getAttribute("name") != null ? request.getAttribute("name") : ""%>" required>
                            <div class="invalid-feedback"><%= bundle.getString("warning_name")%></div>
                        </div>
                    </div>

                    <div class="row mb-3">
                        <div class="col-md-6">
                            <label for="gender" class="form-label"><%= bundle.getString("gender")%></label>
                            <select class="form-select" id="gender" name="gender" autocomplete="gender" required>
                                <option value="">Select Gender</option>
                                <option value="male" <%= "male".equals(request.getAttribute("gender")) ? "selected" : ""%>>Male</option>
                                <option value="female" <%= "female".equals(request.getAttribute("gender")) ? "selected" : ""%>>Female</option>
                                <option value="other" <%= "other".equals(request.getAttribute("gender")) ? "selected" : ""%>>Other</option>
                            </select>
                            <div class="invalid-feedback"><%= bundle.getString("warning_gender")%></div>
                        </div>
                        <div class="col-md-6">
                            <label for="birthday" class="form-label"><%= bundle.getString("birthday")%></label>
                            <input type="date" class="form-control" id="birthday" name="birthday" 
                                   value="<%= request.getAttribute("birthday") != null ? request.getAttribute("birthday") : ""%>" 
                                   autocomplete="bday" required>
                            <div class="invalid-feedback"><%= bundle.getString("warning_birthday")%></div>
                        </div>
                    </div>

                    <div class="row mb-3">
                        <div class="col-md-6">
                            <label for="position" class="form-label"><%= bundle.getString("position")%></label>
                            <select class="form-select" id="position" name="position" autocomplete="off" required>
                                <option value="" disabled selected><%= bundle.getString("select_position")%></option>
                                <option value="STAFF" <%= "STAFF".equals(request.getAttribute("position")) ? "selected" : ""%>>STAFF</option>
                                <option value="MARKETING" <%= "MARKETING".equals(request.getAttribute("department")) ? "selected" : ""%>>MARKETING</option>
                                <option value="PROGRAMMER" <%= "PROGRAMMER".equals(request.getAttribute("position")) ? "selected" : ""%>>PROGRAMMER</option>
                                <option value="SOFTWARE DEVELOPER" <%= "SOFTWARE DEVELOPER".equals(request.getAttribute("position")) ? "selected" : ""%>>SOFTWARE DEVELOPER</option>
                                <option value="IT SUPPORT" <%= "IT SUPPORT".equals(request.getAttribute("position")) ? "selected" : ""%>>IT SUPPORT</option>
                                <option value="HR" <%= "HR".equals(request.getAttribute("position")) ? "selected" : ""%>>HR</option>
                                <option value="CEO" <%= "CEO".equals(request.getAttribute("position")) ? "selected" : ""%>>CEO</option>
                            </select>
                            <div class="invalid-feedback"><%= bundle.getString("warning_position")%></div>
                        </div>
                        <div class="col-md-6">
                            <label for="department" class="form-label"><%= bundle.getString("department")%></label>
                            <select class="form-select" id="department" name="department" autocomplete="off" required>
                                <option value="" disabled selected><%= bundle.getString("title_select_department")%></option>
                                <option value="BOSS" <%= "BOSS".equals(request.getAttribute("department")) ? "selected" : ""%>>BOSS</option>
                                <option value="BOIT" <%= "BOIT".equals(request.getAttribute("department")) ? "selected" : ""%>>BOIT</option>
                                <option value="STL_TOC_SS" <%= "STL_TOC_SS".equals(request.getAttribute("department")) ? "selected" : ""%>>STL_TOC_SS</option>
                                <option value="SMC" <%= "SMC".equals(request.getAttribute("department")) ? "selected" : ""%>>SMC</option>
                                <option value="ASSET" <%= "ASSET".equals(request.getAttribute("department")) ? "selected" : ""%>>ASSET</option>
                                <option value="BONS" <%= "BONS".equals(request.getAttribute("department")) ? "selected" : ""%>>BONS</option>
                                <option value="SDD" <%= "SDD".equals(request.getAttribute("department")) ? "selected" : ""%>>SDD</option>
                                <option value="OTHER" <%= "OTHER".equals(request.getAttribute("department")) ? "selected" : ""%>>OTHER</option>
                                <option value="TOC" <%= "TOC".equals(request.getAttribute("department")) ? "selected" : ""%>>TOC</option>
                                <option value="BOM" <%= "BOM".equals(request.getAttribute("department")) ? "selected" : ""%>>BOM</option>
                                <option value="CSC" <%= "CSC".equals(request.getAttribute("department")) ? "selected" : ""%>>CSC</option>
                                <option value="BOM_OFFICE" <%= "BOM_OFFICE".equals(request.getAttribute("department")) ? "selected" : ""%>>BOM_OFFICE</option>
                                <option value="PR" <%= "PR".equals(request.getAttribute("department")) ? "selected" : ""%>>PR</option>
                                <option value="SCD" <%= "SCD".equals(request.getAttribute("department")) ? "selected" : ""%>>SCD</option>
                                <option value="HR" <%= "HR".equals(request.getAttribute("department")) ? "selected" : ""%>>HR</option>
                                <option value="SFT" <%= "SFT".equals(request.getAttribute("department")) ? "selected" : ""%>>SFT</option>
                                <option value="BOM_TECHNICAL" <%= "BOM_TECHNICAL".equals(request.getAttribute("department")) ? "selected" : ""%>>BOM_TECHNICAL</option>
                                <option value="IVM" <%= "IVM".equals(request.getAttribute("department")) ? "selected" : ""%>>IVM</option>
                                <option value="AMD" <%= "AMD".equals(request.getAttribute("department")) ? "selected" : ""%>>AMD</option>
                                <option value="FNC" <%= "FNC".equals(request.getAttribute("department")) ? "selected" : ""%>>FNC</option>
                                <option value="BOM_BUSINESS" <%= "BOM_BUSINESS".equals(request.getAttribute("department")) ? "selected" : ""%>>BOM_BUSINESS</option>
                                <option value="TSC" <%= "TSC".equals(request.getAttribute("department")) ? "selected" : ""%>>TSC</option>
                                <option value="ILD" <%= "ILD".equals(request.getAttribute("department")) ? "selected" : ""%>>ILD</option>
                                <option value="ADM" <%= "ADM".equals(request.getAttribute("department")) ? "selected" : ""%>>ADM</option>
                                <option value="VIP" <%= "VIP".equals(request.getAttribute("department")) ? "selected" : ""%>>VIP</option>
                                <option value="SEK" <%= "SEK".equals(request.getAttribute("department")) ? "selected" : ""%>>SEK</option>
                                <option value="XAY" <%= "XAY".equals(request.getAttribute("department")) ? "selected" : ""%>>XAY</option>
                                <option value="HUA" <%= "HUA".equals(request.getAttribute("department")) ? "selected" : ""%>>HUA</option>
                                <option value="KHA" <%= "KHA".equals(request.getAttribute("department")) ? "selected" : ""%>>KHA</option>
                                <option value="LUP" <%= "LUP".equals(request.getAttribute("department")) ? "selected" : ""%>>LUP</option>
                                <option value="XIE" <%= "XIE".equals(request.getAttribute("department")) ? "selected" : ""%>>XIE</option>
                                <option value="OUD" <%= "OUD".equals(request.getAttribute("department")) ? "selected" : ""%>>OUD</option>
                                <option value="PHO" <%= "PHO".equals(request.getAttribute("department")) ? "selected" : ""%>>PHO</option>
                                <option value="SAB" <%= "SAB".equals(request.getAttribute("department")) ? "selected" : ""%>>SAB</option>
                                <option value="LUN" <%= "LUN".equals(request.getAttribute("department")) ? "selected" : ""%>>LUN</option>
                                <option value="BOK" <%= "BOK".equals(request.getAttribute("department")) ? "selected" : ""%>>BOK</option>
                                <option value="VIC" <%= "VIC".equals(request.getAttribute("department")) ? "selected" : ""%>>VIC</option>
                                <option value="TEST" <%= "TEST".equals(request.getAttribute("department")) ? "selected" : ""%>>TEST</option>
                                <option value="BSD" <%= "BSD".equals(request.getAttribute("department")) ? "selected" : ""%>>BSD</option>
                                <option value="BOM_FINANCE" <%= "BOM_FINANCE".equals(request.getAttribute("department")) ? "selected" : ""%>>BOM_FINANCE</option>
                                <option value="BOM_SOLUTION" <%= "BOM_SOLUTION".equals(request.getAttribute("department")) ? "selected" : ""%>>BOM_SOLUTION</option>
                                <option value="SAL" <%= "SAL".equals(request.getAttribute("department")) ? "selected" : ""%>>SAL</option>
                                <option value="CHA" <%= "CHA".equals(request.getAttribute("department")) ? "selected" : ""%>>CHA</option>
                                <option value="ATA" <%= "ATA".equals(request.getAttribute("department")) ? "selected" : ""%>>ATA</option>
                                <option value="BOL" <%= "BOL".equals(request.getAttribute("department")) ? "selected" : ""%>>BOL</option>
                                <option value="SAV" <%= "SAV".equals(request.getAttribute("department")) ? "selected" : ""%>>SAV</option>
                            </select>

                            <div class="invalid-feedback"><%= bundle.getString("warning_department")%></div>
                        </div>
                    </div>

                    <div class="row mb-3">
                        <div class="col-md-6">
                            <label for="email" class="form-label"><%= bundle.getString("email")%></label>
                            <input type="email" class="form-control" id="email" name="email" autocomplete="email" 
                                   value="<%= request.getAttribute("email") != null ? request.getAttribute("email") : ""%>" 
                                   oninput="this.value = this.value.replace(/[^a-zA-Z0-9@._-]/g, '');" 
                                   required>

                            <div class="invalid-feedback"><%= bundle.getString("warning_mail")%></div>
                        </div>
                        <div class="col-md-6">
                            <label for="phone" class="form-label"><%= bundle.getString("phone")%></label>
                            <input type="tel" class="form-control" id="phone" name="phone" autocomplete="tel"
                                   pattern="^(856020[0-9]{8}|85620[0-9]{8}|856[0-9]{10}|020[0-9]{8}|[0-9]{10}|9[0-9]{7})$"
                                   value="<%= request.getAttribute("phone") != null ? request.getAttribute("phone") : ""%>" 
                                   inputmode="numeric" 
                                   oninput="this.value = this.value.replace(/[^0-9]/g, '');" 
                                   required>


                            <div class="invalid-feedback"><%= bundle.getString("warning_phone")%></div>
                        </div>
                    </div>

                    <div class="d-flex justify-content-between">
                        <button type="submit" class="btn btn-primary"><%= bundle.getString("submit")%></button>
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal"><%= bundle.getString("cancel")%></button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>
<script>
    document.addEventListener('DOMContentLoaded', function () {
        function showAlert(title, message, icon, buttonColor) {
            Swal.fire({
                title: title,
                text: message,
                icon: icon,
                confirmButtonText: 'OK',
                confirmButtonColor: buttonColor,
                allowOutsideClick: false,
                focusConfirm: true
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
                form.classList.add('was-validated');
                showAlert('Error!', 'Please fill in all required fields correctly.', 'error', '#dc3545');
            }
        });
    });
</script>
