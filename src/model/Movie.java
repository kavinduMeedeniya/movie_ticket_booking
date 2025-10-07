package model;

import java.io.Serializable;
import java.util.List;

public class Movie implements Serializable {
    private int id;
    private String title;
    private String posterPath;
    private String description;
    private String genre;
    private int duration; // in minutes
    private List<String> showtimes; // e.g., ["2025-05-12 14:00", "2025-05-12 18:00"]

    // Constructor
    public Movie(int id, String title, String posterPath, String description, String genre, int duration, List<String> showtimes) {
        this.id = id;
        this.title = title;
        this.posterPath = posterPath;
        this.description = description;
        this.genre = genre;
        this.duration = duration;
        this.showtimes = showtimes;
    }

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }
    public String getPosterPath() { return posterPath; }
    public void setPosterPath(String posterPath) { this.posterPath = posterPath; }
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    public String getGenre() { return genre; }
    public void setGenre(String genre) { this.genre = genre; }
    public int getDuration() { return duration; }
    public void setDuration(int duration) { this.duration = duration; }
    public List<String> getShowtimes() { return showtimes; }
    public void setShowtimes(List<String> showtimes) { this.showtimes = showtimes; }
}