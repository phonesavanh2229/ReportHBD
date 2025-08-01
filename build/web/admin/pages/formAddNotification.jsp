<%-- 
    Document   : formAddNotification
    Created on : Jul 8, 2025, 1:40:01 PM
    Author     : stl_sdd_phonesavanh
--%>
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
<div class="modal fade" id="addStaffModal" tabindex="-1" aria-labelledby="addStaffModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-lg modal-dialog-centered">
        <div class="modal-content border-0 shadow-lg rounded-4">

            <!-- Modal Header -->
            <div class="modal-header bg-light rounded-top-4 border-bottom">
                <h5 class="modal-title fw-bold text-primary" id="addStaffModalLabel">➕ <%= bundle.getString("add_staff") %></h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>

            <!-- Modal Body -->
            <div class="modal-body">
                <form action="${pageContext.request.contextPath}/admin/remind" method="POST" id="addStaffForm" novalidate autocomplete="off" class="needs-validation">
                    <input type="hidden" name="action" value="add">

                    <!-- Staff Code & Name -->
                    <div class="row mb-3">
                        <div class="col-md-6">
                            <label for="staffCode" class="form-label fw-semibold"><%= bundle.getString("staff_code") %></label>
                            <input type="text" class="form-control rounded-pill" id="staffCode" name="staffCode"
                                   pattern="\d*" title="Please enter numbers only"
                                   oninput="this.value = this.value.replace(/[^0-9]/g, '');" required>
                            <div class="invalid-feedback"><%= bundle.getString("warning_staff_code") %></div>
                        </div>

                        <div class="col-md-6">
                            <label for="name" class="form-label fw-semibold"><%= bundle.getString("name") %></label>
                            <input type="text" class="form-control rounded-pill" id="name" name="name"
                                   value="<%= request.getAttribute("name") != null ? request.getAttribute("name") : "" %>"
                                   oninput="this.value = this.value.replace(/[^A-Za-z\s]/g, '');" required>
                            <div class="invalid-feedback"><%= bundle.getString("warning_name") %></div>
                        </div>
                    </div>

                    <!-- Department & Phone -->
                    <div class="row mb-3">
                        <div class="col-md-6">
                            <label for="department" class="form-label fw-semibold"><%= bundle.getString("department") %></label>
                            <select class="form-select rounded-pill" id="department" name="department" required>
                                <option value="" disabled selected><%= bundle.getString("title_select_department") %></option>
                                <%
                                    String[] departments = {"BOSS", "BOIT", "STL_TOC_SS", "SMC", "ASSET", "BONS", "SDD", "OTHER", "TOC", "BOM",
                                        "CSC", "BOM_OFFICE", "PR", "SCD", "HR", "SFT", "BOM_TECHNICAL", "IVM", "AMD", "FNC", "BOM_BUSINESS",
                                        "TSC", "ILD", "ADM", "VIP", "SEK", "XAY", "HUA", "KHA", "LUP", "XIE", "OUD", "PHO", "SAB", "LUN",
                                        "BOK", "VIC", "TEST", "BSD", "BOM_FINANCE", "BOM_SOLUTION", "SAL", "CHA", "ATA", "BOL", "SAV"
                                    };
                                    String currentDept = (String) request.getAttribute("department");
                                    for (String dept : departments) {
                                %>
                                <option value="<%= dept %>" <%= dept.equals(currentDept) ? "selected" : "" %>><%= dept %></option>
                                <% } %>
                            </select>
                            <div class="invalid-feedback"><%= bundle.getString("warning_department") %></div>
                        </div>

                        <div class="col-md-6">
                            <label for="phone" class="form-label fw-semibold"><%= bundle.getString("phone") %></label>
                            <input type="tel" class="form-control rounded-pill" id="phone" name="phone"
                                   pattern="^(856020[0-9]{8}|85620[0-9]{8}|856[0-9]{10}|020[0-9]{8}|[0-9]{10}|9[0-9]{7})$"
                                   inputmode="numeric"
                                   value="<%= request.getAttribute("phone") != null ? request.getAttribute("phone") : "" %>"
                                   oninput="this.value = this.value.replace(/[^0-9]/g, '');" required>
                            <div class="invalid-feedback"><%= bundle.getString("warning_phone") %></div>
                        </div>
                    </div>

                    <!-- Modal Footer -->
                    <div class="text-center mt-4">
                        <button type="submit" class="btn btn-success px-4 rounded-pill me-2 shadow-sm">
                            <i class="fas fa-plus me-1"></i> <%= bundle.getString("submit") %>
                        </button>
                        <button type="button" class="btn btn-outline-secondary px-4 rounded-pill shadow-sm" data-bs-dismiss="modal">
                            <%= bundle.getString("cancel") %>
                        </button>
                    </div>
                </form>
            </div>

        </div>
    </div>
</div>
