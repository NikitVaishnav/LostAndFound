package com.lostfound.dao;

import com.lostfound.model.Item;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ItemDAO {

    // Insert a new item
    public boolean postItem(Item item) {
        String sql = "INSERT INTO items (title, description, category, status, location, contact_email, posted_by) VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, item.getTitle());
            ps.setString(2, item.getDescription());
            ps.setString(3, item.getCategory());
            ps.setString(4, item.getStatus());
            ps.setString(5, item.getLocation());
            ps.setString(6, item.getContactEmail());
            ps.setInt(7, item.getPostedBy());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // Get all items (optionally filter by status: "lost" / "found")
    public List<Item> getAllItems(String statusFilter) {
        List<Item> items = new ArrayList<>();
        String sql = "SELECT * FROM items";
        if (statusFilter != null && !statusFilter.isEmpty()) {
            sql += " WHERE status = ?";
        }
        sql += " ORDER BY posted_at DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            if (statusFilter != null && !statusFilter.isEmpty()) {
                ps.setString(1, statusFilter);
            }
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                items.add(mapRow(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return items;
    }

    // Search items by keyword
    public List<Item> searchItems(String keyword) {
        List<Item> items = new ArrayList<>();
        String sql = "SELECT * FROM items WHERE title LIKE ? OR description LIKE ? OR location LIKE ? ORDER BY posted_at DESC";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            String kw = "%" + keyword + "%";
            ps.setString(1, kw);
            ps.setString(2, kw);
            ps.setString(3, kw);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                items.add(mapRow(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return items;
    }

    // Mark item as claimed
    public boolean markClaimed(int itemId) {
        String sql = "UPDATE items SET is_claimed = TRUE WHERE id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, itemId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // Map ResultSet row to Item object
    private Item mapRow(ResultSet rs) throws SQLException {
        Item item = new Item();
        item.setId(rs.getInt("id"));
        item.setTitle(rs.getString("title"));
        item.setDescription(rs.getString("description"));
        item.setCategory(rs.getString("category"));
        item.setStatus(rs.getString("status"));
        item.setLocation(rs.getString("location"));
        item.setContactEmail(rs.getString("contact_email"));
        item.setPostedBy(rs.getInt("posted_by"));
        item.setPostedAt(rs.getTimestamp("posted_at"));
        item.setClaimed(rs.getBoolean("is_claimed"));
        return item;
    }
}
