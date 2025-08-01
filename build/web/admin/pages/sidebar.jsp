<%@page import="java.util.ResourceBundle"%>
<%@page import="java.util.Locale"%>
<%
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

<style>
    /* Sidebar Background Gradient */
    #layoutSidenav_nav nav.sb-sidenav {
        /*background-color:  Modern Blush;*/
        color: #f0f0f0;
        box-shadow: 3px 0 8px rgba(0,0,0,0.2);
        min-height: 100vh;
    }

    /* Menu container padding */
    .sb-sidenav-menu {
        padding-top: 2rem;
    }

    /* Nav links style */
    .sb-sidenav-menu .nav-link {
        color: #f0f0f0;
        font-weight: 500;
        border-radius: 8px;
        margin: 6px 12px;
        transition: background-color 0.3s ease, color 0.3s ease;
        box-shadow: inset 0 0 0 0 transparent;
    }

    /* Icon style */
    .sb-sidenav-menu .nav-link i {
        font-size: 1.2rem;
        transition: color 0.3s ease;
    }

    /* Hover effect */
    .sb-sidenav-menu .nav-link:hover {
        background-color: rgba(255, 255, 255, 0.15);
        color: #ffffff;
        box-shadow: inset 5px 0 0 0 #ffd700; 
    }
    .sb-sidenav-menu .nav-link:hover i {
        color: #ffd700;
    }

    /* Active link style */
    .sb-sidenav-menu .nav-link.active {
        background-color: #ffd700;
        color: #3b3b3b;
        font-weight: 700;
        box-shadow: none;
    }
    .sb-sidenav-menu .nav-link.active i {
        color: #3b3b3b;
    }
</style>

<div id="layoutSidenav_nav">
    <nav class="sb-sidenav accordion  bg-dark" id="sidenavAccordion">
        <div class="sb-sidenav-menu">
            <div class="nav flex-column">

                <a class="nav-link d-flex align-items-center px-3 py-2 <%= "dashboard".equals(request.getServletPath().replace("/", "").replace(".jsp", "")) ? "active" : ""%>" href="dashboard.jsp?lang=<%= language%>">
                    <i class="fas fa-tachometer-alt me-3"></i>
                    <span><%= bundle.getString("dashboard")%></span>
                </a>

                <a class="nav-link d-flex align-items-center px-3 py-2 <%= "calendar".equals(request.getServletPath().replace("/", "").replace(".jsp", "")) ? "active" : ""%>" href="calendar.jsp?lang=<%= language%>">
                    <i class="fas fa-calendar-alt me-3"></i>
                    <span><%= bundle.getString("calendar_birthday")%></span>
                </a>

                <a class="nav-link d-flex align-items-center px-3 py-2 <%= "ceobirthday".equals(request.getServletPath().replace("/", "").replace(".jsp", "")) ? "active" : ""%>" href="ceobirthday.jsp?lang=<%= language%>">
                    <i class="fas fa-user-tie me-3"></i>
                    <span><%= bundle.getString("ceo_birthday")%></span>
                </a>

                <a class="nav-link d-flex align-items-center px-3 py-2 <%= "staffBirthday".equals(request.getServletPath().replace("/", "").replace(".jsp", "")) ? "active" : ""%>" href="staffBirthday.jsp?lang=<%= language%>">
                    <i class="fas fa-users me-3"></i>
                    <span><%= bundle.getString("all_birthday")%></span>
                </a>

                <a class="nav-link d-flex align-items-center px-3 py-2 <%= "comingBirthdayMonth".equals(request.getServletPath().replace("/", "").replace(".jsp", "")) ? "active" : ""%>" href="comingBirthdayMonth.jsp?lang=<%= language%>">
                    <i class="fas fa-calendar-alt me-3"></i>
                    <span><%= bundle.getString("upcoming_birthday")%></span>
                </a>

                <a class="nav-link d-flex align-items-center px-3 py-2 <%= "staffs".equals(request.getServletPath().replace("/", "").replace(".jsp", "")) ? "active" : ""%>" href="staffs.jsp?lang=<%= language%>">
                    <i class="fas fa-users me-3"></i>
                    <span><%= bundle.getString("staff")%></span>
                </a>

                <a class="nav-link d-flex align-items-center px-3 py-2" href="#" data-bs-toggle="modal" data-bs-target="#addStaffModal">
                    <i class="fas fa-user-plus me-3"></i>
                    <span><%= bundle.getString("add_staff")%></span>
                </a>

                <a class="nav-link d-flex align-items-center px-3 py-2 <%= "roles".equals(request.getServletPath().replace("/", "").replace(".jsp", "")) ? "active" : ""%>" href="roles.jsp?lang=<%= language%>">
                    <i class="fas fa-user-shield me-3"></i>
                    <span><%= bundle.getString("manage_roles")%></span>
                </a>

                <a class="nav-link d-flex align-items-center px-3 py-2 <%= "reminderSms".equals(request.getServletPath().replace("/", "").replace(".jsp", "")) ? "active" : ""%>" href="reminderSms.jsp?lang=<%= language%>">
                    <i class="fas fa-bell me-3"></i>
                    <span><%= bundle.getString("remind")%></span>
                </a>

                <a class="nav-link d-flex align-items-center px-3 py-2 <%= "export".equals(request.getServletPath().replace("/", "").replace(".jsp", "")) ? "active" : ""%>" href="export.jsp?lang=<%= language%>">
                    <i class="fas fa-file-alt me-3"></i>
                    <span><%= bundle.getString("report")%></span>
                </a>

                <a class="nav-link d-flex align-items-center px-3 py-2 <%= "import".equals(request.getServletPath().replace("/", "").replace(".jsp", "")) ? "active" : ""%>" href="import.jsp?lang=<%= language%>">
                    <i class="fas fa-file-import me-3"></i>
                    <span>Import</span>
                </a>

                <a class="nav-link d-flex align-items-center px-3 py-2" href="<%= request.getContextPath()%>/logout">
                    <i class="fas fa-sign-out-alt me-3"></i>
                    <span><%= bundle.getString("logout")%></span>
                </a>

            </div>
        </div>
    </nav>
</div>
