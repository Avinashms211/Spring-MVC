<%@ page contentType="text/html;charset=UTF-8" %>
<%
    com.avi.model.EventRegistration user = (com.avi.model.EventRegistration) session.getAttribute("user");
%>
<%@ page import="java.util.List" %>
<%@ page import="com.avi.model.Event" %>
<%
    List<Event> eventsList = (List<Event>) session.getAttribute("eventsList");
%>


<!DOCTYPE html>
<html>
<head>
    <title>User Profile</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: #f9f9f9;
            padding: 20px;
        }

        .container {
            max-width: 900px;
            margin: auto;
            background: white;
            padding: 30px;
            border: 1px solid #d43f3a;
            border-radius: 10px;
        }

        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
        }

        .header h2 {
            margin: 0;
        }

        .back-link {
            text-decoration: none;
            color: #007acc;
        }

        .tab-titles {
            display: flex;
            gap: 40px;
            margin-bottom: 20px;
        }

        .tab-title {
            font-size: 18px;
            font-weight: bold;
            position: relative;
            cursor: pointer;
        }

        .tab-title.red::after {
            content: '';
            position: absolute;
            bottom: -5px;
            left: 0;
            width: 100%;
            height: 5px;
            background: #e74c3c;
            clip-path: polygon(0 0, 100% 0, 95% 100%, 5% 100%);
        }

        .tab-title.red::before {
            content: '';
            position: absolute;
            bottom: -5px;
            right: 0;
            border-left: 8px solid transparent;
            border-top: 8px solid #f1c40f;
        }

        .tab-title.yellow::after {
            content: '';
            position: absolute;
            bottom: -5px;
            left: 0;
            width: 100%;
            height: 5px;
            background: #f1c40f;
            clip-path: polygon(0 0, 100% 0, 95% 100%, 5% 100%);
        }

        .tab-title.yellow::before {
            content: '';
            position: absolute;
            bottom: -5px;
            right: 0;
            border-left: 8px solid transparent;
            border-top: 8px solid #e74c3c;
        }

        .section {
            display: none;
        }

        .section.active {
            display: block;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
        }

        th, td {
            padding: 10px;
            border-bottom: 1px solid #ccc;
        }

        td.label {
            font-weight: bold;
            width: 30%;
        }

        th {
            background: #007acc;
            color: white;
        }
    </style>
</head>
<body>

<div class="container">
    <div class="header">
        <h2>User Profile</h2>
        <a href="admin_dashboard.jsp" class="back-link">← Back to Dashboard</a>
    </div>

    <div class="tab-titles">
        <div class="tab-title red" onclick="showTab('userDetails')">USER DETAILS</div>
        <div class="tab-title yellow" onclick="showTab('eventDetails')">REGISTERED EVENTS</div>
    </div>

    <!-- USER DETAILS -->
    <div id="userDetails" class="section active">
        <table>
            <tr><td class="label">User ID  :</td><td><%= user != null ? user.getUserId() : "" %></td></tr>
	        <tr><td class="label">Name     :</td><td><%= user != null ? user.getName() : "" %></td></tr>
	        <tr><td class="label">Email    :</td><td><%= user != null ? user.getEmail() : "" %></td></tr>
	        <tr><td class="label">Phone    :</td><td><%= user != null ? user.getPhone() : "" %></td></tr>
	        <tr><td class="label">Gender   :</td><td><%= user != null ? user.getGender() : "" %></td></tr>
	        <tr><td class="label">Age      :</td><td><%= user != null ? user.getAge() : "" %></td></tr>
	        <tr><td class="label">Address  :</td><td><%= user != null ? user.getAddress() : "" %></td></tr>
	    </table>
    </div>

    <!-- REGISTERED EVENTS -->
	<div id="eventDetails" class="section">
	    <table>
	        <tr>
	            <th>Event ID</th>
	            <th>Name</th>
	        </tr>
	        <%
	            if (eventsList != null && !eventsList.isEmpty()) {
	                for (Event e : eventsList) {
	        %>
	                    <tr>
	                        <td><%= e.getId() %></td>
	                        <td><%= e.getEventName() %></td>
	                    </tr>
	        <%
	                }
	            } else {
	        %>
	                <tr>
	                    <td colspan="2">No registered events found.</td>
	                </tr>
	        <%
	            }
	        %>
	    </table>
	</div>
</div>

<script>
    function showTab(tab) {
        document.querySelectorAll(".section").forEach(div => div.classList.remove("active"));
        document.getElementById(tab).classList.add("active");
    }
</script>

</body>
</html>
