<%@ page import="com.dao.PasswordDAO" %>
<%@ include file="header.jsp" %>

<form method="post">
    Website:
    <input type="text" name="website" required>

    Username:
    <input type="text" name="siteuser" required>

    Password:
    <input type="password" name="sitepass" required>

    Category:
    <input type="text" name="category">

    <input type="submit" value="Save">
</form>

<%
if(request.getMethod().equalsIgnoreCase("POST")) {
    int uid = (int) session.getAttribute("userId");

    boolean status = PasswordDAO.addPassword(
        uid,
        request.getParameter("website"),
        request.getParameter("siteuser"),
        request.getParameter("sitepass"),
        request.getParameter("category")
    );

    out.println(status ? "Saved Successfully!" : "Error!");
}
%>

<%@ include file="footer.jsp" %>
