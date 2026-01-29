<%@ page import="java.util.*,com.carrental.dao.*,com.carrental.model.*" %>
<%
    User admin = (User) session.getAttribute("user");
    if (admin == null || !"ADMIN".equals(admin.getRole())) {
        response.sendRedirect("../login.jsp");
        return;
    }

    UserDAO userDao = new UserDAO();
    List<User> pendingList = userDao.getPendingProviders(); // fetch pending providers
%>

<!DOCTYPE html>
<html>
<head>
    <title>Pending Providers</title>

    <!-- Google Font -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;500;700&display=swap" rel="stylesheet">

    <style>
        * { margin:0; padding:0; box-sizing:border-box; font-family:'Poppins', sans-serif; }

        body {
            min-height: 100vh;
            background: url('https://m.gettywallpapers.com/wp-content/uploads/2022/01/Cars-4k-Wallpaper.jpg') no-repeat center center fixed;
            background-size: cover;
            color: white;
            padding: 30px;
        }

        /* Logout */
        .logout {
            position: absolute; top: 20px; right: 20px;
            background: #e53935; color: white;
            padding: 10px 14px; border-radius: 8px;
            text-decoration: none; font-size: 14px;
        }
        .logout:hover { background: #c62828; }

        /* Header */
        h2 { text-align: center; margin-bottom: 10px; font-size: 32px; }

        /* Back Button */
        .back-btn {
            display: inline-block;
            margin: 20px auto;
            background: #ffcc00; color: black;
            padding: 10px 16px; border-radius: 10px;
            text-decoration: none; font-weight: 600;
        }
        .back-btn:hover { background: white; }

        /* Glass Card */
        .card {
            max-width: 1000px;
            margin: auto;
            background: rgba(255,255,255,0.15);
            backdrop-filter: blur(10px);
            padding: 25px;
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.3);
        }

        /* Table */
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
            color: white;
        }

        th, td {
            padding: 14px;
            text-align: left;
        }

        th {
            background: rgba(255,255,255,0.25);
            font-weight: 600;
        }

        tr {
            border-bottom: 1px solid rgba(255,255,255,0.2);
        }

        tr:hover { background: rgba(255,255,255,0.1); }

        /* Action buttons */
        .action {
            text-decoration: none;
            padding: 6px 12px;
            border-radius: 6px;
            font-weight: 500;
            transition: 0.3s;
        }

        .approve { background: #4CAF50; color: white; }
        .approve:hover { background: #388E3C; }

        .reject { background: #f44336; color: white; }
        .reject:hover { background: #d32f2f; }

        .empty { text-align: center; padding: 20px; font-size: 16px; opacity: 0.9; }

    </style>
</head>

<body>

<a href="<%= request.getContextPath() %>/logout" class="logout">Logout</a>

<h2>Pending Providers</h2>

<div style="text-align:center;">
    <a href="dashboard.jsp" class="back-btn">Back to Dashboard</a>
</div>

<div class="card">
    <% if (pendingList.isEmpty()) { %>
        <p class="empty">No pending providers.</p>
    <% } else { %>
        <table>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Email</th>
                <th>Actions</th>
            </tr>
            <% for (User p : pendingList) { %>
            <tr>
                <td><%= p.getUserId() %></td>
                <td><%= p.getName() %></td>
                <td><%= p.getEmail() %></td>
                <td>
                    <a href="<%=request.getContextPath()%>/ApproveProviderServlet?id=<%=p.getUserId()%>" class="action approve">Approve</a>
                    <a href="<%=request.getContextPath()%>/RejectProviderServlet?id=<%=p.getUserId()%>" class="action reject">Reject</a>
                </td>
            </tr>
            <% } %>
        </table>
    <% } %>
</div>

</body>
</html>
