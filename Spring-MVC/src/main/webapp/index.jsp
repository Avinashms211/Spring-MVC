<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="java.util.*, com.avi.model.Event" %>
<%
    List<Event> eventsList = (List<Event>) session.getAttribute("eventsList");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Event Registration System</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; scroll-behavior: smooth; }
        body, html { font-family: 'Segoe UI', sans-serif; }

        nav {
            position: fixed; top: 0; width: 100%;
            background: rgba(0, 0, 0, 0.7);
            display: flex; justify-content: space-between;
            align-items: center; padding: 15px 50px; z-index: 1000;
        }
        .logo { color: #fff; font-size: 24px; font-weight: bold; }
        nav ul { list-style: none; display: flex; gap: 25px; }
        nav ul li a {
            color: white; text-decoration: none; font-size: 16px;
        }
        nav ul li a:hover { color: #00ccff; }
        .auth-buttons a {
            margin-left: 15px; padding: 8px 16px;
            border: 1px solid white; border-radius: 5px;
            color: white; text-decoration: none;
        }
        .auth-buttons a:hover { background: white; color: black; }

        .hero {
            background: url('data:image/jpeg;base64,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') no-repeat center center/cover;
            height: 100vh; position: relative;
            display: flex; align-items: center;
            justify-content: center; text-align: center; color: white;
        }
        .overlay {
            position: absolute; top: 0; left: 0;
            width: 100%; height: 100%;
            background-color: rgba(0, 0, 0, 0.6);
        }
        .hero-content {
            position: relative; z-index: 2;
        }
        .hero-content h1 {
            font-size: 50px; margin-bottom: 20px;
        }
        .hero-content p {
            font-size: 20px; margin-bottom: 30px;
        }
        .hero-content a {
            padding: 12px 25px; background: #00ccff;
            color: white; border-radius: 8px;
            text-decoration: none; margin: 0 10px;
        }
        .hero-content a:hover { background: #0099cc; }

        section {
            padding: 80px 20px;
            max-width: 1000px;
            margin: auto;
            text-align: center;
        }

        section h2 { font-size: 32px; margin-bottom: 20px; }
        section p { font-size: 18px; line-height: 1.6; }

        table {
            width: 100%;
            margin-top: 20px;
            border-collapse: collapse;
        }
        th, td {
            padding: 10px;
            border: 1px solid #ccc;
        }
        th {
            background: #00ccff;
            color: white;
        }

        footer {
            text-align: center;
            padding: 20px;
            background: #222;
            color: #ccc;
        }

        @media (max-width: 768px) {
            nav { flex-direction: column; align-items: flex-start; }
            nav ul { flex-direction: column; width: 100%; gap: 10px; }
        }
    </style>
</head>
<body>
	<!-- Navbar -->
	<nav>
	    <div class="logo">EventReg</div>
	    <ul>
	        <li><a href="#hero">Home</a></li>
	        <li><a href="#events">Events</a></li>
	        <li><a href="#about">About</a></li>
	        <li><a href="#contact">Contact</a></li>
	    </ul>
	    <div class="auth-buttons">
	        <a href="login.jsp">Login</a>
	        <a href="signup.jsp">Sign Up</a>
	    </div>
	</nav>

	<!-- Hero -->
	<div class="hero" id="hero">
	    <div class="overlay"></div>
	    <div class="hero-content">
	        <h1>Welcome to Event Registration System</h1>
	        <p>Register and manage your events with ease</p>
	        <a href="login.jsp">Register Now</a>
	        <a href="#events">Browse Events</a>
	    </div>
	</div>
	
	<!-- Events Section -->
	<section id="events">
	    <h2>Upcoming Events</h2>
	    <p>Here's a list of upcoming events you can register for:</p>
	
	    <table border="1" cellpadding="5">
	        <tr>
	            <th>ID</th>
	            <th>Name</th>
	            <th>Date</th>
	            <th>Location</th>
	        </tr>
	        <%
	            if (eventsList != null && !eventsList.isEmpty()) {
	                for (Event ev : eventsList) {
	        %>
	                    <tr>
	                        <td><%= ev.getId() %></td>
	                        <td><%= ev.getEventName() %></td>
	                        <td><%= ev.getEventDate() %></td>
	                        <td><%= ev.getLocation() %></td>
	                    </tr>
	        <%
	                }
	            } else {
	        %>
	                <tr>
	                    <td colspan="4">No events available at the moment.</td>
	                </tr>
	        <%
	            }
	        %>
	    </table>
	</section>
	
	<!-- About Section -->
	<section id="about">
	    <h2>About Us</h2>
	    <p>
	        EventReg is a simple and intuitive platform designed to make event registration seamless and hassle-free.
	        Whether you're an organizer or a participant, our system helps you manage everything efficiently.
	    </p>
	</section>
	
	<!-- Contact Section -->
	<section id="contact">
	    <h2>Contact Us</h2>
	    <p>We'd love to hear from you! Fill out the form below.</p>
	    <form action="contactSubmit" method="post" style="max-width: 500px; margin: 30px auto; text-align: left;">
	        <label for="name">Name:</label><br>
	        <input type="text" id="name" name="name" required style="width: 100%; padding: 10px; margin: 10px 0;"><br>
	
	        <label for="email">Email:</label><br>
	        <input type="email" id="email" name="email" required style="width: 100%; padding: 10px; margin: 10px 0;"><br>
	
	        <label for="message">Message:</label><br>
	        <textarea id="message" name="message" rows="5" required style="width: 100%; padding: 10px; margin: 10px 0;"></textarea><br>
	
	        <button type="submit" style="background-color: #00ccff; color: white; padding: 12px 20px; border: none; border-radius: 6px; cursor: pointer;">
	            Send Message
	        </button>
	    </form>
	</section>
	
	<!-- Footer -->
	<footer>
	    &copy; 2025 EventReg. All Rights Reserved.
	</footer>

</body>
</html>
