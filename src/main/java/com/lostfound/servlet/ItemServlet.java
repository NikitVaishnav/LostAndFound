package com.lostfound.servlet;

import com.lostfound.dao.ItemDAO;
import com.lostfound.model.Item;
import com.lostfound.model.User;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

public class ItemServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // Auth check
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("loggedUser") == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        ItemDAO dao = new ItemDAO();
        String filter  = req.getParameter("filter");   // "lost" / "found" / null
        String keyword = req.getParameter("search");

        List<Item> items;
        if (keyword != null && !keyword.trim().isEmpty()) {
            items = dao.searchItems(keyword.trim());
        } else {
            items = dao.getAllItems(filter);
        }

        req.setAttribute("items", items);
        req.setAttribute("filter", filter);
        req.setAttribute("keyword", keyword);
        req.getRequestDispatcher("/dashboard.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // Mark item as claimed
        String idStr = req.getParameter("item_id");
        if (idStr != null) {
            ItemDAO dao = new ItemDAO();
            dao.markClaimed(Integer.parseInt(idStr));
        }
        resp.sendRedirect(req.getContextPath() + "/items");
    }
}
