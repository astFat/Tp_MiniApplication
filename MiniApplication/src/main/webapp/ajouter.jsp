<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*" %>
<html>
<head>
<title>Ajouter un Client</title>
<link rel="stylesheet" href="css/style.css">
</head>
<body>
<%
String url = "jdbc:mysql://127.0.0.1:3306/gestion_clients";
String user = "root";
String password = "root_pwd";
if ("POST".equalsIgnoreCase(request.getMethod())) {
    String nom = request.getParameter("nom");
    String prenom = request.getParameter("prenom");
    int age = Integer.parseInt(request.getParameter("age"));
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(url, user, password);
        PreparedStatement ps = con.prepareStatement("INSERT INTO Client (nom, prenom, age) VALUES (?, ?, ?)");
        ps.setString(1, nom);
        ps.setString(2, prenom);
        ps.setInt(3, age);
        ps.executeUpdate();
        con.close();
        response.sendRedirect("index.jsp");
    } catch (Exception e) {
        out.print("<div class='error'>Erreur : " + e.getMessage() + "</div>");
    }
}
%>
<div class="container">
    <div class="header">
        Nouveau Client
    </div>
    <div class="form-body">
        <form method="post">
            <div class="table">
                <label>Id Client :</label>
                <input type="text" name="id" disabled style="background-color: #f0f0f0;">
            </div>
            <div class="table">
                <label>Nom Client :</label>
                <input type="text" name="nom" required>
            </div>
            <div class="table">
                <label>Prénom Client :</label>
                <input type="text" name="prenom" required>
            </div>
            <div class="table">
                <label>Age :</label>
                <input type="number" name="age" required>
            </div>
            <div class="sup-edit">
                <button type="submit" class="ajout">Ajouter</button>
            </div>
        </form>
    </div>
</div>
</body>
</html>


