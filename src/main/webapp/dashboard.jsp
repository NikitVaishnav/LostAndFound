<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.lostfound.model.*,com.lostfound.dao.*,java.util.*" %>
<%
    com.lostfound.model.User loggedUser =
        (com.lostfound.model.User) session.getAttribute("loggedUser");
    if (loggedUser == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
    List<com.lostfound.model.Item> items =
        (List<com.lostfound.model.Item>) request.getAttribute("items");
    String filter  = (String) request.getAttribute("filter");
    String keyword = (String) request.getAttribute("keyword");
    String posted  = request.getParameter("posted");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Dashboard — Lost &amp; Found</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<!-- Navigation -->
<nav>
    <a class="nav-brand" href="items">Lost &amp; <span>Found</span></a>
    <div class="nav-links">
        <span class="nav-user">👋 <%= loggedUser.getName() %></span>
        <a href="post-item">+ Post Item</a>
        <a href="logout">Sign out</a>
    </div>
</nav>

<div class="page">

    <% if (posted != null) { %>
        <div class="alert alert-success">✓ Item posted successfully!</div>
    <% } %>

    <!-- Page header -->
    <div class="page-header">
        <div>
            <h1>Lost &amp; Found Board</h1>
            <p>Browse all reported items from your campus</p>
        </div>
        <a href="post-item" class="btn btn-primary">+ Post Item</a>
    </div>

    <!-- Toolbar: filters + search -->
    <div class="toolbar">
        <div class="filter-tabs">
            <a href="items" class="filter-tab <%= (filter == null && keyword == null) ? "active" : "" %>">All</a>
            <a href="items?filter=lost" class="filter-tab <%= "lost".equals(filter) ? "active" : "" %>">Lost</a>
            <a href="items?filter=found" class="filter-tab <%= "found".equals(filter) ? "active" : "" %>">Found</a>
        </div>
        <div class="toolbar-right">
            <form action="items" method="get" class="search-box">
                <input type="text" name="search"
                       placeholder="Search items..."
                       value="<%= keyword != null ? keyword : "" %>">
                <button type="submit">🔍</button>
            </form>
        </div>
    </div>

    <!-- Items list -->
    <div class="items-grid">
    <% if (items == null || items.isEmpty()) { %>
        <div class="empty">
            <div class="empty-icon">📭</div>
            <h3>No items found</h3>
            <p>Be the first to post a lost or found item.</p>
        </div>
    <% } else { %>
        <% for (com.lostfound.model.Item item : items) { %>
        <div class="item-card <%= item.isClaimed() ? "claimed" : "" %>">
            <div style="padding-top:2px;">
                <% if (item.isClaimed()) { %>
                    <span class="item-badge badge-claimed">Claimed</span>
                <% } else if ("lost".equals(item.getStatus())) { %>
                    <span class="item-badge badge-lost">Lost</span>
                <% } else { %>
                    <span class="item-badge badge-found">Found</span>
                <% } %>
            </div>
            <div class="item-body">
                <div class="item-title"><%= item.getTitle() %></div>
                <div class="item-desc"><%= item.getDescription() != null ? item.getDescription() : "" %></div>
                <div class="item-meta">
                    <span>📍 <%= item.getLocation() %></span>
                    <span>🏷️ <%= item.getCategory() %></span>
                    <span>✉️ <%= item.getContactEmail() %></span>
                </div>
            </div>
            <div class="item-actions">
                <% if (!item.isClaimed() && item.getPostedBy() == loggedUser.getId()) { %>
                <form action="items" method="post"
                      onsubmit="return confirm('Mark this item as claimed?')">
                    <input type="hidden" name="item_id" value="<%= item.getId() %>">
                    <button type="submit" class="btn btn-outline btn-sm">✓ Claimed</button>
                </form>
                <% } %>
            </div>
        </div>
        <% } %>
    <% } %>
    </div>

</div>
</body>
</html>
