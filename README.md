# 🎒 Lost & Found College Portal

A minimal JSP + MySQL web application for managing lost and found items on a college campus.

---

## 📁 Project Structure

```
LostAndFound/
├── pom.xml
├── sql/
│   └── schema.sql                        ← Run this first in MySQL
└── src/main/
    ├── java/com/lostfound/
    │   ├── dao/
    │   │   ├── DBConnection.java          ← Database connection
    │   │   ├── UserDAO.java               ← User DB operations
    │   │   └── ItemDAO.java               ← Item DB operations
    │   ├── model/
    │   │   ├── User.java
    │   │   └── Item.java
    │   └── servlet/
    │       ├── LoginServlet.java
    │       ├── RegisterServlet.java
    │       ├── ItemServlet.java
    │       ├── PostItemServlet.java
    │       └── LogoutServlet.java
    └── webapp/
        ├── WEB-INF/
        │   └── web.xml
        ├── css/
        │   └── style.css
        ├── index.jsp                      ← Redirects to login/dashboard
        ├── login.jsp
        ├── register.jsp
        ├── dashboard.jsp                  ← Main board (all items)
        └── post-item.jsp                  ← Post lost/found item
```

---

## ⚙️ Setup Instructions

### Step 1 — Prerequisites
- IntelliJ IDEA (Community or Ultimate)
- Apache Tomcat 9.x → https://tomcat.apache.org/download-90.cgi
- MySQL 8.x
- JDK 11 or later
- Maven (bundled with IntelliJ)

---

### Step 2 — Database Setup

Open **MySQL Workbench** (or any MySQL client) and run:

```sql
-- (file is at sql/schema.sql)
CREATE DATABASE lost_found_db;
USE lost_found_db;
-- then run the rest of schema.sql
```

---

### Step 3 — Configure DB Password

Open `src/main/java/com/lostfound/dao/DBConnection.java` and update:

```java
private static final String USER     = "root";
private static final String PASSWORD = "your_mysql_password";
```

---

### Step 4 — Open in IntelliJ

1. Open IntelliJ → **File → Open** → select the `LostAndFound` folder
2. IntelliJ will detect it as a Maven project — click **Load Maven Project**
3. Wait for dependencies to download (MySQL connector, Servlet API, etc.)

---

### Step 5 — Configure Tomcat in IntelliJ

1. Go to **Run → Edit Configurations**
2. Click **+** → **Tomcat Server → Local**
3. Click **Configure** next to Application Server → point to your Tomcat folder
4. Go to the **Deployment** tab → click **+** → **Artifact** → select `LostAndFound:war exploded`
5. Set **Application context** to `/LostAndFound`
6. Click **OK**

---

### Step 6 — Run

Click the green **▶ Run** button in IntelliJ.

Open your browser and go to:
```
http://localhost:8080/LostAndFound
```

---

## ✨ Features

| Feature | Description |
|---|---|
| Register | Sign up with name, roll number, email & password |
| Login / Logout | Session-based authentication |
| Dashboard | View all lost & found items |
| Filter | Filter by Lost / Found |
| Search | Search items by title, description, or location |
| Post Item | Report a lost or found item with category & location |
| Mark Claimed | Item poster can mark their item as claimed |

---

## 🧪 Test Credentials (from sample data)

| Email | Password |
|---|---|
| admin@college.edu | admin123 |
| rahul@college.edu | pass123 |
| priya@college.edu | pass123 |

---

## 🗺️ URL Mapping

| URL | Action |
|---|---|
| `/LostAndFound/` | Redirects to login or dashboard |
| `/LostAndFound/login.jsp` | Login page |
| `/LostAndFound/register.jsp` | Register page |
| `/LostAndFound/items` | Dashboard (GET) / Mark claimed (POST) |
| `/LostAndFound/post-item` | Post form (GET) / Submit item (POST) |
| `/LostAndFound/logout` | Logs out and redirects to login |

---

## 📝 Notes

- Passwords are stored as plain text for simplicity (mini project scope).  
  For production, use `BCrypt` or `SHA-256` hashing.
- No image upload — kept minimal intentionally.
- All pages are protected; unauthenticated users are redirected to login.
