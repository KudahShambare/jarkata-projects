<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Students</title>
</head>
<body>

<h2>Students List</h2>

<a href="addStudent.jsp">Add Student</a>

<table border="1" cellpadding="5">
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Email</th>
        <th>Course</th>
        <th>Actions</th>
    </tr>

<%
Connection conn = DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/your_db_name", "root", ""
);
Statement stmt = conn.createStatement();
ResultSet rs = stmt.executeQuery("SELECT * FROM students");

while(rs.next()){
%>
<tr>
    <td><%= rs.getInt("id") %></td>
    <td><%= rs.getString("name") %></td>
    <td><%= rs.getString("email") %></td>
    <td><%= rs.getString("course") %></td>
    <td>
        <a href="editStudent.jsp?id=<%= rs.getInt("id") %>">Edit</a> |
        <a href="deleteStudent.jsp?id=<%= rs.getInt("id") %>">Delete</a>
    </td>
</tr>
<%
}
conn.close();
%>

</table>s

</body>
</html>
