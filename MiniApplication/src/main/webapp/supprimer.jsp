<%@ page import="java.sql.*" %>
<%
String idParam = request.getParameter("id");
if (idParam != null) {
    int id = Integer.parseInt(idParam);
    String url = "jdbc:mysql://localhost:3306/gestion_clients";
    String user = "root";
    String password = "root_pwd";
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection conn = DriverManager.getConnection(url, user, password);
    PreparedStatement ps = conn.prepareStatement("DELETE FROM Client WHERE id=?");
    ps.setInt(1, id);
    ps.executeUpdate();
    ps.close(); conn.close();
}
response.sendRedirect("index.jsp");
%>
