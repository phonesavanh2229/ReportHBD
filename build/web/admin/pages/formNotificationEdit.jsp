<%-- 
    Document   : formAddNotification
    Created on : Jul 8, 2025, 1:40:01 PM
    Author     : stl_sdd_phonesavanh
--%>
<%@page import="java.util.Locale"%>
<%@page import="java.util.ResourceBundle"%>
<%
    String language = request.getParameter("lang");
    language = (language != null) ? language : (String) session.getAttribute("lang");
    language = (language != null) ? language : "en";
    Locale locale = new Locale(language);
    ResourceBundle bundle = ResourceBundle.getBundle("messages", locale);

%>


<div class="modal fade" id="editModal" tabindex="-1" aria-labelledby="editModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-lg modal-dialog-centered">
        <div class="modal-content border-0 shadow-lg rounded-4">

            <!-- Modal Header -->
            <div class="modal-header bg-light rounded-top-4 border-bottom">
                <h5 class="modal-title fw-bold text-primary" id="editModalLabel">       <i class="fas fa-pen"></i> Edit Staff Details</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>

            <!-- Modal Body -->
            <div class="modal-body">
                <form id="addStaffForm" action="${pageContext.request.contextPath}/admin/remind" method="POST" class="needs-validation" novalidate>
                    <input type="hidden" name="action" value="edit" />
                    <input type="hidden" id="staffCode" name="staffCode" value="<%= request.getParameter("staffCode")%>">

                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label for="name" class="form-label fw-semibold"><%= bundle.getString("name")%></label>
                            <input type="text" class="form-control rounded-pill" id="name" name="name"
                                   value="<%= request.getParameter("name")%>" required>
                            <div class="invalid-feedback">Please enter the name.</div>
                        </div>

                        <div class="col-md-6 mb-3">
                            <label for="department" class="form-label fw-semibold"><%= bundle.getString("department")%></label>
                            <select class="form-select rounded-pill" id="department" name="department" required>
                                <option value="" disabled selected><%= bundle.getString("title_select_department")%></option>
                                <option value="SDD" <%= "SDD".equals(request.getAttribute("department")) ? "selected" : ""%>>SDD</option>
                                <!-- Add more departments -->
                            </select>
                            <div class="invalid-feedback">Please select a department.</div>
                        </div>
                    </div>

                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label for="phone" class="form-label fw-semibold"><%= bundle.getString("phone")%></label>
                            <input type="tel" class="form-control rounded-pill" id="phone" name="phone"
                                   pattern="^(856020[0-9]{8}|85620[0-9]{8}|856[0-9]{10}|020[0-9]{8}|[0-9]{10}|9[0-9]{7})$"
                                   value="<%= request.getParameter("phone")%>" inputmode="numeric"
                                   oninput="this.value = this.value.replace(/[^0-9]/g, '');" required>
                            <div class="invalid-feedback">Please enter a valid phone number.</div>
                        </div>
                    </div>

                    <!-- Modal Footer -->
                    <div class="text-center mt-4">
                        <button type="submit" class="btn btn-primary px-4 rounded-pill me-2 shadow-sm">
                            <i class="fas fa-save me-1"></i> Update
                        </button>
                        <button type="button" class="btn btn-outline-secondary px-4 rounded-pill shadow-sm" data-bs-dismiss="modal">
                            Cancel
                        </button>
                    </div>
                </form>
            </div>

        </div>
    </div>
</div>

