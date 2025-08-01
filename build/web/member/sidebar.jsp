<%@page import="java.util.ResourceBundle"%>
<%@page import="java.util.Locale"%>
<%
    String language = request.getParameter("lang");
    if (session == null || session.getAttribute("user") == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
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

<div id="layoutSidenav_nav">
    <nav class="sb-sidenav accordion sb-sidenav-dark pt-0" id="sidenavAccordion">
        <span class="brand-text font-weight-light  m-3 p-2 text-light">CMS HBD</span>
        <div class="sb-sidenav-menu">
            <div class="nav">

                <a class="nav-link" href="dashboard.jsp?lang=<%= language%>">
                    <div class="sb-nav-link-icon"><i class="fas fa-tachometer-alt"></i></div>
                        <%= bundle.getString("dashboard")%>
                </a>
                <a class="nav-link" href="calendar.jsp?lang=<%= language%>">
                    <div class="sb-nav-link-icon"><i class="fas fa-calendar-alt"></i></div>
                        <%= bundle.getString("calendar_birthday")%>
                </a>
                <a class="nav-link" href="ceobirthday.jsp?lang=<%= language%>">
                    <div class="sb-nav-link-icon"><i class="fas fa-user-tie"></i></div>
                        <%= bundle.getString("ceo_birthday")%>
                </a>
                <a class="nav-link" href="staffBirthday.jsp?lang=<%= language%>">
                    <div class="sb-nav-link-icon"><i class="fas fa-users"></i></div>
                        <%= bundle.getString("all_birthday")%>
                </a>
                <a class="nav-link" href="comingBirthdayMonth.jsp?lang=<%= language%>">
                    <div class="sb-nav-link-icon"><i class="fas fa-calendar-alt"></i></div>
                        <%= bundle.getString("upcoming_birthday")%>
                </a>
                <a class="nav-link" href="staffs.jsp?lang=<%= language%>">
                    <div class="sb-nav-link-icon"><i class="fas fa-users"></i></div>
                        <%= bundle.getString("staff")%>
                </a>
                <a class="nav-link" href="export.jsp?lang=<%= language%>">
                    <div class="sb-nav-link-icon"><i class="fas fa-file-alt"></i></div>
                        <%= bundle.getString("report")%>
                </a>
                <a class="nav-link" href="<%= request.getContextPath()%>/logout">
                    <div class="sb-nav-link-icon"><i class="fas fa-sign-out-alt"></i></div>
                        <%= bundle.getString("logout")%>
                </a>
            </div>

        </div>

    </nav>
</div>
