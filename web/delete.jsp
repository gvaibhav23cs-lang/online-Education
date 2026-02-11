<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
String studentId = request.getParameter("student_id");

Connection conn = null;
PreparedStatement ps = null;

if (studentId != null && !studentId.isEmpty()) {

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");

        String host = System.getenv("MYSQLHOST");
        String port = System.getenv("MYSQLPORT");
        String db   = System.getenv("MYSQLDATABASE");
        String user = System.getenv("MYSQLUSER");
        String pass = System.getenv("MYSQLPASSWORD");

        // Fallback (local testing)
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

        String sql = "DELETE FROM course WHERE student_id = ?";
        ps = conn.prepareStatement(sql);
        ps.setString(1, studentId);

        ps.executeUpdate();

        response.sendRedirect("table.jsp");

    } catch (Exception e) {
%>
        <h3 style="color:red;text-align:center;">
            DELETE ERROR: <%= e.getMessage() %>
        </h3>
<%
    } finally {
        try { if (ps != null) ps.close(); } catch(Exception ignored){}
        try { if (conn != null) conn.close(); } catch(Exception ignored){}
    }

} else {
%>
    <h3 style="color:red;text-align:center;">
        Invalid Student ID
    </h3>
<%
}
%>
