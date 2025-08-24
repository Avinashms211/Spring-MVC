<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.avi.model.Event" %>
<%@ page import="com.avi.model.EventRegistration" %>

<!DOCTYPE html>
<html>
<head>
    <title>All Registered Users</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #f5f7fa;
            padding: 30px;
        }

        .container {
            background: #fff;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }

        h2 {
            margin-bottom: 20px;
            font-size: 24px;
            color: #333;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
        }

        th, td {
            padding: 12px;
            border: 1px solid #ddd;
            text-align: left;
        }

        th {
            background-color: #0066cc;
            color: white;
        }

        tr:nth-child(even) {
            background-color: #f2f2f2;
        }

        .back-btn {
            display: inline-block;
            padding: 10px 20px;
            background-color: #0066cc;
            color: white;
            border: none;
            border-radius: 5px;
            margin-bottom: 20px;
            text-decoration: none;
        }

        .back-btn:hover {
            background-color: #004999;
        }

        select {
            padding: 6px;
            margin-bottom: 15px;
        }
    </style>
</head>
<body>

<div class="container">
    <a href="admin_dashboard.jsp" class="back-btn">← Back to Dashboard</a>
    <h2>All Registered Users</h2>

    <!-- Event dropdown -->
    <form action="getUsersByEvent" method="get">
        <select name="eventId" required>
            <option value="">-- Select Event --</option>
            <%
                List<Event> eventsList = (List<Event>) session.getAttribute("eventsList");
                if (eventsList != null) {
                    for (Event e : eventsList) {
            %>
                        <option value="<%= e.getId() %>"><%= e.getEventName() %></option>
            <%
                    }
                }
            %>
        </select>
        <button type="submit">Show Users</button>
    </form>

    <table>
        <thead>
            <tr>
                <th>User ID</th>
                <th>Event</th>
                <th>Name</th>
                <th>Email</th>
                <th>Phone</th>
                <th>Gender</th>
                <th>Age</th>
                <th>Address</th>
            </tr>
        </thead>
        <tbody>
            <%
                List<EventRegistration> users =
                    (List<EventRegistration>) session.getAttribute("registeredUsers");

                if (users != null && !users.isEmpty()) {
                    for (EventRegistration u : users) {
            %>
                <tr>
                    <td><%= u.getEventId() %></td>
                    <td><%= u.getEventName() %></td>
                    <td><%= u.getName() %></td>
                    <td><%= u.getEmail() %></td>
                    <td><%= u.getPhone() %></td>
                    <td><%= u.getGender() %></td>
                    <td><%= u.getAge() %></td>
                    <td><%= u.getAddress() %></td>
                </tr>
            <%
                    }
                } else {
            %>
                <tr>
                    <td colspan="8">No users registered for this event.</td>
                </tr>
            <%
                }
            %>
        </tbody>
    </table>
</div>

</body>
</html>
