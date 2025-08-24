package com.avi;

import java.util.List;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.hibernate.Session;
import org.hibernate.Transaction;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;

import com.avi.model.AddAdmin;
import com.avi.model.Admin;
import com.avi.model.Event;
import com.avi.model.EventRegistration;
import com.avi.model.SignUp;

@org.springframework.stereotype.Controller
public class Controller {
	
	@RequestMapping("/")
	public String loadIndex(javax.servlet.http.HttpSession httpSession) {
		System.out.println("Hii from landing");

	    Session sc = HibernateUtil.getSessionFactory().openSession();
	    Transaction tx = null;

	    try {
	        tx = sc.beginTransaction();

	        @SuppressWarnings("unchecked")
	        java.util.List<Event> events = sc.createQuery("FROM Event").list();

	        tx.commit();

	        httpSession.setAttribute("eventsList", events);

	    } catch (Exception e) {
	        if (tx != null) tx.rollback();
	        e.printStackTrace();
	    } finally {
	        sc.close();
	    }
	    return "index.jsp";
	}
	
	@RequestMapping("/signup")
	public String singUp(@RequestParam String name, @RequestParam String email, @RequestParam String password) {
		System.out.println("Hii from signUp");
		
		Session sc = HibernateUtil.getSessionFactory().openSession();

		Transaction tx = null;

	    try {
	        tx = sc.beginTransaction();

	        SignUp sign = new SignUp();
	        sign.setName(name);
	        sign.setEmail(email);
	        sign.setPassword(password);

	        sc.save(sign);

	        tx.commit();
	    } catch (Exception e) {
	        if (tx != null) tx.rollback();
	        e.printStackTrace();
	    } finally {
	        sc.close();
	    }
	    
		return "login.jsp";
	}
	
	@RequestMapping("/login")
	public String login(@RequestParam String email,
	                    @RequestParam String password,
	                    HttpSession session) {

	    System.out.println("Hii from login");

	    try (Session sc = HibernateUtil.getSessionFactory().openSession()) {

	        // First check admin
	        String adminQuery = "FROM Admin WHERE email = :email AND password = :password";
	        Admin admin = (Admin) sc.createQuery(adminQuery, Admin.class)
	                .setParameter("email", email)
	                .setParameter("password", password)
	                .uniqueResult();

	        if (admin != null) {
	            System.out.println("Admin logged in");

	            session.setAttribute("role", "admin");
	            session.setAttribute("adminId", admin.getId());
	            session.setAttribute("adminName", admin.getName());
	            session.setAttribute("adminEmail", admin.getEmail());

	            return "admin_dashboard.jsp";
	        }

	        // Then check user
	        String userQuery = "FROM SignUp WHERE email = :email AND password = :password";
	        SignUp user = (SignUp) sc.createQuery(userQuery, SignUp.class)
	                .setParameter("email", email)
	                .setParameter("password", password) // TODO: hash before comparing
	                .uniqueResult();

	        if (user != null) {
	            System.out.println("User logged in");

	            session.setAttribute("role", "user");
	            session.setAttribute("userId", user.getId());
	            session.setAttribute("userName", user.getName());
	            session.setAttribute("userEmail", user.getEmail());

	            return "redirect:/userEvents";
	        }

	        System.out.println("Invalid credentials");
	        return "login.jsp"; // go back to login.jsp

	    } catch (Exception e) {
	        e.printStackTrace();
	        return "login.jsp";
	    }
	}


	
	@RequestMapping("/addEvent")
	public String addEvent(@RequestParam String eventName, @RequestParam String eventDate, @RequestParam String eventLocation) {
		
		System.out.println("Admin added Event");
		Session sc = HibernateUtil.getSessionFactory().openSession();

		Transaction tx = null;

	    try {
	        tx = sc.beginTransaction();

	        Event event = new Event();
	        event.setEventName(eventName);
	        event.setEventDate(eventDate);
	        event.setLocation(eventLocation);

	        sc.save(event);

	        tx.commit();
	    } catch (Exception e) {
	        if (tx != null) tx.rollback();
	        e.printStackTrace();
	    } finally {
	        sc.close();
	    }
		System.out.println("Event added Successfully");	
		return "admin_dashboard.jsp";
	}
	
