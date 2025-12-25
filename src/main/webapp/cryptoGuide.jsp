<%@ page contentType="text/html;charset=UTF-8" %>
<%
/* OPTIONAL: protect this page */
if (session.getAttribute("userId") == null) {
    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<title>🔐 Crypto Internals – PasswordVault</title>
<style>
body {
    font-family: Arial, sans-serif;
    background: #0f172a;
    color: #e5e7eb;
    padding: 40px;
}
h1, h2, a {
    color: #38bdf8;
}
.section {
    background: #020617;
    padding: 25px;
    border-radius: 12px;
    margin-bottom: 30px;
}
.code {
    background: #020617;
    border-left: 4px solid #38bdf8;
    padding: 15px;
    font-family: monospace;
    color: #a5f3fc;
}
.visual {
    display: flex;
    gap: 20px;
    margin-top: 20px;
}
.block {
    flex: 1;
    padding: 20px;
    border-radius: 10px;
    text-align: center;
}
.good {
    background: #022c22;
    border: 2px solid #22c55e;
}
.bad {
    background: #3f1d1d;
    border: 2px solid #ef4444;
}
.arrow {
    font-size: 28px;
    margin: 10px 0;
}
.footer {
    opacity: 0.7;
    font-size: 13px;
    margin-top: 40px;
}
</style>
</head>
<body>

<h1>🔐 PasswordVault – Crypto Internals</h1>

<div class="section">
<h2>1️⃣ What PasswordUtil Does</h2>

<p>
<code>PasswordUtil</code> is responsible for transforming user passwords before
they are stored in the database.
</p>

<div class="code">
Password → Encryption → Database
</div>

<p>
This ensures raw passwords are <b>never stored directly</b>.
</p>
</div>

---

<div class="section">
<h2>2️⃣ ECB Mode (WHY IT IS DANGEROUS)</h2>

<p>
ECB (Electronic Code Book) encrypts <b>each block independently</b>.
</p>

<div class="visual">
<div class="bad block">
<h3>🔴 ECB Mode</h3>
<p>SAME input block</p>
<div class="arrow">⬇</div>
<p>SAME encrypted block</p>
<div class="arrow">⬇</div>
<p><b>Patterns leak</b></p>
</div>

<div class="good block">
<h3>🟢 Secure Modes (CBC / GCM)</h3>
<p>SAME input block</p>
<div class="arrow">⬇</div>
<p>Different encrypted output</p>
<div class="arrow">⬇</div>
<p><b>No patterns</b></p>
</div>
</div>

</div>

---

<div class="section">
<h2>3️⃣ VISUAL ECB WEAKNESS (PATTERN LEAK)</h2>

<div class="visual">
<div class="bad block">
<p>AAAA</p>
<p>AAAA</p>
<p>AAAA</p>
<p>AAAA</p>
<hr>
<p>🔓 Same ciphertext blocks</p>
</div>

<div class="bad block">
<p>🔲 🔲 🔲 🔲</p>
<p>🔲 🔲 🔲 🔲</p>
<p>🔲 🔲 🔲 🔲</p>
<p>🔲 🔲 🔲 🔲</p>
</div>
</div>

<p>
Attackers can detect patterns even without decrypting the data.
</p>
</div>

---

<div class="section">
<h2>4️⃣ Correct Approach for Passwords</h2>

<div class="visual">
<div class="good block">
<h3>✔ PASSWORDS</h3>
<p>Hash only</p>
<p>bcrypt / Argon2</p>
</div>

<div class="bad block">
<h3>❌ PASSWORDS</h3>
<p>Encryption (reversible)</p>
<p>ECB / AES raw</p>
</div>
</div>

</div>

---

<div class="section">
<h2>5️⃣ Why PasswordVault Uses Encryption (Educational)</h2>

<p>
This project intentionally allows <b>password visibility</b> for learning purposes
(password manager behavior).
</p>

<p>
In production systems:
</p>

<ul>
<li>✔ Login passwords → HASH ONLY</li>
<li>✔ Stored site passwords → ENCRYPT (AES-GCM)</li>
</ul>
</div>
<a href="dashboard.jsp" class="section">
        Back
</a>
<br>
<br>
<br>


---

<div class="footer">
🔒 This page is intentionally hidden.  
Educational use only.
</div>

</body>
</html>
