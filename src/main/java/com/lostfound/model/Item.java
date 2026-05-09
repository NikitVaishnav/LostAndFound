package com.lostfound.model;

import java.sql.Timestamp;

public class Item {
    private int id;
    private String title;
    private String description;
    private String category;
    private String status;       // "lost" or "found"
    private String location;
    private String contactEmail;
    private int postedBy;
    private Timestamp postedAt;
    private boolean isClaimed;

    public Item() {}

    // Getters & Setters
    public int getId()               { return id; }
    public void setId(int id)        { this.id = id; }

    public String getTitle()                  { return title; }
    public void setTitle(String title)        { this.title = title; }

    public String getDescription()                    { return description; }
    public void setDescription(String description)    { this.description = description; }

    public String getCategory()                   { return category; }
    public void setCategory(String category)      { this.category = category; }

    public String getStatus()                 { return status; }
    public void setStatus(String status)      { this.status = status; }

    public String getLocation()                   { return location; }
    public void setLocation(String location)      { this.location = location; }

    public String getContactEmail()                       { return contactEmail; }
    public void setContactEmail(String contactEmail)      { this.contactEmail = contactEmail; }

    public int getPostedBy()                  { return postedBy; }
    public void setPostedBy(int postedBy)     { this.postedBy = postedBy; }

    public Timestamp getPostedAt()                    { return postedAt; }
    public void setPostedAt(Timestamp postedAt)       { this.postedAt = postedAt; }

    public boolean isClaimed()                    { return isClaimed; }
    public void setClaimed(boolean isClaimed)     { this.isClaimed = isClaimed; }
}
