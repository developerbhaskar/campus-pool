
package com.campuspool.servlet;

import com.campuspool.dao.BookingDAO;
import com.campuspool.dao.RideDAO;
import com.campuspool.dao.NotificationDAO;

import com.campuspool.model.Ride;
import com.campuspool.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import java.io.IOException;
import java.util.List;
import java.util.Map;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");

        try {

            // 1. Retrieve rides posted by the logged-in user
            List<Ride> posted = new RideDAO().findByDriver(user.getId());

            // 2. Retrieve bookings made by the logged-in user
            List<Map<String, Object>> bookings = new BookingDAO().findPassengerBookings(user.getId());

            // 3. Retrieve notifications
            NotificationDAO notificationDAO = new NotificationDAO();

            req.setAttribute(
                    "notifications",
                    notificationDAO.getNotifications(user.getId()));

            // 4. Retrieve unread notification count
            req.setAttribute(
                    "unreadCount",
                    notificationDAO.getUnreadCount(user.getId()));

            // 5. Pass existing dashboard data
            req.setAttribute("postedRides", posted);
            req.setAttribute("bookings", bookings);

            // 6. Display dashboard
            req.getRequestDispatcher("/dashboard.jsp").forward(req, resp);

        } catch (Exception e) {
            throw new ServletException(
                    "Error loading dashboard information", e);
        }
    }
}
