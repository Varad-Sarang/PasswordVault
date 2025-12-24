<%@ include file="header.jsp" %>

<form method="post">
    Username: <input type="text" name="username"><br>
    Password: <input type="password" name="password"><br>
    <input type="submit" value="Login">
</form>

<%
if(request.getMethod().equalsIgnoreCase("POST")) {
    String u = request.getParameter("username");
    String p = request.getParameter("password");

    int userId = com.dao.UserDAO.login(u, p);
    if(userId != -1) {
        session.setAttribute("userId", userId);
        session.setAttribute("username", u);
        response.sendRedirect("dashboard.jsp");
    } else {
        out.println("Invalid Login!");
    }
}
%>

<%@ include file="footer.jsp" %>
