package model;

import java.io.Serializable;

public class UpcomingMovie implements Serializable {
    private int id;
    private String name;
    private String releaseDate;
    private String description;
    private double estimatedPrice;
    private String posterPath;

    // Constructor
    public UpcomingMovie(int id, String name, String releaseDate, String description, double estimatedPrice, String posterPath) {
        this.id = id;
        this.name = name;
        this.releaseDate = releaseDate;
        this.description = description;
        this.estimatedPrice = estimatedPrice;
        this.posterPath = posterPath;
    }

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getReleaseDate() { return releaseDate; }
    public void setReleaseDate(String releaseDate) { this.releaseDate = releaseDate; }
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    public double getEstimatedPrice() { return estimatedPrice; }
    public void setEstimatedPrice(double estimatedPrice) { this.estimatedPrice = estimatedPrice; }
    public String getPosterPath() { return posterPath; }
    public void setPosterPath(String posterPath) { this.posterPath = posterPath; }
}