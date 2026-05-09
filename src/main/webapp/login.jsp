<%@ page contentType="text/html;charset=UTF-8" %>
<%
    if (session.getAttribute("loggedUser") != null) {
        response.sendRedirect(request.getContextPath() + "/items");
        return;
    }
    String registered = request.getParameter("registered");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Login — Lost & Found</title>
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
        <div class="auth-title">Sign in</div>
        <div class="auth-sub">Use your college email to continue</div>

        <% if (registered != null) { %>
            <div class="alert alert-success">✓ Registration successful! Please login.</div>
        <% } %>
        <% if (request.getAttribute("error") != null) { %>
            <div class="alert alert-error"><%= request.getAttribute("error") %></div>
        <% } %>

        <form action="login" method="post">
            <div class="form-group">
                <label for="email">Email</label>
                <input type="email" id="email" name="email" placeholder="you@college.edu" required>
            </div>
            <div class="form-group">
                <label for="password">Password</label>
                <input type="password" id="password" name="password" placeholder="••••••••" required>
            </div>
            <button type="submit" class="btn btn-primary btn-full">Sign in</button>
        </form>
    </div>

    <div class="auth-footer">
        New here? <a href="register.jsp">Create an account</a>
    </div>
</div>

</body>
</html>
