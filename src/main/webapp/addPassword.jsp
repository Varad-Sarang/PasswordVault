<%@ page import="com.dao.PasswordDAO" %>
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
    <title>Add Password - PasswordVault</title>
    <link rel="stylesheet" href="app-style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
<div class="app-container">
    <header class="app-header">
        <h2><i class="fas fa-shield-alt"></i> PasswordVault</h2>
        <a href="dashboard.jsp" class="btn-back"><i class="fas fa-arrow-left"></i> Back</a>
    </header>

    <div class="profile-box">
        <div class="profile-icon"><i class="fas fa-plus-circle"></i></div>
        <h2>Add New Password</h2>

        <form method="post">
            <div class="input-group">
                <input type="text" name="website" placeholder="Website / App Name" required>
            </div>
            <div class="input-group">
                <input type="text" name="username" placeholder="Username / Email" required>
            </div>
            <div class="input-group" style="position:relative;">
                <input type="password" id="password" name="password" placeholder="Password" required>
                <i id="togglePass" class="fas fa-eye" style="position:absolute; right:20px; top:12px; cursor:pointer;"></i>
                <small id="strengthMsg" style="display:block;margin-top:5px;font-size:13px;"></small>
            </div>
            <div class="input-group">
                <select name="category" required>
                    <option value="">Select Category</option>
                    <option>Social</option>
                    <option>Banking</option>
                    <option>Work</option>
                    <option>Personal</option>
                </select>
            </div>
            <button class="btn-primary full"><i class="fas fa-lock"></i> Save Password</button>
        </form>

        <%
        if("POST".equalsIgnoreCase(request.getMethod())) {
            String website = request.getParameter("website");
            String username = request.getParameter("username");
            String password = request.getParameter("password");
            String category = request.getParameter("category");

            if(PasswordDAO.addPassword(uid, website, username, password, category)) {
                out.println("<div class='alert-success'>Password saved securely</div>");
            } else {
                out.println("<div class='alert-error'>Failed to save password</div>");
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
