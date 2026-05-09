<%@ page contentType="text/html;charset=UTF-8" %>
<%
    com.lostfound.model.User loggedUser =
        (com.lostfound.model.User) session.getAttribute("loggedUser");
    if (loggedUser == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Post Item — Lost &amp; Found</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<nav>
    <a class="nav-brand" href="items">Lost &amp; <span>Found</span></a>
    <div class="nav-links">
        <span class="nav-user">👋 <%= loggedUser.getName() %></span>
        <a href="items">← Back</a>
        <a href="logout">Sign out</a>
    </div>
</nav>

<div class="page-sm" style="margin-top:48px;">

    <div class="page-header" style="margin-bottom:20px; justify-content:flex-start;">
        <div>
            <h1 style="font-size:20px;">Post an Item</h1>
            <p style="font-size:14px; color:var(--muted); margin-top:2px;">
                Report something you lost or found on campus
            </p>
        </div>
    </div>

    <div class="card">
        <% if (request.getAttribute("error") != null) { %>
            <div class="alert alert-error"><%= request.getAttribute("error") %></div>
        <% } %>

        <form action="post-item" method="post">

            <!-- Lost or Found toggle -->
            <div class="form-group">
                <label>Type</label>
                <div style="display:flex; gap:10px; margin-top:2px;">
                    <label style="display:flex; align-items:center; gap:6px; font-size:14px; color:var(--text); cursor:pointer;">
                        <input type="radio" name="status" value="lost" checked
                               style="width:auto; accent-color:var(--lost);"> Lost
                    </label>
                    <label style="display:flex; align-items:center; gap:6px; font-size:14px; color:var(--text); cursor:pointer;">
                        <input type="radio" name="status" value="found"
                               style="width:auto; accent-color:var(--found);"> Found
                    </label>
                </div>
            </div>

            <div class="form-group">
                <label for="title">Item Name *</label>
                <input type="text" id="title" name="title"
                       placeholder="e.g. Blue Water Bottle" required maxlength="150">
            </div>

            <div class="form-group">
                <label for="category">Category</label>
                <select id="category" name="category">
                    <option value="Electronics">Electronics</option>
                    <option value="Stationery">Stationery</option>
                    <option value="ID Card">ID Card</option>
                    <option value="Keys">Keys</option>
                    <option value="Bag">Bag</option>
                    <option value="Clothing">Clothing</option>
                    <option value="Other" selected>Other</option>
                </select>
            </div>

            <div class="form-group">
                <label for="location">Location *</label>
                <input type="text" id="location" name="location"
                       placeholder="e.g. Library, Block B, Canteen" required maxlength="150">
            </div>

            <div class="form-group">
                <label for="description">Description</label>
                <textarea id="description" name="description"
                          placeholder="Describe the item — colour, brand, any identifying marks..."></textarea>
            </div>

            <div class="divider"></div>

            <div style="font-size:13px; color:var(--muted); margin-bottom:16px;">
                Your contact email (<strong><%= loggedUser.getEmail() %></strong>) will be visible so people can reach you.
            </div>

            <div style="display:flex; gap:10px;">
                <button type="submit" class="btn btn-primary">Post Item</button>
                <a href="items" class="btn btn-outline">Cancel</a>
            </div>
        </form>
    </div>
</div>

</body>
</html>
