<%
Integer uid = (Integer) session.getAttribute("userId");
if (uid == null) {
    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>Change Password</title>
    <link rel="stylesheet" href="app-style.css">
</head>
<body>

<div class="app-container">

<header class="app-header">
    <h2>Change Password</h2>
    <a href="profile.jsp" class="btn-back">Back</a>
</header>

<div class="profile-box">
    <form method="post">
        <input type="password" name="oldPass" placeholder="Current Password" required>
        <input type="password" name="newPass" placeholder="New Password" required>
        <input type="password" name="confirmPass" placeholder="Confirm Password" required>

        <button class="btn-primary full">Update</button>
    </form>

    <%
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String oldPass = request.getParameter("oldPass");
        String newPass = request.getParameter("newPass");
        String confirm = request.getParameter("confirmPass");

        if (!newPass.equals(confirm)) {
            out.println("<div class='alert-error'>Passwords do not match</div>");
        } else if (com.dao.UserDAO.changePassword(uid, oldPass, newPass)) {
            out.println("<div class='alert-success'>Password updated</div>");
        } else {
            out.println("<div class='alert-error'>Incorrect current password</div>");
        }
    }
    %>
</div>

</div>
</body>
</html>
