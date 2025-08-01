
<%@page import="java.util.ResourceBundle"%>
<%@page import="java.util.Locale"%>
<%
    String departmentValue = request.getParameter("department");
    if (session == null || session.getAttribute("user") == null) {
        response.sendRedirect("/login.jsp");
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

<div class="modal fade" id="editModal" tabindex="-1" aria-labelledby="editModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered modal-lg">
        <div class="modal-content border-0 shadow-lg rounded-4">
            <div class="modal-header bg-light rounded-top-4">
                <h5 class="modal-title fw-bold text-primary" id="editModalLabel">
                    <i class="fas fa-user-edit me-1"></i> <%= bundle.getString("edit_user_role")%>
                </h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>

            <!-- Modal Body -->
            <div class="modal-body px-4">
                <form action="${pageContext.request.contextPath}/admin/manageUserRole" method="post" class="needs-validation" novalidate>
                    <input type="hidden" name="action" value="edit" />
                    <input type="hidden" id="editStaffCode" name="staffCode" />

                    <!-- Username & Department -->
                    <div class="row mb-3">
                        <div class="col-md-6">
                            <label for="editUsername" class="form-label fw-semibold">
                                <%= bundle.getString("username")%>
                            </label>
                            <input type="text" class="form-control rounded-pill" id="editUsername" name="username" required />
                        </div>

                        <div class="col-md-6">
                            <label for="department" class="form-label fw-semibold">
                                <%= bundle.getString("department")%>
                            </label>
                            <select class="form-select rounded-pill" id="editDepartment" name="department" required>
                                <option disabled selected value="">select a department</option>
                                <option value="SDD">SDD</option>
                                <option value="Information Technology">Information Technology</option>
                                <option value="Marketing">Marketing</option>
                                <option value="CEO">CEO</option>
                            </select>
                            <div class="invalid-feedback">Please select a department.</div>
                        </div>
                    </div>

                    <!-- Role & Phone -->
                    <div class="row mb-3">
                        <div class="col-md-6">
                            <label for="editRole" class="form-label fw-semibold">
                                <%= bundle.getString("role")%>
                            </label>
                            <select class="form-select rounded-pill" id="editRole" name="role" required>
                                <option disabled selected value="">select a role</option>
                                <option value="Admin">Admin</option>
                                <option value="Member">Member</option>
                            </select>
                        </div>
                        <div class="col-md-6">
                            <label for="editPhone" class="form-label fw-semibold">
                                <%= bundle.getString("phone")%>
                            </label>
                            <input type="tel" class="form-control rounded-pill" id="editPhone" name="phone"
                                   pattern="^(856020[0-9]{8}|85620[0-9]{8}|856[0-9]{10}|020[0-9]{8}|[0-9]{10}|9[0-9]{7})$"
                                   inputmode="numeric"
                                   oninput="this.value = this.value.replace(/[^0-9]/g, '');"
                                   required />
                            <div class="invalid-feedback">Please enter a valid phone number.</div>
                        </div>
                    </div>

                    <!-- Buttons -->
                    <div class="text-center mt-4">
                        <button type="submit" class="btn btn-success px-4 rounded-pill me-2 shadow-sm">
                            <i class="fas fa-save me-1"></i> <%= bundle.getString("save")%>
                        </button>
                        <button type="button" class="btn btn-outline-secondary px-4 rounded-pill shadow-sm" data-bs-dismiss="modal">
                            <%= bundle.getString("cancel")%>
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

