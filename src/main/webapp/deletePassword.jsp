<%
Integer uid = (Integer) session.getAttribute("userId");
if (uid == null) {
    response.sendRedirect("login.jsp");
    return;
}

String pidStr = request.getParameter("pid");
if (pidStr != null) {
    int pid = Integer.parseInt(pidStr);
    com.dao.PasswordDAO.deletePassword(pid);
}
response.sendRedirect("viewPasswords.jsp");
%>
