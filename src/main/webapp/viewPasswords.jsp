<%@ page import="java.sql.*, com.dao.PasswordDAO, com.util.PasswordUtil" %>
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
    <title>View Passwords - PasswordVault</title>
    <link rel="stylesheet" href="app-style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .password-wrapper { position: relative; display: inline-block; }
        .password-wrapper i { position: absolute; right: 10px; top: 50%; transform: translateY(-50%); cursor: pointer; color: #667eea; }
    </style>
</head>
<body>
<div class="app-container">
    <header class="app-header">
        <h2><i class="fas fa-shield-alt"></i> PasswordVault</h2>
        <a href="dashboard.jsp" class="btn-back"><i class="fas fa-arrow-left"></i> Back</a>
    </header>
    
    <input type="text" id="searchInput" placeholder="Search by website or category"
       style="margin-bottom:15px;width:250px;padding:8px;">
       
       <form method="get">
    <select name="sort" onchange="this.form.submit()">
        <option value="website">Sort by Website</option>
        <option value="category">Sort by Category</option>
    </select>
</form>
       
    

    <div class="table-box">
        <h2><i class="fas fa-key"></i> Saved Passwords</h2>
        <table>
            <tr>
                <th>Website</th>
                <th>Username</th>
                <th>Category</th>
                <th>Password</th>
                <th>Actions</th>
            </tr>
            
            <%
            
            String sort = request.getParameter("sort");
            if (sort == null || sort.isEmpty()) {
                sort = "website";
            }
            
            ResultSet rs = PasswordDAO.getPasswords(uid, sort);

            int rowId = 0;
            while(rs.next()) {
                rowId++;
                String decrypted = PasswordUtil.decryptPassword(rs.getString("site_password"));
            %>
            <tr>
                <td><%= rs.getString("website") %></td>
                <td><%= rs.getString("site_username") %></td>
                <td><%= rs.getString("category") %></td>
                <td>
                    <div class="password-wrapper">
                        <input type="password" value="<%= decrypted %>" id="pwd<%= rowId %>" readonly>
                        <i class="fas fa-eye toggle-pass" data-target="pwd<%= rowId %>"></i>
                    </div>
                </td>
                <td class="actions">
                    <a href="editPassword.jsp?pid=<%= rs.getInt("pid") %>"><i class="fas fa-edit"></i></a>
                    <a href="deletePassword.jsp?pid=<%= rs.getInt("pid") %>" onclick="return confirm('Delete this password?')"><i class="fas fa-trash"></i></a>
                </td>
            </tr>
            <%
            }
            %>
        </table>
    </div>
</div>

<script>
document.querySelectorAll('.toggle-pass').forEach(icon => {
    icon.addEventListener('click', () => {
        const targetId = icon.dataset.target;
        const pwdField = document.getElementById(targetId);
        if(pwdField.type === 'password') {
            pwdField.type = 'text';
            icon.classList.replace('fa-eye', 'fa-eye-slash');
        } else {
            pwdField.type = 'password';
            icon.classList.replace('fa-eye-slash', 'fa-eye');
        }
    });
});

document.getElementById("searchInput").addEventListener("keyup", function () {
    const filter = this.value.toLowerCase();
    const rows = document.querySelectorAll("table tr:not(:first-child)");

    rows.forEach(row => {
        const website = row.cells[0].textContent.toLowerCase();
        const category = row.cells[2].textContent.toLowerCase();
        row.style.display =
            website.includes(filter) || category.includes(filter)
            ? "" : "none";
    });
});


</script>
</body>
</html>
