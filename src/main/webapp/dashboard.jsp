<%@ page contentType="text/html;charset=UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <% if (session.getAttribute("user")==null) { response.sendRedirect(request.getContextPath() + "/login.jsp" );
            return; } %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>Dashboard - Campus Pool</title>
                <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
                <style>
                    .notification-section {
                        margin: 30px 0;
                        padding: 24px;
                        background: #ffffff;
                        border: 1px solid #e5e7eb;
                        border-radius: 16px;
                        box-shadow: 0 4px 15px rgba(0, 0, 0, 0.04);
                    }

                    .notification-section h2 {
                        display: flex;
                        align-items: center;
                        gap: 12px;
                        font-size: 22px;
                        font-weight: 700;
                        color: #172554;
                        margin: 0 0 22px;
                    }

                    .notification-count {
                        display: inline-flex;
                        align-items: center;
                        justify-content: center;
                        background: #fee2e2;
                        color: #dc2626;
                        padding: 5px 12px;
                        border-radius: 30px;
                        font-size: 12px;
                        font-weight: 700;
                    }

                    /* Notification Card */

                    .notification-card {
                        display: flex;
                        align-items: flex-start;
                        gap: 16px;
                        padding: 20px;
                        margin-bottom: 14px;
                        background: #f8fafc;
                        border: 1px solid #e2e8f0;
                        border-radius: 14px;
                        transition: all 0.25s ease;
                    }

                    .notification-card:hover {
                        transform: translateY(-2px);
                        box-shadow: 0 7px 18px rgba(15, 23, 42, 0.07);
                    }

                    /* Unread Notification */

                    .notification-card.unread {
                        background: linear-gradient(135deg, #eff6ff, #f8fbff);
                        border: 1px solid #bfdbfe;
                        border-left: 5px solid #2563eb;
                    }

                    /* Read Notification */

                    .notification-card.read {
                        background: #f9fafb;
                        border-left: 5px solid #cbd5e1;
                        opacity: 0.85;
                    }

                    /* Notification Icon */

                    .notification-icon {
                        width: 46px;
                        height: 46px;
                        min-width: 46px;
                        display: flex;
                        align-items: center;
                        justify-content: center;
                        background: #dbeafe;
                        border-radius: 12px;
                        font-size: 22px;
                    }

                    /* Notification Content */

                    .notification-content {
                        flex: 1;
                        min-width: 0;
                    }

                    .notification-content strong {
                        display: inline-block;
                        color: #1d4ed8;
                        font-size: 12px;
                        font-weight: 700;
                        letter-spacing: 0.7px;
                        text-transform: uppercase;
                        margin-bottom: 7px;
                    }

                    .notification-content p {
                        color: #334155;
                        font-size: 15px;
                        line-height: 1.7;
                        margin: 0 0 10px;
                    }

                    .notification-content small {
                        display: block;
                        color: #94a3b8;
                        font-size: 12px;
                    }

                    /* Mark as Read Button */

                    .mark-read-btn {
                        margin-top: 13px;
                        padding: 8px 15px;
                        border: none;
                        border-radius: 8px;
                        background: #2563eb;
                        color: #ffffff;
                        font-size: 12px;
                        font-weight: 600;
                        cursor: pointer;
                        transition: background 0.2s ease;
                    }

                    .mark-read-btn:hover {
                        background: #1d4ed8;
                    }

                    /* Empty Notification State */

                    .empty-notifications {
                        text-align: center;
                        padding: 35px 20px;
                        background: #f8fafc;
                        border: 1px dashed #cbd5e1;
                        border-radius: 14px;
                    }

                    .empty-notifications p {
                        font-size: 17px;
                        font-weight: 600;
                        color: #334155;
                    }

                    .empty-notifications small {
                        color: #94a3b8;
                    }

                    /* Mobile Responsive */

                    @media (max-width: 600px) {
                        .notification-section {
                            padding: 16px;
                        }

                        .notification-section h2 {
                            font-size: 19px;
                            flex-wrap: wrap;
                        }

                        .notification-card {
                            padding: 14px;
                            gap: 12px;
                        }

                        .notification-icon {
                            width: 38px;
                            height: 38px;
                            min-width: 38px;
                            font-size: 18px;
                        }

                        .notification-content p {
                            font-size: 14px;
                        }
                    }
                </style>
            </head>

            <body>
                <nav>
                    <a class="brand" href="${pageContext.request.contextPath}/">Campus Pool</a>
                    <div>
                        <a href="${pageContext.request.contextPath}/search-rides">Find Rides</a>
                        <a href="${pageContext.request.contextPath}/post-ride.jsp">Post Ride</a>
                        <a href="${pageContext.request.contextPath}/logout">Logout</a>
                    </div>
                </nav>

                <main class="container">
                    <div class="page-header">
                        <div>
                            <span class="badge">Dashboard</span>
                            <h1>Hello, ${sessionScope.user.fullName}</h1>
                        </div>
                        <a class="btn" href="${pageContext.request.contextPath}/post-ride.jsp">+ Post Ride</a>
                    </div>

                    <% if (request.getParameter("booked") !=null) { %>
                        <div class="success">Ride booked successfully.</div>
                        <% } %>

                            <!-- NOTIFICATION CENTER -->
                            <section class="notification-section">

                                <h2>
                                    🔔 Notifications

                                    <c:if test="${unreadCount > 0}">
                                        <span class="notification-count">
                                            ${unreadCount} New
                                        </span>
                                    </c:if>
                                </h2>

                                <c:choose>

                                    <c:when test="${not empty notifications}">

                                        <c:forEach var="n" items="${notifications}">

                                            <div class="notification-card ${n.read ? 'read' : 'unread'}">

                                                <div class="notification-content">

                                                    <strong>
                                                        ${n.notificationType}
                                                    </strong>

                                                    <p>${n.message}</p>

                                                    <small>${n.createdAt}</small>

                                                    <c:if test="${!n.read}">
                                                        <form method="post"
                                                            action="${pageContext.request.contextPath}/mark-notification-read">

                                                            <input type="hidden" name="notificationId" value="${n.id}">

                                                            <button type="submit" class="mark-read-btn">
                                                                Mark as Read
                                                            </button>

                                                        </form>
                                                    </c:if>

                                                </div>

                                            </div>

                                        </c:forEach>

                                    </c:when>

                                    <c:otherwise>

                                        <div class="empty-notifications">
                                            <p>🎉 No notifications yet!</p>
                                            <small>You'll see your ride updates here.</small>
                                        </div>

                                    </c:otherwise>

                                </c:choose>

                            </section>

                            <h2>My Bookings</h2>
                            <div class="ride-grid">
                                <c:forEach var="b" items="${bookings}">
                                    <div class="card">
                                        <h3>${b.origin} → ${b.destination}</h3>
                                        <p>Driver: ${b.driver}</p>
                                        <p>${b.date} at ${b.time}</p>
                                        <p>Seats: ${b.seats}</p>
                                        <p>Status: <strong>${b.status}</strong></p>
                                        <c:if test="${b.status == 'CONFIRMED'}">
                                            <form method="post"
                                                action="${pageContext.request.contextPath}/cancel-booking">
                                                <input type="hidden" name="bookingId" value="${b.id}">
                                                <button class="btn danger" type="submit">Cancel Booking</button>
                                            </form>
                                        </c:if>
                                    </div>
                                </c:forEach>
                            </div>

                            <h2>Rides I Posted</h2>
                            <div class="ride-grid">
                                <c:forEach var="ride" items="${postedRides}">
                                    <div class="card">
                                        <h3>${ride.origin} → ${ride.destination}</h3>
                                        <p>${ride.rideDate} at ${ride.rideTime}</p>
                                        <p>Seats remaining: ${ride.seatsAvailable}</p>
                                        <p>Price: $${ride.price}</p>
                                    </div>
                                </c:forEach>
                            </div>
                </main>
            </body>

            </html>