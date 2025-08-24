<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.avi.model.Event" %>
<%
    List<Event> eventsList = (List<Event>) session.getAttribute("eventsList");
%>


<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', sans-serif;
            background: #f4f6f8;
        }

        .nav {
            background: #0066cc;
            color: white;
            padding: 16px 24px;
            font-size: 20px;
            display: flex;
            gap:75%;
            align-items: center;
            position: fixed;
            width: 100%;
            top: 0;
            z-index: 10;
            height: 38px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }

        .logout-btn {
            background: red;
            border: 1px solid red;
            color: white;
            padding: 6px 10px;
            border-radius: 6px;
            cursor: pointer;
            font-size: 15px;
        }

        .sidebar {
            width: 220px;
            background: #003f7f;
            color: white;
            position: fixed;
            top: 0;
            bottom: 0;
            padding-top: 70px;
        }

        .sidebar button {
            display: block;
            width: 100%;
            background: none;
            color: white;
            border: none;
            padding: 14px 20px;
            text-align: left;
            cursor: pointer;
            font-size: 16px;
            border-bottom: 1px solid #0059b3;
        }

        .sidebar button:hover {
            background-color: #0059b3;
        }

        .main {
            margin-left: 220px;
            padding: 90px 30px 30px 30px;
        }

        .section {
            display: none;
            background: white;
            border-radius: 10px;
            padding: 30px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }

        .section.active {
            display: block;
            animation: fadeIn 0.4s ease;
        }

        .landing {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 30px;
            background: white;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }

        .landing-text {
            max-width: 50%;
        }

        .landing-text h1 {
            font-size: 36px;
            color: #003f7f;
        }

        .landing-text p {
            font-size: 18px;
            margin-top: 10px;
        }

        .landing img {
            max-width: 400px;
        }

        input, button, select {
            padding: 10px;
            margin: 10px 0;
            width: 100%;
            border-radius: 6px;
            border: 1px solid #ccc;
            font-size: 15px;
        }

        .submit-btn {
            background: #0066cc;
            color: white;
            border: none;
            cursor: pointer;
            transition: 0.3s;
        }

        .submit-btn:hover {
            background: #004999;
        }

        h2 {
            margin-bottom: 20px;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
   
    <script>
	    function showSection(id) {
	        document.getElementById("landingPage").style.display = "none";
	        const sections = document.querySelectorAll(".section");
	        sections.forEach(sec => sec.classList.remove("active"));
	        document.getElementById(id).classList.add("active");
	    }
	
	    function showLanding() {
	        const sections = document.querySelectorAll(".section");
	        sections.forEach(sec => sec.classList.remove("active"));
	        document.getElementById("landingPage").style.display = "flex";
	    }
	</script>
    
</head>
<body>

<!-- Top Navbar -->
<div class="nav">
    <div style="cursor: pointer;" onclick="showLanding()">
	    <i class="fas fa-tools"></i> Admin Dashboard
	</div>
    
    <form action="logout" method="get" style="margin: 0;">
        <button class="logout-btn"><a href="index.jsp" style="color: white;">Logout</a></button>
    </form>
</div>

<!-- Sidebar -->
<div class="sidebar">
    <button onclick="showSection('addEvent')"><i class="fas fa-calendar-plus"></i> Add Event</button>
    <button onclick="showSection('addAdmin')"><i class="fas fa-user-plus"></i> Add Admin</button>
    <button onclick="showSection('viewUsers')"><i class="fas fa-users"></i> View Users</button>
    <button onclick="showSection('fetchUser')"><i class="fas fa-search"></i> Fetch User</button>
</div>

<!-- Main Section -->
<div class="main">

    <!-- Landing Page -->
    <div class="landing" id="landingPage">
        <div class="landing-text">
            <h1>Welcome, Admin 👋</h1>
            <p>Manage your events, admins, and users all in one place.<br> Use the navigation on the left to get started.</p>
        </div>
        <img src="data:image/jpeg;base64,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" alt="Admin Illustration">
    </div>

    <!-- Add Event -->
    <div class="section" id="addEvent">
        <h2>Add Event</h2>
        <form action="addEvent" method="post">
            <input type="text" name="eventName" placeholder="Event Name" required>
            <input type="date" name="eventDate" required>
            <input type="text" name="eventLocation" placeholder="Location" required>
            <button class="submit-btn" type="submit">Add Event</button>
        </form>
    </div>

    <!-- Add Admin -->
    <div class="section" id="addAdmin">
        <h2>Add Admin (Max 8)</h2>
        <form action="addAdmin" method="post">
            <input type="text" name="adminName" placeholder="Admin Name" required>
            <input type="email" name="adminEmail" placeholder="Email" required>
            <input type="password" name="adminPassword" placeholder="Password" required>
            <button class="submit-btn" type="submit">Add Admin</button>
        </form>
    </div>

    <!-- View Users -->
	<div class="section" id="viewUsers">
	    <h2>View Registered Users</h2>
	    <form action="getUsersByEvent" method="get">
	        <select name="eventId" required>
	            <option value="">-- Select Event --</option>
	            <%
	                if (eventsList != null) {
	                    for (Event e : eventsList) {
	            %>
	                        <option value="<%= e.getId() %>"><%= e.getEventName() %></option>
	            <%
	                    }
	                }
	            %>
	        </select>
	        <button class="submit-btn" type="submit" style="width: fit-content;">Show Users</button>
	    </form>
	</div>
    

    <!-- Fetch User -->
    <div class="section" id="fetchUser">
        <h2>Fetch User by ID</h2>
        <form action="getUserById" method="get" style="max-width: 400px;">
            <input type="text" name="userId" placeholder="Enter User ID" required>
            <button class="submit-btn" type="submit">Fetch</button>
        </form>
    </div>
</div>
</body>
</html>