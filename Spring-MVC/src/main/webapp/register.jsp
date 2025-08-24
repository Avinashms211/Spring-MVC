<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page session="true" %>
<%@ page import="java.util.*, com.avi.model.Event" %>
<%
    List<Event> eventsList = (List<Event>) session.getAttribute("eventsList");
    Integer userId = (Integer) session.getAttribute("userId");
    String userName = (String) session.getAttribute("userName");
    String userEmail = (String) session.getAttribute("userEmail");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Event Registration</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <style>
        body { font-family: 'Segoe UI', sans-serif; background: #f4f6f8; padding: 30px; }
        h2 { text-align: center; margin-bottom: 20px; color: #333; }
        table { width: 100%; border-collapse: collapse; background: white; box-shadow: 0 0 10px rgba(0,0,0,0.1); }
        th, td { padding: 15px; border-bottom: 1px solid #ddd; text-align: left; }
        th { background-color: #0066cc; color: white; }
        tr:hover { background-color: #f1f1f1; }
        .register-btn { padding: 8px 16px; background: #28a745; color: white; border: none; border-radius: 5px; cursor: pointer; }
        .register-btn:hover { background: #218838; }

        /* Modal Styles */
        .modal { display: none; position: fixed; z-index: 999; left: 0; top: 0; width: 100%; height: 100%; background-color: rgba(0,0,0,0.5); }
        .modal-content { background-color: white; margin: 100px auto; padding: 30px; border-radius: 8px; width: 90%; max-width: 400px; position: relative; }
        .modal-content h3 { margin-bottom: 15px; }
        .modal-content input { width: 100%; padding: 10px; margin-bottom: 15px; border: 1px solid #ccc; border-radius: 5px; }
        .modal-content button { padding: 10px 20px; background: #0066cc; color: white; border: none; border-radius: 5px; }
        .close-btn { position: absolute; top: 10px; right: 15px; font-size: 18px; color: #888; cursor: pointer; }
    </style>
    <script>
        function closeModal() {
            document.getElementById("registerModal").style.display = "none";
        }
        window.onclick = function(event) {
            const modal = document.getElementById("registerModal");
            if (event.target === modal) {
                closeModal();
            }
        }
        function openModal(eventId, eventName) {
            document.getElementById("eventId").value = eventId;
            document.getElementById("eventName").value = eventName;
            document.getElementById("registerModal").style.display = "block";
        }
    </script>
</head>
<body>
	<h2>Available Events</h2>
	<section id="events">
	    <p>Register for an event by clicking the button.</p>
	    <table>
	        <tr>
	            <th>ID</th>
	            <th>Event Name</th>
	            <th>Date</th>
	            <th>Location</th>
	            <th>Action</th>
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
	                <td>
	                    <button class="register-btn" 
	                        onclick="openModal('<%= ev.getId() %>', '<%= ev.getEventName().replace("'", "\\'") %>')">
	                        Register
	                    </button>
	                </td>
	            </tr>
	        <%
	                }
	            } else {
	        %>
	            <tr>
	                <td colspan="5">No events available at the moment.</td>
	            </tr>
	        <%
	            }
	        %>
	    </table>
	</section>
	
	<!-- Modal -->
	<div id="registerModal" class="modal">
	    <div class="modal-content">
	        <span class="close-btn" onclick="closeModal()">&times;</span>
	        <h3>Register for Event</h3>
	        <form action="registerEvent" method="post">
	            <!-- User ID -->
	            <input type="text" name="userId" value="<%= userId %>" readonly>
	
	            <!-- Event ID (filled by JS) -->
	            <input type="text" id="eventId" name="eventId" readonly>
	
	            <!-- Event Name (filled by JS) -->
	            <input type="text" id="eventName" name="eventName" readonly>
	
	            <!-- Name -->
	            <input type="text" name="name" value="<%= userName %>" readonly>
	
	            <!-- Email -->
	            <input type="email" name="email" value="<%= userEmail %>" readonly>
	
	            <!-- Phone -->
	            <input type="tel" name="phone" placeholder="Phone Number" required>
	            
	            <select name="gender" required>
			        <option value="">-- Select Gender --</option>
			        <option value="Male">Male</option>
			        <option value="Female">Female</option>
			        <option value="Other">Other</option>
			    </select>
			
			    <!-- Age -->
			    <input type="number" name="age" placeholder="Age" min="1" max="120" required>
			
			    <!-- Address -->
			    <textarea name="address" placeholder="Enter Address" rows="3" required></textarea>
	            
	            <button type="submit">Submit</button>
	        </form>
	    </div>
	</div>
</body>
</html>