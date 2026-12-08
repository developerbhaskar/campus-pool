
package com.campuspool.dao;

import com.campuspool.util.DBConnection;
import com.campuspool.model.Notification;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class NotificationDAO {

    // Replace this with your existing database connection utility.
    private Connection getConnection() throws SQLException {
        return DBConnection.getConnection();
    }

    public List<Notification> getNotifications(int userId)
            throws SQLException {

        List<Notification> notifications = new ArrayList<>();

        String sql = """
                SELECT * FROM notifications
                WHERE user_id = ?
                ORDER BY created_at DESC
                """;

        try (Connection con = getConnection();
                PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Notification n = new Notification();

                    n.setId(rs.getInt("id"));
                    n.setUserId(rs.getInt("user_id"));
                    n.setMessage(rs.getString("message"));
                    n.setNotificationType(
                            rs.getString("notification_type"));
                    n.setRead(rs.getBoolean("is_read"));
                    n.setCreatedAt(rs.getTimestamp("created_at"));

                    notifications.add(n);
                }
            }
        }

        return notifications;
    }

    public int getUnreadCount(int userId) throws SQLException {

        String sql = """
                SELECT COUNT(*) FROM notifications
                WHERE user_id = ? AND is_read = FALSE
                """;

        try (Connection con = getConnection();
                PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        }

        return 0;
    }

    public void markAsRead(int notificationId, int userId)
            throws SQLException {

        String sql = """
                UPDATE notifications
                SET is_read = TRUE
                WHERE id = ? AND user_id = ?
                """;

        try (Connection con = getConnection();
                PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, notificationId);
            ps.setInt(2, userId);
            ps.executeUpdate();
        }
    }
}
