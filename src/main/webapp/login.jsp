<%@ page import="com.dao.UserDAO" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login - PasswordVault</title>
    <link rel="stylesheet" href="auth-style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>

<div class="auth-container">
    <div class="auth-box">
        <div class="auth-brand">
            <i class="fas fa-shield-alt"></i>
            <h1>PasswordVault</h1>
        </div>
        
        <div class="auth-header">
            <h2>Welcome Back</h2>
            <p>Sign in to access your secure vault</p>
        </div>
        
        <form method="post" class="auth-form">
            <div class="input-wrapper">
                <div class="input-icon">
                    <i class="fas fa-user"></i>
                </div>
                <input type="text" name="username" placeholder="Username" required>
            </div>
            
            <div class="input-wrapper">
                <div class="input-icon">
                    <i class="fas fa-lock"></i>
                </div>
                <input type="password" name="password" placeholder="Password" required>
            </div>
            
            <button type="submit" class="btn-primary">
                Sign In
                <i class="fas fa-arrow-right"></i>
            </button>
        </form>
        
        <div class="auth-divider">
            <span>or</span>
        </div>
        
        <div class="auth-footer">
            <p>Don't have an account? <a href="register.jsp">Create one</a></p>
        </div>

        <%
        if(request.getMethod().equalsIgnoreCase("POST")) {
            String username = request.getParameter("username");
            String password = request.getParameter("password");

            int userId = UserDAO.login(username, password); // returns ID or -1
            if(userId != -1) {
                session.setAttribute("userId", userId);
                session.setAttribute("username", username);
                response.sendRedirect("dashboard.jsp");
            } else {
        %>
                <div class="alert-error">
                    <i class="fas fa-exclamation-circle"></i> Invalid username or password
                </div>
        <%
            }
        }
        %>
    </div>
</div>

</body>
</html>
