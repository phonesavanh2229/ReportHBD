<%@page import="java.util.ResourceBundle"%>
<%@page import="java.util.Locale"%>
<%
    String user = (String) session.getAttribute("user");
    if (session == null || session.getAttribute("user") == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
    // Get language from the request or set default to "en" (English)
    String language = request.getParameter("lang");
    if (language == null) {
        language = "en"; // default to English
    }
    Locale locale = new Locale(language);
    ResourceBundle bundle = ResourceBundle.getBundle("messages", locale);
%>

<style>
    /* Navbar Styling */
    .navbar {
        background-color: #212529; /* Dark background for a professional look */
        border-bottom: 2px solid #444; /* Subtle border */
        padding: 10px 20px;
    }

    .navbar-brand {
        font-size: 1.6rem;
        font-weight: 700;
        color: #ffffff;
        padding-left: 0;
    }

    .navbar-nav .nav-item .nav-link {
        color: #ffffff; /* Text color for links */
        padding: 8px 15px;
    }

    .navbar-nav .nav-item .nav-link:hover {
        background-color: #444; /* Hover effect */
        color: #ffffff;
    }

    /* Styling for select2 */
    .select2-container--default .select2-selection--single {
        background-color: #212529;
        border-radius: 25px;
        color: #ffffff;
        font-size: 1rem;
        height: 40px;
        padding: 5px 15px;
        border: none;
        width: 150px;
    }

    .select2-container--default .select2-selection--single .select2-selection__rendered {
        color: #ffffff;
        line-height: 30px;
        width: 150px;
    }

    .select2-container--default .select2-selection--single .select2-selection__arrow {
        display: none; /* Hide default arrow */
    }

    /* Dropdown Styles */
    .select2-dropdown {
        /*background-color: #495057;*/
        /*border-radius: 10px;*/
        box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.2);
    }

    .select2-results__option {
        /*background-color: #495057;*/
        color: black;
        padding: 10px;
    }

    .select2-results__option:hover {
        background-color: #6c757d;
        color: #fff;
    }

    .select2-container .select2-results__option[aria-selected=true] {
        /*background-color: #6c757d;*/
        color: #fff;
    }

    /* Navbar User Dropdown */
    .dropdown-menu {
        background-color: #495057;
        border: none;
        border-radius: 5px;
    }
.dropdown-menu-end[data-bs-popper] {
  right: 0;

}
    .dropdown-item {
        color: #ddd;
    }

    .dropdown-item:hover {
        background-color: #6c757d;
        color: #fff;
    }

    .dropdown-item:focus, .dropdown-item:active {
        background-color: #6c757d;
        color: #fff;
    }
.dropdown-menu {
    right: -20px !important; /* Move the menu 20px from the right edge */
}
#sidebarToggle {
    margin-left: 0; /* Remove any default margin */
    margin-right: 10px; /* Optional: Add some space after the button */
    position: relative; /* Keep its default flow in the navbar */
    font-size: 1.5rem; /* Adjust size for better visibility */
}
#sidebarToggle {
    font-size: 1.5rem; /* Increase font size for the icon */
    padding: 10px 15px; /* Adjust padding to make the button larger */
    width: 60px; /* Optional: set a fixed width */
    height: 60px; /* Optional: set a fixed height */

}
    /* Responsive adjustments */
    @media (max-width: 768px) {
        .navbar-brand {
            font-size: 1.3rem;
        }

        .select2 {
            width: 120px !important; /* Adjust the width for smaller screens */
        }
    }
</style>

<nav class="sb-topnav navbar navbar-expand navbar-dark m-0 p-0">
    <!-- Navbar Brand -->
    <button class="btn btn-link btn-sm order-1 order-lg-0 me-4 me-lg-0" id="sidebarToggle" href="#!">
        <i class="fas fa-bars"></i>
    </button>
    <a class="navbar-brand ps-3 d-flex align-items-center p-auto" href="dashboard.jsp">CMS HBD</a>

    <!-- Language Selector -->
    <form class="d-none d-md-inline-block form-inline ms-auto me-0 me-md-3 my-2 my-md-0">
        <div class="input-group">
            <select name="lang" class="form-control select2" style="width:160px;" onchange="this.form.submit()">
                <option value="en" <%= "en".equals(request.getParameter("lang")) ? "selected" : ""%> data-image="<%= request.getContextPath()%>/image/16x16_EN-01.jpg">
                    <%= bundle.getString("lang_en")%>
                </option>
                <option value="la" <%= "la".equals(request.getParameter("lang")) ? "selected" : ""%> data-image="<%= request.getContextPath()%>/image/lao.jpg">
                    <%= bundle.getString("lang_la")%>
                </option>
                <option value="vn" <%= "vn".equals(request.getParameter("lang")) ? "selected" : ""%> data-image="<%= request.getContextPath()%>/image/16x16_VN-01.jpg">
                    <%= bundle.getString("lang_vn")%>
                </option>
            </select>
        </div>
    </form>

    <!-- Navbar User Dropdown -->
    <ul class="navbar-nav ms-auto ms-md-0 me-3 me-lg-4">
        <li class="nav-item dropdown">
            <a class="nav-link dropdown-toggle" id="navbarDropdown" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                <i class="fas fa-user fa-fw"></i> <span class="d-none d-lg-inline"><%= user %></span>
            </a>
            <ul class="dropdown-menu dropdown-menu-end  t" aria-labelledby="navbarDropdown">
                <li><a class="dropdown-item" href="#!"><%= user %></a></li>
                <li><hr class="dropdown-divider" /></li>
                <li><a class="dropdown-item" href="<%= request.getContextPath() %>/logout"><%= bundle.getString("logout") %></a></li>
            </ul>
        </li>
    </ul>
</nav>

<script>
    $(document).ready(function () {
        $('.select2').select2({
            minimumResultsForSearch: -1,
            templateResult: function (state) {
                if (!state.id) {
                    return state.text;
                }
                var $state = $('<span><img src="' + state.element.getAttribute('data-image') + '" style="width:20px; height:20px; margin-right: 10px;" /> ' + state.text + '</span>');
                return $state;
            },
            templateSelection: function (state) {
                if (!state.id) {
                    return state.text;
                }
                var $state = $('<span><img src="' + state.element.getAttribute('data-image') + '" style="width:20px; height:20px; margin-right: 10px;" /> ' + state.text + '</span>');
                return $state;
            }
        });
    });
</script>
