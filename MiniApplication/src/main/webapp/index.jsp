<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*" %>
<html>
<head>
<link rel="stylesheet" href="css/style.css">
<title>Liste des Clients</title>
</head>
<body>

<div class="container-index">
    <div class="header">
        Liste des Clients
    </div>
    <div class="recherche-menu">
        <form method="get" class="search-form">
            <label>Client :</label>
            <input type="text" name="nom" 
                   value="<%= request.getParameter("nom") != null ? request.getParameter("nom") : "" %>">
            <button type="submit" class="btn btn-chercher">Chercher</button>
            <a href="ajouter.jsp" class="btn btn-nouveau">Nouveau Client</a>
        </form>
    </div>
    <div class="table-container-index">
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Nom</th>
                    <th>Prenom</th>
                    <th>Age</th>
                </tr>
            </thead>
            <tbody>
            <%
            String url = "jdbc:mysql://127.0.0.1:3306/gestion_clients";
            String user = "root";
            String password = "root_pwd";
            String searchNom = request.getParameter("nom");
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection(url, user, password);
                String sql = "SELECT * FROM Client WHERE nom LIKE ? ORDER BY id";
                PreparedStatement ps = con.prepareStatement(sql);
                ps.setString(1, "%" + (searchNom != null ? searchNom : "") + "%");
                ResultSet rs = ps.executeQuery();
                if (rs.next()) {
                    do {
                        int id = rs.getInt("id");
                        String nom = rs.getString("nom");
                        String prenom = rs.getString("prenom");
                        int age = rs.getInt("age");
            %>
                <tr>
                    <td><%= id %></td>
                    <td><%= nom %></td>
                    <td><%= prenom %></td>
                    <td><%= age %></td>
                    <td>
                        <a href="modifier.jsp?id=<%= id %>" class="btn btn-editer">Éditer</a>
                        <a href="supprimer.jsp?id=<%= id %>" class="btn btn-supprimer"
                           onclick="return confirm('Voulez-vous vraiment supprimer ce client ?');">Supprimer</a>
                    </td>
                </tr>
            <%
                    } while (rs.next());
                } else {
            %>
                <tr>
                    <td colspan="5" class="error">Aucun client trouve!</td>
                </tr>
            <% }
                rs.close();
                ps.close();
                con.close();

            } catch (Exception e) {
            %>
                <tr>
                    <td colspan="5" class="error">
                        Erreur : <%= e.getMessage() %>
                    </td>
                </tr>
            <%
            }
            %>
            </tbody>
        </table>
    </div>
</div>
</body>
</html>



