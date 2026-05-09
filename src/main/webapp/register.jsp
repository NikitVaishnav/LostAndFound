<%@ page contentType="text/html;charset=UTF-8" %>
<%
    if (session.getAttribute("loggedUser") != null) {
        response.sendRedirect(request.getContextPath() + "/items");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Register — Lost & Found</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<div class="page-sm">
    <div style="text-align:center; margin-bottom:28px;">
        <div style="font-size:26px; font-weight:700; letter-spacing:-.5px;">
            Lost &amp; <span style="color:var(--accent)">Found</span>
        </div>
        <div style="font-size:13px; color:var(--muted); margin-top:4px;">College Portal</div>
    </div>

    <div class="card">
        <div class="auth-title">Create account</div>
        <div class="auth-sub">Register with your college credentials</div>

        <% if (request.getAttribute("error") != null) { %>
            <div class="alert alert-error"><%= request.getAttribute("error") %></div>
        <% } %>

        <form action="register" method="post">
            <div class="form-group">
                <label for="name">Full Name</label>
                <input type="text" id="name" name="name" placeholder="Rahul Sharma" required>
            </div>
            <div class="form-group">
                <label for="roll_no">Roll Number</label>
                <input type="text" id="roll_no" name="roll_no" placeholder="CS2021001" required>
            </div>
            <div class="form-group">
                <label for="email">College Email</label>
                <input type="email" id="email" name="email" placeholder="you@college.edu" required>
            </div>
            <div class="form-group">
                <label for="password">Password</label>
                <input type="password" id="password" name="password" placeholder="Min. 6 characters" minlength="6" required>
            </div>
            <button type="submit" class="btn btn-primary btn-full">Create account</button>
        </form>
    </div>

    <div class="auth-footer">
        Already have an account? <a href="login.jsp">Sign in</a>
    </div>
</div>

</body>
</html>
