package servlet;

import model.Booking;
import model.Movie;
import service.BookingService;
import service.MovieService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.stream.Collectors;

@WebServlet("/booking/*")
public class BookingServlet extends HttpServlet {
    private MovieService movieService;
    private BookingService bookingService;
    private static final DateTimeFormatter DATE_TIME_FORMATTER = DateTimeFormatter.ofPattern("yyyy-MM-dd'T'HH:mm");

    @Override
    public void init() {
        movieService = new MovieService();
        bookingService = new BookingService();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getPathInfo();
        if (path == null || path.equals("/")) {
            // List all movies for user
            List<Movie> movies = movieService.getAllMovies();
            req.setAttribute("movies", movies);
            req.getRequestDispatcher("/user/movieList.jsp").forward(req, resp);
        } else if (path.equals("/details")) {
            // Show movie details
            int id = Integer.parseInt(req.getParameter("id"));
            Movie movie = movieService.getMovieById(id);
            req.setAttribute("movie", movie);
            req.getRequestDispatcher("/user/movieDetails.jsp").forward(req, resp);
        } else if (path.equals("/seat")) {
            // Show seat selection
            int movieId = Integer.parseInt(req.getParameter("movieId"));
            String showtime = req.getParameter("showtime");
            Movie movie = movieService.getMovieById(movieId);
            List<String> bookedSeats = bookingService.getBookedSeats(movieId, showtime);
            req.setAttribute("movie", movie);
            req.setAttribute("showtime", showtime);
            req.setAttribute("bookedSeats", bookedSeats);
            req.getRequestDispatcher("/user/seatSelection.jsp").forward(req, resp);
        } else if (path.equals("/admin")) {
            // List all bookings for admin
            List<Booking> bookings = bookingService.getAllBookings();
            req.setAttribute("bookings", bookings);
            req.getRequestDispatcher("/admin/bookingList.jsp").forward(req, resp);
        } else if (path.equals("/edit")) {
            // Show edit booking form
            int id = Integer.parseInt(req.getParameter("id"));
            Booking booking = bookingService.getBookingById(id);
            req.setAttribute("booking", booking);
            // Convert selectedSeats to comma-separated string
            String selectedSeatsStr = String.join(",", booking.getSelectedSeats());
            req.setAttribute("selectedSeatsStr", selectedSeatsStr);
            // Convert bookingTime to YYYY-MM-DDTHH:mm
            String bookingTimeStr = booking.getBookingTime().format(DATE_TIME_FORMATTER);
            req.setAttribute("bookingTimeStr", bookingTimeStr);
            req.getRequestDispatcher("/admin/editBooking.jsp").forward(req, resp);
        } else if (path.equals("/delete")) {
            // Delete booking
            int id = Integer.parseInt(req.getParameter("id"));
            bookingService.deleteBooking(id);
            resp.sendRedirect(req.getContextPath() + "/booking/admin");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getPathInfo();
        if (path.equals("/book")) {
            // Handle booking
            int movieId = Integer.parseInt(req.getParameter("movieId"));
            String showtime = req.getParameter("showtime");
            String[] seats = req.getParameterValues("seats");
            if (seats == null || seats.length == 0) {
                Movie movie = movieService.getMovieById(movieId);
                List<String> bookedSeats = bookingService.getBookedSeats(movieId, showtime);
                req.setAttribute("movie", movie);
                req.setAttribute("showtime", showtime);
                req.setAttribute("bookedSeats", bookedSeats);
                req.setAttribute("error", "Please select at least one seat.");
                req.getRequestDispatcher("/user/seatSelection.jsp").forward(req, resp);
                return;
            }

            List<String> selectedSeats = Arrays.asList(seats);
            double price = selectedSeats.size() * 10.0; // $10 per seat
            Booking booking = new Booking(0, movieId, showtime, selectedSeats, price, LocalDateTime.now());
            bookingService.addBooking(booking);
            req.setAttribute("booking", booking);
            req.getRequestDispatcher("/user/bookingConfirmation.jsp").forward(req, resp);
        } else if (path.equals("/edit")) {
            // Update booking
            int id = Integer.parseInt(req.getParameter("id"));
            int movieId = Integer.parseInt(req.getParameter("movieId"));
            String showtime = req.getParameter("showtime").replace("T", " ");
            String selectedSeatsStr = req.getParameter("selectedSeats");
            List<String> selectedSeats = Arrays.stream(selectedSeatsStr.split(","))
                    .map(String::trim)
                    .filter(s -> !s.isEmpty())
                    .collect(Collectors.toList());
            double price = Double.parseDouble(req.getParameter("price"));
            String bookingTimeStr = req.getParameter("bookingTime");
            LocalDateTime bookingTime = LocalDateTime.parse(bookingTimeStr, DATE_TIME_FORMATTER);

            Booking booking = new Booking(id, movieId, showtime, selectedSeats, price, bookingTime);
            bookingService.updateBooking(booking);
            resp.sendRedirect(req.getContextPath() + "/booking/admin");
        }
    }
}