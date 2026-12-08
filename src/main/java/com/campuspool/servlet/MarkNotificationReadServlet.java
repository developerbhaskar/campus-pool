
package com.campuspool.servlet;

import com.campuspool.dao.NotificationDAO;
import com.campuspool.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/mark-notification-read")
public class MarkNotificationReadServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        User user = (User) request.getSession(false).getAttribute("user");

        if (user == null) {
            response.sendRedirect(
                    request.getContextPath() + "/login.jsp");
            return;
        }

        try {
            int notificationId = Integer.parseInt(
                    request.getParameter("notificationId"));

            NotificationDAO notificationDAO = new NotificationDAO();

            notificationDAO.markAsRead(
                    notificationId,
                    user.getId());

            response.sendRedirect(
                    request.getContextPath() + "/dashboard");

        } catch (NumberFormatException e) {
            response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    "Invalid notification ID");
        } catch (Exception e) {
            throw new ServletException(
                    "Unable to mark notification as read", e);
        }
    }
}
