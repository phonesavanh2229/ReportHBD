
<%@page import="Process.ProcessHBD"%>
<%@page import="database.obj.GetListHappyBirthday"%>
<%@page import="database.obj.GetListHappyBirthday"%>
<%@page import="java.util.Map"%>
<%@page import="java.util.ArrayList"%>
<%@page import="java.util.HashMap"%>
<%@page import="java.util.Calendar"%>
<%@page import="java.util.Calendar"%>
<%@page import="java.util.Date"%>
<%@page import="java.util.List"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.util.ResourceBundle"%>
<%@page import="java.util.Locale"%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String userDepartment = (String) session.getAttribute("department");
    String user = (String) session.getAttribute("user");
    if (session == null || session.getAttribute("user") == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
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

    // Get month and year from request parameters, default to current month and year
    Calendar calendar = Calendar.getInstance();
    int currentMonth = (request.getParameter("month") != null) ? Integer.parseInt(request.getParameter("month")) : calendar.get(Calendar.MONTH);
    int currentYear = (request.getParameter("year") != null) ? Integer.parseInt(request.getParameter("year")) : calendar.get(Calendar.YEAR);

    // Adjust the calendar to the selected month and year
    calendar.set(Calendar.MONTH, currentMonth);
    calendar.set(Calendar.YEAR, currentYear);
    calendar.set(Calendar.DAY_OF_MONTH, 1);

    int firstDayOfMonth = calendar.get(Calendar.DAY_OF_WEEK);
    int totalDaysInMonth = calendar.getActualMaximum(Calendar.DAY_OF_MONTH); // Get correct number of days in current month

    // Weekdays labels for the calendar header
    String[] weekDays = bundle.getString("weekDays").split(",");
    String[] months = bundle.getString("months").split(",");

    // Format the current month and year with the translated month
    String formattedDate = months[currentMonth] + " " + currentYear;

    // List of days to display (only the current month's days)
    List<String> days = new ArrayList<>();

    // Add current month's days
    for (int i = 1; i <= totalDaysInMonth; i++) {
        days.add(String.valueOf(i));
    }

    // Map to store birthdays for each day
    Map<String, List<String>> eventDescriptions = new HashMap<>();
    List<GetListHappyBirthday> birthdaysToday = ProcessHBD.process(null, userDepartment);

    try {
        if (birthdaysToday != null && !birthdaysToday.isEmpty()) {
            SimpleDateFormat originalFormat = new SimpleDateFormat("yyyy-MM-dd");
            for (GetListHappyBirthday birthdayInfo : birthdaysToday) {
                String formattedBirthday = "";
                try {
                    Date date = originalFormat.parse(birthdayInfo.getBirthday());
                    SimpleDateFormat newFormat = new SimpleDateFormat("dd-MM-yyyy");
                    formattedBirthday = newFormat.format(date);
                    String dayOfMonth = formattedBirthday.split("-")[0]; // Get the day of the month
                    int birthdayMonth = Integer.parseInt(formattedBirthday.split("-")[1]) - 1; // Adjust for 0-based index

                    // Only add birthdays that match the current month
                    if (birthdayMonth == currentMonth) {
                        if (!eventDescriptions.containsKey(dayOfMonth)) {
                            eventDescriptions.put(dayOfMonth, new ArrayList<>());
                        }
                        eventDescriptions.get(dayOfMonth).add(birthdayInfo.getName());
                    }
                } catch (Exception e) {
                    // Handle any date parsing issues
                }
            }
        }
    } catch (Exception e) {
        // Handle any errors
    }

    // Calculate previous and next month/year for navigation
    int prevMonth = (currentMonth == 0) ? 11 : currentMonth - 1;
    int nextMonth = (currentMonth == 11) ? 0 : currentMonth + 1;
    int prevYear = (currentMonth == 0) ? currentYear - 1 : currentYear;
    int nextYear = (currentMonth == 11) ? currentYear + 1 : currentYear;

    // Get the current day of the month
    int currentDay = Calendar.getInstance().get(Calendar.DAY_OF_MONTH);

    // Calculate how many empty cells are needed before the first day of the month
    int offsetDays = firstDayOfMonth - Calendar.SUNDAY;
    if (offsetDays < 0) {
        offsetDays += 7;
    }

    // คำนวณวันที่ของเดือนก่อนหน้า
    calendar.set(Calendar.MONTH, prevMonth);
    calendar.set(Calendar.YEAR, prevYear);
    calendar.set(Calendar.DAY_OF_MONTH, 1); // ตั้งวันที่ให้เป็นวันที่ 1 ของเดือนก่อนหน้า
    int prevMonthLastDay = calendar.getActualMaximum(Calendar.DAY_OF_MONTH); // คำนวณวันที่สุดท้ายของเดือนก่อนหน้า
%>
<!DOCTYPE html>
<html lang="en">
    <jsp:include page="header.jsp"/>

    <body class="sb-nav-fixed main">
        <jsp:include page="navbar.jsp"/>
        <div id="layoutSidenav">
            <jsp:include page="sidebar.jsp"/>
            <div id="layoutSidenav_content">
                <main>
                    <div class="container-fluid px-4">
                        <div class="calendar-container">
                            <div class="calendar-header">
                                <a href="?month=<%= prevMonth%>&year=<%= prevYear%>">
                                    <%= bundle.getString("previous")%>
                                </a>
                                <h5><%= formattedDate%></h5>
                                <a href="?month=<%= nextMonth%>&year=<%= nextYear%>">
                                    <%= bundle.getString("next_month")%>
                                </a>
                            </div>
                            <div class="calendar-days">
                                <% for (String day : weekDays) {%>
                                <div><%= day%></div>
                                <% } %>
                            </div>
                            <div class="calendar-grid">
                                <%
                                    // แสดงวันที่ของเดือนก่อนหน้าในช่องว่าง
                                    int dayCounter = prevMonthLastDay - offsetDays + 1;
                                    for (int i = 0; i < offsetDays; i++) {
                                %>
                                <div class="calendar-day empty-day"><span><%= dayCounter++%></span></div>
                                        <% } %>

                                <% for (String day : days) {
                                        boolean isCurrentDay = Integer.parseInt(day) == currentDay
                                                && currentMonth == Calendar.getInstance().get(Calendar.MONTH)
                                                && currentYear == Calendar.getInstance().get(Calendar.YEAR);
                                        boolean hasBirthday = eventDescriptions.containsKey(day);
                                        String dayClass = isCurrentDay ? "today" : hasBirthday ? "birthday" : "";
                                %>
                                <div class="calendar-day <%= dayClass%>">
                                    <span><%= day%></span>
                                    <% if (hasBirthday) {%>
                                    <div class="event-details">
                                        <span style="color:#cd6155;">
                                            <%=bundle.getString("happy_birthday")%>
                                            <br>
                                            <%=bundle.getString("total")%> <%= eventDescriptions.get(day).size()%> <i class="fas fa-users" style="font-size: 1.5rem; color: cd6155;"></i> 
                                        </span>
                                        <a href="dashboard.jsp" class="text-decoration-none btn btn-light" style="color:#cd6155;">
                                            <%=bundle.getString("detail")%>
                                        </a>
                                    </div>
                                    <% } %>
                                </div>

                                <% if ((Integer.parseInt(day) + offsetDays) % 7 == 0) { %>
                            </div><div class="calendar-grid">
                                <% } %>
                                <% }%>
                            </div>
                        </div>
                    </div>
                </main>
            </div>
        </div>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js" crossorigin="anonymous"></script>
        <script src="./js/scripts.js"></script>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/Chart.js/2.8.0/Chart.min.js" crossorigin="anonymous"></script>

        <script src="https://cdn.jsdelivr.net/npm/simple-datatables@7.1.2/dist/umd/simple-datatables.min.js" crossorigin="anonymous"></script>
        <!--<script src="js/datatables-simple-demo.js"></script>-->
    </body>
</html>
