package service;

import model.Movie;

import java.io.*;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

public class MovieService {
    private static final String FILE_PATH = "C:/Users/kavin/Desktop/moviTicket/MovieTicketBooking/data/movies.txt";
    private static int nextId = 1;

    public MovieService() {
        File file = new File(FILE_PATH);
        if (!file.exists()) {
            file.getParentFile().mkdirs();
            try {
                saveMovies(new ArrayList<>());
            } catch (IOException e) {
                e.printStackTrace();
            }
        } else {
            try {
                List<Movie> movies = getAllMovies();
                nextId = movies.stream()
                        .mapToInt(Movie::getId)
                        .max()
                        .orElse(0) + 1;
            } catch (IOException e) {
                e.printStackTrace();
            }
        }
    }

    public void addMovie(Movie movie) throws IOException {
        movie.setId(nextId++);
        List<Movie> movies = getAllMovies();
        movies.add(movie);
        saveMovies(movies);
    }

    public List<Movie> getAllMovies() throws IOException {
        List<Movie> movies = new ArrayList<>();
        File file = new File(FILE_PATH);
        if (file.exists() && file.length() > 0) {
            try (ObjectInputStream ois = new ObjectInputStream(new FileInputStream(file))) {
                Object obj = ois.readObject();
                if (obj instanceof List) {
                    movies = (List<Movie>) obj;
                }
            } catch (EOFException | ClassNotFoundException e) {
                // File is empty or corrupted, return empty list
            }
        }
        return movies;
    }

    public Movie getMovieById(int id) throws IOException {
        return getAllMovies().stream()
                .filter(m -> m.getId() == id)
                .findFirst()
                .orElse(null);
    }

    public void updateMovie(Movie updatedMovie) throws IOException {
        List<Movie> movies = getAllMovies();
        movies = movies.stream()
                .map(m -> m.getId() == updatedMovie.getId() ? updatedMovie : m)
                .collect(Collectors.toList());
        saveMovies(movies);
    }

    public void deleteMovie(int id) throws IOException {
        List<Movie> movies = getAllMovies();
        movies = movies.stream()
                .filter(m -> m.getId() != id)
                .collect(Collectors.toList());
        saveMovies(movies);
    }

    public List<Movie> searchMovies(String query) throws IOException {
        String lowerQuery = query.toLowerCase();
        return getAllMovies().stream()
                .filter(m -> m.getTitle().toLowerCase().contains(lowerQuery) ||
                        m.getGenre().toLowerCase().contains(lowerQuery))
                .collect(Collectors.toList());
    }

    public List<Movie> filterMoviesByGenre(String genre) throws IOException {
        return getAllMovies().stream()
                .filter(m -> m.getGenre().equalsIgnoreCase(genre))
                .collect(Collectors.toList());
    }

    private void saveMovies(List<Movie> movies) throws IOException {
        try (ObjectOutputStream oos = new ObjectOutputStream(new FileOutputStream(FILE_PATH))) {
            oos.writeObject(movies);
            oos.flush();
        }
    }
}