<!DOCTYPE html>
<html>
<head>
    <title>Register - PasswordVault</title>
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
            <h2>Create Account</h2>
            <p>Start managing your passwords securely</p>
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
                    <i class="fas fa-envelope"></i>
                </div>
                <input type="email" name="email" placeholder="Email Address" required>
            </div>
            
            <div class="input-wrapper">
                <div class="input-icon">
                    <i class="fas fa-lock"></i>
                </div>
                <input type="password" name="password" placeholder="Password" required>
            </div>
            
            <button type="submit" class="btn-primary">
                Create Account
                <i class="fas fa-arrow-right"></i>
            </button>
        </form>
        
        <div class="auth-divider">
            <span>or</span>
        </div>
        
        <div class="auth-footer">
            <p>Already have an account? <a href="login.jsp">Sign in</a></p>
        </div>

        <%
        if(request.getMethod().equalsIgnoreCase("POST")) {
            String u = request.getParameter("username");
            String e = request.getParameter("email");
            String p = request.getParameter("password");

            if(com.dao.UserDAO.register(u, e, p)) {
                out.println("<div class='alert-success'><i class='fas fa-check-circle'></i> Registration successful! <a href='login.jsp'>Sign in now</a></div>");
            } else {
                out.println("<div class='alert-error'><i class='fas fa-exclamation-circle'></i> Registration failed. Username or email may already exist.</div>");
            }
        }
        %>
    </div>
    
    <div class="auth-decoration">
        <div class="circle circle-1"></div>
        <div class="circle circle-2"></div>
        <div class="circle circle-3"></div>
    </div>
</div>

</body>
</html>