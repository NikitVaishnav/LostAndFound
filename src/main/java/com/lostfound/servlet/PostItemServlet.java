package com.lostfound.servlet;

import com.lostfound.dao.ItemDAO;
import com.lostfound.model.Item;
import com.lostfound.model.User;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class PostItemServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("loggedUser") == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }
        req.getRequestDispatcher("/post-item.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("loggedUser") == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        User user = (User) session.getAttribute("loggedUser");

        Item item = new Item();
        item.setTitle(req.getParameter("title").trim());
        item.setDescription(req.getParameter("description").trim());
        item.setCategory(req.getParameter("category"));
        item.setStatus(req.getParameter("status"));
        item.setLocation(req.getParameter("location").trim());
        item.setContactEmail(user.getEmail());
        item.setPostedBy(user.getId());

        ItemDAO dao = new ItemDAO();
        boolean success = dao.postItem(item);

        if (success) {
            resp.sendRedirect(req.getContextPath() + "/items?posted=true");
        } else {
            req.setAttribute("error", "Failed to post item. Try again.");
            req.getRequestDispatcher("/post-item.jsp").forward(req, resp);
        }
    }
}
