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
    <title>Profile - PasswordVault</title>
    <link rel="stylesheet" href="app-style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>

<div class="app-container">

    <header class="app-header">
        <h2><i class="fas fa-shield-alt"></i> PasswordVault</h2>
        <a href="dashboard.jsp" class="btn-back">
            <i class="fas fa-arrow-left"></i> Back
        </a>
    </header>

    <div class="profile-box">
        <div class="profile-icon">
            <i class="fas fa-user-lock"></i>
        </div>

        <h2>Your Profile</h2>

        <div class="profile-row">
            <span>Username</span>
            <strong><%= session.getAttribute("username") %></strong>
        </div>

        <div class="profile-row">
            <span>User ID</span>
            <strong><%= uid %></strong>
        </div>
    </div>

</div>

</body>
</html>
