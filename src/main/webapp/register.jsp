<%@ include file="header.jsp" %>

<form method="post">
    Username: <input type="text" name="username"><br>
    Email: <input type="email" name="email"><br>
    Password: <input type="password" name="password"><br>
    <input type="submit" value="Register">
</form>

<%
if(request.getMethod().equalsIgnoreCase("POST")) {
    String u = request.getParameter("username");
    String e = request.getParameter("email");
    String p = request.getParameter("password");

    if(com.dao.UserDAO.register(u, e, p)) {
        out.println("Registration Successful!");
    } else {
        out.println("Registration Failed!");
    }
}
%>

<%@ include file="footer.jsp" %>
