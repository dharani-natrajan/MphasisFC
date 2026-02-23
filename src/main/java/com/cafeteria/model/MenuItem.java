package com.cafeteria.model;

public class MenuItem {
    private int id;
    private String name;
    private String description;
    private double price;       // Maps to 'base_price' in DB
    private String type;        // 'VEG' or 'NON_VEG'
    private String imageUrl;    // e.g., 'burger.jpg'

    public MenuItem() {}

    public MenuItem(int id, String name, String description, double price, String type, String imageUrl) {
        this.id = id;
        this.name = name;
        this.description = description;
        this.price = price;
        this.type = type;
        this.imageUrl = imageUrl;
    }

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    
    public double getPrice() { return price; }
    public void setPrice(double price) { this.price = price; }
    
    public String getType() { return type; }
    public void setType(String type) { this.type = type; }
    
    public String getImageUrl() { return imageUrl; }
    public void setImageUrl(String imageUrl) { this.imageUrl = imageUrl; }
}