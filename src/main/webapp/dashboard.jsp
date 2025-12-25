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
    <title>Dashboard - PasswordVault</title>
    <link rel="stylesheet" href="app-style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>

<div class="app-container">

    <header class="app-header">
        <h2><i class="fas fa-shield-alt"></i> PasswordVault</h2>
        <a href="logout.jsp" class="btn-logout">
            <i class="fas fa-sign-out-alt"></i> Logout
        </a>
    </header>

    <div class="app-content">
        <h1>Welcome, <span><%= session.getAttribute("username") %></span></h1>
       	<p class="subtitle secret-trigger">
    	Manage your passwords securely
		</p>


        <div class="card-grid">
            <a href="addPassword.jsp" class="app-card">
                <i class="fas fa-plus-circle"></i>
                <h3>Add Password</h3>
                <p>Store new credentials securely</p>
            </a>

            <a href="viewPasswords.jsp" class="app-card">
                <i class="fas fa-key"></i>
                <h3>View Passwords</h3>
                <p>Edit or delete saved passwords</p>
            </a>

            <a href="profile.jsp" class="app-card">
                <i class="fas fa-user-circle"></i>
                <h3>Profile</h3>
                <p>View account details</p>
            </a>
        </div>
    </div>

</div>
<script>
document.addEventListener("DOMContentLoaded", () => {

    let clickCount = 0;
    let resetTimer = null;

    const secret = document.querySelector(".secret-trigger");

    secret.addEventListener("click", () => {
        clickCount++;

        console.log("Secret clicks:", clickCount); // debug (optional)

        // reset timer properly
        clearTimeout(resetTimer);
        resetTimer = setTimeout(() => {
            clickCount = 0;
        }, 2000);

        if (clickCount === 5) {
            window.location.href = "cryptoGuide.jsp";
        }
    });

    // keyboard easter egg
    let keys = "";
    document.addEventListener("keydown", e => {
        keys += e.key.toLowerCase();

        if (keys.includes("vault")) {
            window.location.href = "cryptoGuide.jsp";
        }

        clearTimeout(resetTimer);
        resetTimer = setTimeout(() => keys = "", 2000);
    });

});
</script>


</body>
</html>