	@RequestMapping("/userEvents")
	public String loadUserEvents(javax.servlet.http.HttpSession httpSession) {
		
		System.out.println("Loaded User_UI");
	    Session sc = HibernateUtil.getSessionFactory().openSession();
	    Transaction tx = null;

	    try {
	        tx = sc.beginTransaction();

	        @SuppressWarnings("unchecked")
	        java.util.List<Event> events = sc.createQuery("FROM Event").list();

	        tx.commit();

	        httpSession.setAttribute("eventsList", events);
	        
	    } catch (Exception e) {
	        if (tx != null) tx.rollback();
	        e.printStackTrace();
	    } finally {
	        sc.close();
	    }
	    return "user_ui.jsp";
	}
	@RequestMapping("/registerPage")
	public String loadRegisterPage(javax.servlet.http.HttpSession httpSession) {
		System.out.println("Hii from registration page");

	    Session sc = HibernateUtil.getSessionFactory().openSession();
	    Transaction tx = null;

	    try {
	        tx = sc.beginTransaction();

	        @SuppressWarnings("unchecked")
	        java.util.List<Event> events = sc.createQuery("FROM Event").list();

	        tx.commit();

	        httpSession.setAttribute("eventsList", events);

	    } catch (Exception e) {
	        if (tx != null) tx.rollback();
	        e.printStackTrace();
	    } finally {
	        sc.close();
	    }

	    return "register.jsp";
	}
	@RequestMapping("/registerEvent")
	public String registerEvent(
	        @RequestParam int eventId,
	        @RequestParam String eventName,
	        @RequestParam int userId,
	        @RequestParam String name,
	        @RequestParam String email,
	        @RequestParam long phone,
	        @RequestParam String gender,
			@RequestParam int age,
			@RequestParam String address) {

	    EventRegistration registration = new EventRegistration();
	    registration.setEventId(eventId);
	    registration.setEventName(eventName);
	    registration.setUserId(userId);
	    registration.setName(name);
	    registration.setEmail(email);
	    registration.setPhone(phone);
	    registration.setGender(gender);
	    registration.setAge(age);
	    registration.setAddress(address);
	    
	    Session hSession = HibernateUtil.getSessionFactory().openSession();
	    Transaction tx = hSession.beginTransaction();
	    hSession.save(registration);
	    tx.commit();
	    hSession.close();
		System.out.println("User registered successfully");

	    return "registration_success.jsp";
	}
	
	int adminCount = 1;
	//Admin part
	@RequestMapping("/addAdmin")
	public String addAdmin(@RequestParam String adminName, @RequestParam String adminEmail, @RequestParam String adminPassword) {
		
		Session sc = HibernateUtil.getSessionFactory().openSession();
		Transaction tx = null;
		
		try {
	        tx = sc.beginTransaction();

	        AddAdmin ad = new AddAdmin();
			ad.setAdminName(adminName);
			ad.setEmail(adminEmail);
			ad.setPassword(adminPassword);

	        sc.save(ad);
	        tx.commit();
	        
	    } catch (Exception e) {
	        if (tx != null) tx.rollback();
	        e.printStackTrace();
	    } finally {
	        sc.close();
	    }
		System.out.println("Admin added Successfully");	
		System.out.println("Admin count : "+(++adminCount)); 
		
		return "admin_dashboard.jsp";
	}	
	
	@RequestMapping("/getUsersByEvent")
	public String loadEventsAdmin(@RequestParam("eventId") int eventId, javax.servlet.http.HttpSession httpSession) {

	    Session sc = HibernateUtil.getSessionFactory().openSession();
	    Transaction tx = null;

	    try {
	        tx = sc.beginTransaction();
			System.out.println("admin fetched all users by sorting event");


	        @SuppressWarnings("unchecked")
	        java.util.List<Event> events = sc.createQuery("FROM Event").list();
	        
	        // Fetch only users registered for the selected event
	        @SuppressWarnings("unchecked")
	        List<EventRegistration> users = sc.createQuery("FROM EventRegistration WHERE eventId = :eid").setParameter("eid", eventId).list();

	        tx.commit();

	        httpSession.setAttribute("registeredUsers", users);

	    } catch (Exception e) {
	        if (tx != null) tx.rollback();
	        e.printStackTrace();
	    } finally {
	        sc.close();
	    }
	    return "view_all_users.jsp";
	}
	
	@RequestMapping("/getUserById")
	public String fetchUser(@RequestParam("userId") int userId, javax.servlet.http.HttpSession httpSession) {

	    Session sc = HibernateUtil.getSessionFactory().openSession();
	    Transaction tx = null;
		System.out.println("admin fetched user details");


	    try {
	        tx = sc.beginTransaction();

	        // Fetch single user
	        EventRegistration user = sc.createQuery(
	            "FROM EventRegistration e WHERE e.userId = :uid", EventRegistration.class)
	            .setParameter("uid", userId)
	            .setMaxResults(1)
	            .uniqueResult();

	        // Fetch all Event objects that user registered
	        List<Event> eventsList = sc.createQuery(
	            "SELECT ev FROM Event ev " +
	            "JOIN EventRegistration er ON ev.id = er.eventId " +
	            "WHERE er.userId = :uid", Event.class)
	            .setParameter("uid", userId)
	            .list();

	        tx.commit();

	        if (user != null) {
	            httpSession.setAttribute("user", user);
	        }
	        httpSession.setAttribute("eventsList", eventsList);

	    } catch (Exception e) {
	        if (tx != null) tx.rollback();
	        e.printStackTrace();
	    } finally {
	        sc.close();
	    }
	    return "fetch_user.jsp";
	}
}