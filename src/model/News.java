package model;

import java.io.Serializable;

public class News implements Serializable {
    private int id;
    private String topic;
    private String image;
    private String description;

    // Constructor
    public News(int id, String topic, String image, String description) {
        this.id = id;
        this.topic = topic;
        this.image = image;
        this.description = description;
    }

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getTopic() { return topic; }
    public void setTopic(String topic) { this.topic = topic; }
    public String getImage() { return image; }
    public void setImage(String image) { this.image = image; }
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
}