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
            language = "en"; // Default to English if no language is set
        }
    }
    Locale locale = new Locale(language);
    ResourceBundle bundle = ResourceBundle.getBundle("messages", locale);
%>
<div class="modal fade mt-3" id="editModal" tabindex="-1" role="dialog" aria-labelledby="editModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-lg" role="document">
        <div class="modal-content mt-5">
            <div class="modal-header">
                <h5 class="modal-title" id="editModalLabel">Edit Staff Details</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>

            </div>
            <div class="modal-body">

                <form id="addStaffForm" action="${pageContext.request.contextPath}/admin/manageStaff" method="POST" class="needs-validation" novalidate>
                    <input type="hidden" name="action" value="edit" />
                    <input type="hidden" name="staffCode" value="<%= request.getParameter("staffCode")%>">

                    <div class="row">
                        <input type="hidden" id="staffCode" name="oldStaffCode" value="<%= request.getParameter("staffCode")%>">
                        <div class="col-md-6 mb-3">
                            <label for="name" class="form-label"><%= bundle.getString("name")%></label>
                            <input type="text" class="form-control" id="name" name="name" value="<%= request.getParameter("name")%>" required>
                            <div class="invalid-feedback">Please enter the name.</div>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label for="gender" class="form-label"><%= bundle.getString("gender")%></label>
                            <select class="form-control" id="gender" name="gender" required>
                                <option value="Male" <%= "Male".equals(request.getParameter("gender")) ? "selected" : ""%>>Male</option>
                                <option value="Female" <%= "Female".equals(request.getParameter("gender")) ? "selected" : ""%>>Female</option>
                                <option value="Other" <%= "Other".equals(request.getParameter("gender")) ? "selected" : ""%>>Other</option>
                            </select>
                            <div class="invalid-feedback">Please select a gender.</div>
                        </div>
                    </div>


                    <!-- Row 2: Gender & Birthday -->
                    <div class="row">

                        <div class="col-md-6 mb-3">
                            <label for="birthday" class="form-label"><%= bundle.getString("birthday")%></label>
                            <input type="date" class="form-control" id="birthday" name="birthday" value="<%= request.getParameter("birthday")%>" required>
                            <div class="invalid-feedback">Please enter the birthday.</div>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label for="position" class="form-label"><%= bundle.getString("position")%></label>
                            <select class="form-select" id="position" name="position" required>
                                <option value="programmer" <%= "programmer".equals(request.getParameter("position")) ? "selected" : ""%>>Programmer</option>
                                <option value="Software Developer" <%= "Software Developer".equals(request.getParameter("position")) ? "selected" : ""%>>Software Developer</option>
                                <option value="Information Technology" <%= "Information Technology".equals(request.getParameter("position")) ? "selected" : ""%>>Information Technology</option>
                                <option value="Marketing" <%= "Marketing".equals(request.getParameter("position")) ? "selected" : ""%>>Marketing</option>
                                <option value="Staff" <%= "Staff".equals(request.getParameter("position")) ? "selected" : ""%>>Staff</option>
                                <option value="CEO" <%= "CEO".equals(request.getParameter("position")) ? "selected" : ""%>>CEO</option>
                            </select>

                            <div class="invalid-feedback">Please select a position.</div>
                        </div>

                    </div>

                    <!-- Row 3: Position & Department -->
                    <div class="row">
                        <div class="col-md-6 mb-3">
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

                            <div class="invalid-feedback">Please select a department.</div>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label for="phone" class="form-label"><%= bundle.getString("phone")%></label>
                            <!--<input type="tel" class="form-control" id="phone" name="phone" value="<%= request.getParameter("phone")%>" required>-->
                            <input type="tel" class="form-control" id="phone" name="phone" autocomplete="tel"
                                   pattern="^(856020[0-9]{8}|85620[0-9]{8}|856[0-9]{10}|020[0-9]{8}|[0-9]{10}|9[0-9]{7})$"
                                   value="<%= request.getParameter("phone")%>" 
                                   inputmode="numeric" 
                                   oninput="this.value = this.value.replace(/[^0-9]/g, '');" 
                                   required>
                            <div class="invalid-feedback">Please enter a valid phone number.</div>
                        </div>
                    </div>

                    <!-- Row 4: Email & Phone -->
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label for="email" class="form-label"><%= bundle.getString("email")%></label>
                            <input type="email" class="form-control" id="email" name="email" value="<%= request.getParameter("email")%>" required>
                            <div class="invalid-feedback">Please enter a valid email address.</div>
                        </div>
                    </div>

                    <div class="d-flex justify-content-center mt-4">
                        <button type="submit" class="btn btn-primary me-2">Update</button>
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>
