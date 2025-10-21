<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*" %>
<html>
<head>
<title>Modifier Client</title>
<link rel="stylesheet" href="css/style.css">
</head>
<body>
<%
String url = "jdbc:mysql://localhost:3306/gestion_clients";
String user = "root";
String password = "root_pwd";
int id = Integer.parseInt(request.getParameter("id"));
String nom = "", prenom = "";
int age = 0;
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection(url, user, password);
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        nom = request.getParameter("nom");
        prenom = request.getParameter("prenom");
        age = Integer.parseInt(request.getParameter("age"));
        PreparedStatement ps = con.prepareStatement(
            "UPDATE Client SET nom=?, prenom=?, age=? WHERE id=?");
        ps.setString(1, nom);
        ps.setString(2, prenom);
        ps.setInt(3, age);
        ps.setInt(4, id);
        int updated = ps.executeUpdate();
        if (updated > 0) {
            response.sendRedirect("index.jsp");
        } 
        ps.close();
    } else {
        PreparedStatement ps = con.prepareStatement("SELECT * FROM Client WHERE id=?");
        ps.setInt(1, id);
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            nom = rs.getString("nom");
            prenom = rs.getString("prenom");
            age = rs.getInt("age");
        }
        rs.close();
        ps.close();
    }
    con.close();
} catch (Exception e) {
    out.print("<div class='error'>Erreur : " + e.getMessage() + "</div>");
}
%>
<div class="container">
    <div class="header">
        Modifier Client
    </div>
    <div class="form-body">
        <form method="post">
            <div class="table">
                <label>Id Client :</label>
                <input type="text" value="<%= id %>" disabled style="background-color: #f0f0f0;">
            </div>
            <div class="table">
                <label>Nom Client :</label>
                <input type="text" name="nom" value="<%= nom %>" required>
            </div>
            <div class="table">
                <label>Prénom Client :</label>
                <input type="text" name="prenom" value="<%= prenom %>" required>
            </div>
            <div class="table">
                <label>Age :</label>
                <input type="number" name="age" value="<%= age %>" required>
            </div>
            <div class="sup-edit">
                <button type="submit" class="ajout">Mettre à jour</button>
            </div>
        </form>
    </div>
</div>
</body>
</html>




