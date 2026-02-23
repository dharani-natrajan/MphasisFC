package com.cafeteria.model;

import java.sql.Date;

public class DailySchedule {
    private int id;
    private int menuItemId;
    private String menuItemName; // We will get this via a SQL JOIN
    private Date availableDate;
    private String sessionType;  // 'BREAKFAST', 'LUNCH', 'EVENING'
    private Integer stockQty;    // Can be null for unlimited

    // Constructors
    public DailySchedule() {}

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getMenuItemId() { return menuItemId; }
    public void setMenuItemId(int menuItemId) { this.menuItemId = menuItemId; }

    public String getMenuItemName() { return menuItemName; }
    public void setMenuItemName(String menuItemName) { this.menuItemName = menuItemName; }

    public Date getAvailableDate() { return availableDate; }
    public void setAvailableDate(Date availableDate) { this.availableDate = availableDate; }

    public String getSessionType() { return sessionType; }
    public void setSessionType(String sessionType) { this.sessionType = sessionType; }

    public Integer getStockQty() { return stockQty; }
    public void setStockQty(Integer stockQty) { this.stockQty = stockQty; }
}