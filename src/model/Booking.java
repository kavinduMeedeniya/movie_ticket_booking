package model;

import java.io.Serializable;
import java.time.LocalDateTime;
import java.util.List;

public class Booking implements Serializable {
    private int id;
    private int movieId;
    private String showtime;
    private List<String> selectedSeats;
    private double price;
    private LocalDateTime bookingTime;

    // Constructor
    public Booking(int id, int movieId, String showtime, List<String> selectedSeats, double price, LocalDateTime bookingTime) {
        this.id = id;
        this.movieId = movieId;
        this.showtime = showtime;
        this.selectedSeats = selectedSeats;
        this.price = price;
        this.bookingTime = bookingTime;
    }

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public int getMovieId() { return movieId; }
    public void setMovieId(int movieId) { this.movieId = movieId; }
    public String getShowtime() { return showtime; }
    public void setShowtime(String showtime) { this.showtime = showtime; }
    public List<String> getSelectedSeats() { return selectedSeats; }
    public void setSelectedSeats(List<String> selectedSeats) { this.selectedSeats = selectedSeats; }
    public double getPrice() { return price; }
    public void setPrice(double price) { this.price = price; }
    public LocalDateTime getBookingTime() { return bookingTime; }
    public void setBookingTime(LocalDateTime bookingTime) { this.bookingTime = bookingTime; }
}