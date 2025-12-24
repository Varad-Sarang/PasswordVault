<%
if(session.getAttribute("userId") == null) {
    response.sendRedirect("login.jsp");
}
%>

<%@ include file="header.jsp" %>

<h3>Welcome, <%= session.getAttribute("username") %></h3>

<a href="addPassword.jsp">Add Password</a><br>
<a href="viewPasswords.jsp">View Passwords</a><br>
<a href="logout.jsp">Logout</a>

<%@ include file="footer.jsp" %>
