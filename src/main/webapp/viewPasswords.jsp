<%@ page import="java.sql.*" %>
<%@ page import="com.dao.PasswordDAO" %>
<%@ include file="header.jsp" %>

<table>
<tr>
    <th>Website</th>
    <th>Username</th>
    <th>Password</th>
    <th>Category</th>
    <th>Actions</th>
</tr>

<%
int uid = (int) session.getAttribute("userId");
ResultSet rs = PasswordDAO.getPasswords(uid);
while(rs.next()) {
%>
<tr>
    <td><%= rs.getString("website") %></td>
    <td><%= rs.getString("site_username") %></td>
    <td><%= rs.getString("site_password") %></td>
    <td><%= rs.getString("category") %></td>
    <td>
        <a href="editPassword.jsp?id=<%=rs.getInt("pid")%>">Edit</a> |
        <a href="deletePassword.jsp?id=<%=rs.getInt("pid")%>">Delete</a>
    </td>
</tr>
<% } %>

</table>

<%@ include file="footer.jsp" %>
