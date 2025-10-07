package service;

import model.UpcomingMovie;

import java.io.*;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

public class UpcomingMovieService {
    private static final String FILE_PATH = "C:/Users/kavin/Desktop/moviTicket/MovieTicketBooking/data/upcoming_movies.txt";
    private static int nextId = 1;
    private static final DateTimeFormatter DATE_FORMATTER = DateTimeFormatter.ofPattern("yyyy-MM-dd");

    public UpcomingMovieService() {
        File file = new File(FILE_PATH);
        if (!file.exists()) {
            file.getParentFile().mkdirs();
            try {
                saveUpcomingMovies(new ArrayList<>());
            } catch (IOException e) {
                e.printStackTrace();
            }
        } else {
            try {
                List<UpcomingMovie> movies = getAllUpcomingMovies();
                nextId = movies.stream()
                        .mapToInt(UpcomingMovie::getId)
                        .max()
                        .orElse(0) + 1;
            } catch (IOException e) {
                e.printStackTrace();
            }
        }
    }

    public void addUpcomingMovie(UpcomingMovie movie) throws IOException {
        movie.setId(nextId++);
        List<UpcomingMovie> movies = getAllUpcomingMovies();
        movies.add(movie);
        saveUpcomingMovies(movies);
    }

    public List<UpcomingMovie> getAllUpcomingMovies() throws IOException {
        List<UpcomingMovie> movies = new ArrayList<>();
        File file = new File(FILE_PATH);
        if (file.exists() && file.length() > 0) {
            try (ObjectInputStream ois = new ObjectInputStream(new FileInputStream(file))) {
                Object obj = ois.readObject();
                if (obj instanceof List) {
                    movies = (List<UpcomingMovie>) obj;
                }
            } catch (EOFException | ClassNotFoundException e) {
                // File is empty or corrupted, return empty list
            }
        }
        // Sort movies by release date in ascending order
        return movies.stream()
                .sorted((m1, m2) -> LocalDate.parse(m1.getReleaseDate(), DATE_FORMATTER)
                        .compareTo(LocalDate.parse(m2.getReleaseDate(), DATE_FORMATTER)))
                .collect(Collectors.toList());
    }

    public UpcomingMovie getUpcomingMovieById(int id) throws IOException {
        return getAllUpcomingMovies().stream()
                .filter(m -> m.getId() == id)
                .findFirst()
                .orElse(null);
    }

    public void updateUpcomingMovie(UpcomingMovie updatedMovie) throws IOException {
        List<UpcomingMovie> movies = getAllUpcomingMovies();
        movies = movies.stream()
                .map(m -> m.getId() == updatedMovie.getId() ? updatedMovie : m)
                .collect(Collectors.toList());
        saveUpcomingMovies(movies);
    }

    public void deleteUpcomingMovie(int id) throws IOException {
        List<UpcomingMovie> movies = getAllUpcomingMovies();
        movies = movies.stream()
                .filter(m -> m.getId() != id)
                .collect(Collectors.toList());
        saveUpcomingMovies(movies);
    }

    public List<UpcomingMovie> searchUpcomingMovies(String query) throws IOException {
        String lowerQuery = query.toLowerCase();
        return getAllUpcomingMovies().stream()
                .filter(m -> m.getName().toLowerCase().contains(lowerQuery) ||
                        m.getDescription().toLowerCase().contains(lowerQuery))
                .collect(Collectors.toList());
    }

    public List<UpcomingMovie> filterUpcomingMoviesByDateRange(String startDate, String endDate) throws IOException {
        return getAllUpcomingMovies().stream()
                .filter(m -> m.getReleaseDate().compareTo(startDate) >= 0 && m.getReleaseDate().compareTo(endDate) <= 0)
                .sorted((m1, m2) -> LocalDate.parse(m1.getReleaseDate(), DATE_FORMATTER)
                        .compareTo(LocalDate.parse(m2.getReleaseDate(), DATE_FORMATTER)))
                .collect(Collectors.toList());
    }

    private void saveUpcomingMovies(List<UpcomingMovie> movies) throws IOException {
        try (ObjectOutputStream oos = new ObjectOutputStream(new FileOutputStream(FILE_PATH))) {
            oos.writeObject(movies);
            oos.flush();
        }
    }
}