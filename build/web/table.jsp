<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Student Course Details</title>

    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(to right, #4e73df, #1cc88a);
            margin: 0;
            padding: 0;
        }

        h2 {
            text-align: center;
            padding: 20px;
            color: white;
        }

        table {
            width: 85%;
            margin: 20px auto;
            border-collapse: collapse;
            background: white;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 8px 20px rgba(0,0,0,0.2);
        }

        th, td {
            padding: 12px;
            text-align: center;
        }

        th {
            background: #343a40;
            color: white;
            font-weight: 600;
        }

        tr:nth-child(even) {
            background: #f2f2f2;
        }

        tr:hover {
            background: #e9ecef;
        }

        .btn {
            padding: 6px 12px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 14px;
        }

        .btn-delete {
            background: #e74a3b;
            color: white;
        }

        .btn-delete:hover {
            background: #c0392b;
        }

        .btn-update {
            background: #36b9cc;
            color: white;
            margin-left: 5px;
        }

        .btn-update:hover {
            background: #258391;
        }

        .back-link {
            display: block;
            width: 200px;
            margin: 30px auto;
            text-align: center;
            background: #343a40;
            color: white;
            padding: 10px;
            border-radius: 5px;
            text-decoration: none;
        }

        .back-link:hover {
            background: #000;
        }

        .error {
            text-align: center;
            color: red;
            font-weight: bold;
            margin-top: 20px;
        }
    </style>
</head>

<body>

<h2>Student Course Details</h2>

<table>
    <tr>
        <th>Name</th>
        <th>Student ID</th>
        <th>Course</th>
        <th>Action</th>
    </tr>

<%
Connection conn = null;
PreparedStatement ps = null;
ResultSet rs = null;

try {
    Class.forName("com.mysql.cj.jdbc.Driver");

    String host = System.getenv("MYSQLHOST");
    String port = System.getenv("MYSQLPORT");
    String db   = System.getenv("MYSQLDATABASE");
    String user = System.getenv("MYSQLUSER");
    String pass = System.getenv("MYSQLPASSWORD");

    // Fallback for local
    if (host == null || port == null || db == null || user == null || pass == null) {
        host = "interchange.proxy.rlwy.net";
        port = "10798";
        db   = "railway";
        user = "root";
        pass = "UgKckuTTDEZMGSDmPHIkAOmKrMfUvzsA";
    }

    String jdbcUrl = "jdbc:mysql://" + host + ":" + port + "/" + db +
            "?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";

    conn = DriverManager.getConnection(jdbcUrl, user, pass);

    ps = conn.prepareStatement("SELECT * FROM course");
    rs = ps.executeQuery();

    while (rs.next()) {
%>
    <tr>
        <td><%= rs.getString("name") %></td>
        <td><%= rs.getString("student_id") %></td>
        <td><%= rs.getString("s_course") %></td>
        <td>
            <form action="delete.jsp" method="post" style="display:inline;">
                <input type="hidden" name="student_id"
                       value="<%= rs.getString("student_id") %>">
                <button type="submit" class="btn btn-delete"
                        onclick="return confirm('Are you sure you want to delete?')">
                    Delete
                </button>
            </form>

            <form action="update.jsp" method="get" style="display:inline;">
                <input type="hidden" name="student_id"
                       value="<%= rs.getString("student_id") %>">
                <button type="submit" class="btn btn-update">
                    Update
                </button>
            </form>
        </td>
    </tr>
<%
    }

} catch (Exception e) {
%>
</table>
<div class="error">
    DB ERROR: <%= e.getMessage() %>
</div>
<%
} finally {
    try { if (rs != null) rs.close(); } catch(Exception ignored){}
    try { if (ps != null) ps.close(); } catch(Exception ignored){}
    try { if (conn != null) conn.close(); } catch(Exception ignored){}
}
%>

</table>

<a href="enroll.html" class="back-link">Back to Courses</a>

</body>
</html>
