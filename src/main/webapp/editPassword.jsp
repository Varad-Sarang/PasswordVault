<%@ page import="java.sql.*" %>
<%@ page import="com.dao.PasswordDAO" %>
<%@ page import="java.sql.*" %>
<%
Integer uid = (Integer) session.getAttribute("userId");
if (uid == null) {
    response.sendRedirect("login.jsp");
    return;
}

String pidStr = request.getParameter("pid");
if (pidStr == null) {
    response.sendRedirect("viewPasswords.jsp");
    return;
}

int pid = Integer.parseInt(pidStr);
ResultSet rs = com.dao.PasswordDAO.getPasswordById(pid);
if (!rs.next()) {
    response.sendRedirect("viewPasswords.jsp");
    return;
}

String website = rs.getString("website");
String siteUser = rs.getString("site_username");
String category = rs.getString("category");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Password</title>
    <link rel="stylesheet" href="app-style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>

<div class="app-container">

    <header class="app-header">
        <h2><i class="fas fa-shield-alt"></i> PasswordVault</h2>
        <a href="viewPasswords.jsp" class="btn-back"><i class="fas fa-arrow-left"></i> Back</a>
    </header>

    <div class="profile-box">
        <div class="profile-icon"><i class="fas fa-edit"></i></div>
        <h2>Edit Password</h2>

        <form method="post">
            <div class="input-group">
                <input type="text" name="site" placeholder="Website / App Name" value="<%=website%>" required>
            </div>
            <div class="input-group">
                <input type="text" name="login" placeholder="Username / Email" value="<%=siteUser%>" required>
            </div>
            <div class="input-group">
                <input type="password" id="password" name="password" placeholder="New Password">
                <i id="togglePass" class="fas fa-eye" style="position:absolute; right:20px; top:12px; cursor:pointer;"></i>
                <small id="strengthMsg" style="display:block;margin-top:5px;font-size:13px;"></small>
            </div>
            <button class="btn-primary full"><i class="fas fa-lock"></i> Update Password</button>
        </form>

        <%
        if ("POST".equalsIgnoreCase(request.getMethod())) {
            String site = request.getParameter("site");
            String login = request.getParameter("login");
            String pass = request.getParameter("password");

            if (com.dao.PasswordDAO.updatePassword(pid, site, login, pass, category)) {
                out.println("<div class='alert-success'>Password updated successfully</div>");
            } else {
                out.println("<div class='alert-error'>Failed to update password</div>");
            }
        }
        %>
    </div>

</div>

<script src="js/password-utils.js"></script>

<script>
document.addEventListener("DOMContentLoaded", function () {
    togglePassword("togglePass", "password");
    checkStrength("password", "strengthMsg");
});
</script>


</body>
</html>
