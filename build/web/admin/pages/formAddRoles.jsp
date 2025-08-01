<%@page import="java.util.ResourceBundle"%>
<%@page import="java.util.Locale"%>
<%
    String successMessage = (String) request.getAttribute("message");
    String errorMessage = (String) request.getAttribute("error");
    String language = request.getParameter("lang");
    if (language != null) {
        session.setAttribute("lang", language);  // ??????? lang ?? session
    } else {
        language = (String) session.getAttribute("lang");
        if (language == null) {
            language = "en";
        }
    }
    Locale locale = new Locale(language);
    ResourceBundle bundle = ResourceBundle.getBundle("messages", locale);
%>

<div class="modal fade" id="addModal" tabindex="-1" aria-labelledby="addModalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="addModalLabel"><%=bundle.getString("title_add_role")%></h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <form action="${pageContext.request.contextPath}/admin/manageUserRole" method="post">
                    <input type="hidden" name="action" value="add"/>
                    <div class="mb-3">
                        <label for="staffCode" class="form-label"><%=bundle.getString("staff_code")%></label>
                        <input type="text" class="form-control" id="staffCode" name="staffCode" placeholder="<%=bundle.getString("pleacholder_staffCode")%>" required 
                               oninput="this.value = this.value.replace(/[^0-9]/g, '')">
                    </div>

                    <div class="mb-3">
                        <label for="addUsername" class="form-label"><%=bundle.getString("username")%></label>
                        <input type="text" class="form-control" id="addUsername" name="username" placeholder="<%=bundle.getString("pleacholder_username")%>" required>
                    </div>
                    <div class="mb-3">
                        <label for="addPassword" class="form-label"><%=bundle.getString("password")%></label>
                        <input type="password" class="form-control" id="addPassword" name="password" placeholder="<%=bundle.getString("pleacholder_password")%>" required>
                    </div>
                    <div class="col-md-6">
                        <label for="department" class="form-label"><%= bundle.getString("department")%></label>
                        <select class="form-select" id="department" name="department" autocomplete="off" required>
                            <option value="" disabled selected><%= bundle.getString("title_select_department")%></option>
                            <option value="it" <%= "it".equals(request.getAttribute("department")) ? "selected" : ""%>>Information Technology</option>
                            <option value="marketing" <%= "marketing".equals(request.getAttribute("department")) ? "selected" : ""%>>Marketing</option>
                            <option value="SDD" <%= "sdd".equals(request.getAttribute("department")) ? "selected" : ""%>>SDD</option>
                            <option value="CEO" <%= "CEO".equals(request.getAttribute("department")) ? "selected" : ""%>>CEO</option>
                        </select>
                        <div class="invalid-feedback"><%= bundle.getString("warning_department")%></div>
                    </div>
                    <div class="mb-3">
                        <label for="addRole" class="form-label"><%=bundle.getString("role")%></label>
                        <select class="form-select" id="addRole" name="role" required>
                            <option value="" disabled selected><%=bundle.getString("select_role")%></option>
                            <option value="Admin">Admin</option>
                            <option value="Member">Member</option>
                        </select>
                    </div>

                    <div class="row mb-3">
                        <div class="col-md-6">
                            <label for="addRole" class="form-label">Created Date</label>
                            <input type="date"/>
                        </div>
                        <div class="col-md-6">
                            <label for="addRole" class="form-label">End Date</label>
                            <input type="date"/>
                        </div>
                    </div>
                    <button type="submit" class="btn btn-primary"><%=bundle.getString("save")%></button>
                    <button type="button" class="btn btn-danger" data-bs-dismiss="modal"><%=bundle.getString("cancel")%></button>
                </form>
            </div>
        </div>
    </div>
</div>