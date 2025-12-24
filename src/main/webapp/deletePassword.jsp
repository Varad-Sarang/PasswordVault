<%@ page import="com.dao.PasswordDAO" %>
<%
int pid = Integer.parseInt(request.getParameter("id"));
PasswordDAO.deletePassword(pid);
response.sendRedirect("viewPasswords.jsp");
%>
