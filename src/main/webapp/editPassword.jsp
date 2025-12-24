<%@ page import="java.sql.*" %>
<%@ page import="com.dao.PasswordDAO" %>
<%@ include file="header.jsp" %>

<%
int pid = Integer.parseInt(request.getParameter("id"));
ResultSet rs = PasswordDAO.getPasswordById(pid);
rs.next();
%>

<form method="post">
    Website: <input type="text" name="website" value="<%=rs.getString("website")%>">
    Username: <input type="text" name="siteuser" value="<%=rs.getString("site_username")%>">
    Password: <input type="password" name="sitepass" value="<%=rs.getString("site_password")%>">
    Category: <input type="text" name="category" value="<%=rs.getString("category")%>">
    <input type="submit" value="Update">
</form>

<%
if(request.getMethod().equalsIgnoreCase("POST")) {
    PasswordDAO.updatePassword(
        pid,
        request.getParameter("website"),
        request.getParameter("siteuser"),
        request.getParameter("sitepass"),
        request.getParameter("category")
    );
    response.sendRedirect("viewPasswords.jsp");
}
%>

<%@ include file="footer.jsp" %>
