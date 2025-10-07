package servlet;

import model.Movie;
import service.MovieService;
import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.disk.DiskFileItemFactory;
import org.apache.commons.fileupload.servlet.ServletFileUpload;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/movie/*")
public class MovieServlet extends HttpServlet {
    private MovieService movieService;

    @Override
    public void init() {
        movieService = new MovieService();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getPathInfo();
        if (path == null || path.equals("/")) {
            // List all movies
            List<Movie> movies = movieService.getAllMovies();
            req.setAttribute("movies", movies);
            req.getRequestDispatcher("/admin/movieList.jsp").forward(req, resp);
        } else if (path.equals("/add")) {
            // Show add movie form
            req.getRequestDispatcher("/admin/addMovie.jsp").forward(req, resp);
        } else if (path.equals("/edit")) {
            // Show edit movie form
            int id = Integer.parseInt(req.getParameter("id"));
            Movie movie = movieService.getMovieById(id);
            req.setAttribute("movie", movie);
            req.getRequestDispatcher("/admin/editMovie.jsp").forward(req, resp);
        } else if (path.equals("/delete")) {
            // Delete movie
            int id = Integer.parseInt(req.getParameter("id"));
            movieService.deleteMovie(id);
            resp.sendRedirect(req.getContextPath() + "/movie");
        } else if (path.equals("/search")) {
            // Search movies
            String query = req.getParameter("query");
            List<Movie> movies = movieService.searchMovies(query);
            req.setAttribute("movies", movies);
            req.getRequestDispatcher("/admin/movieList.jsp").forward(req, resp);
        } else if (path.equals("/filter")) {
            // Filter movies by genre
            String genre = req.getParameter("genre");
            List<Movie> movies = movieService.filterMoviesByGenre(genre);
            req.setAttribute("movies", movies);
            req.getRequestDispatcher("/admin/movieList.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getPathInfo();
        if (path.equals("/add")) {
            // Handle file upload and movie creation
            if (ServletFileUpload.isMultipartContent(req)) {
                DiskFileItemFactory factory = new DiskFileItemFactory();
                ServletFileUpload upload = new ServletFileUpload(factory);
                try {
                    List<FileItem> items = upload.parseRequest(req);
                    String title = "";
                    String description = "";
                    String genre = "";
                    int duration = 0;
                    List<String> showtimes = new ArrayList<>();
                    String posterPath = "";

                    for (FileItem item : items) {
                        if (item.isFormField()) {
                            switch (item.getFieldName()) {
                                case "title":
                                    title = item.getString();
                                    break;
                                case "description":
                                    description = item.getString();
                                    break;
                                case "genre":
                                    genre = item.getString();
                                    break;
                                case "duration":
                                    duration = Integer.parseInt(item.getString());
                                    break;
                                case "showtimes":
                                    String showtime = item.getString();
                                    if (!showtime.isEmpty()) {
                                        // Convert YYYY-MM-DDTHH:mm to YYYY-MM-DD HH:mm
                                        showtime = showtime.replace("T", " ");
                                        showtimes.add(showtime);
                                    }
                                    break;
                            }
                        } else {
                            // Handle file upload
                            String fileName = new File(item.getName()).getName();
                            if (!fileName.isEmpty()) {
                                posterPath = "images/" + fileName;
                                String uploadPath = getServletContext().getRealPath("") + File.separator + "images";
                                File uploadDir = new File(uploadPath);
                                if (!uploadDir.exists()) uploadDir.mkdir();
                                File file = new File(uploadPath + File.separator + fileName);
                                item.write(file);
                            }
                        }
                    }

                    Movie movie = new Movie(0, title, posterPath, description, genre, duration, showtimes);
                    movieService.addMovie(movie);
                    resp.sendRedirect(req.getContextPath() + "/movie");
                } catch (Exception e) {
                    throw new ServletException(e);
                }
            }
        } else if (path.equals("/edit")) {
            // Update movie
            if (ServletFileUpload.isMultipartContent(req)) {
                DiskFileItemFactory factory = new DiskFileItemFactory();
                ServletFileUpload upload = new ServletFileUpload(factory);
                try {
                    List<FileItem> items = upload.parseRequest(req);
                    int id = 0;
                    String title = "";
                    String description = "";
                    String genre = "";
                    int duration = 0;
                    List<String> showtimes = new ArrayList<>();
                    String posterPath = null; // Initialize as null to check if new file is uploaded

                    // Get existing movie to preserve posterPath if no new file is uploaded
                    String existingPosterPath = "";
                    for (FileItem item : items) {
                        if (item.isFormField() && item.getFieldName().equals("id")) {
                            id = Integer.parseInt(item.getString());
                            Movie existingMovie = movieService.getMovieById(id);
                            if (existingMovie != null) {
                                existingPosterPath = existingMovie.getPosterPath();
                            }
                            break;
                        }
                    }

                    for (FileItem item : items) {
                        if (item.isFormField()) {
                            switch (item.getFieldName()) {
                                case "id":
                                    id = Integer.parseInt(item.getString());
                                    break;
                                case "title":
                                    title = item.getString();
                                    break;
                                case "description":
                                    description = item.getString();
                                    break;
                                case "genre":
                                    genre = item.getString();
                                    break;
                                case "duration":
                                    duration = Integer.parseInt(item.getString());
                                    break;
                                case "showtimes":
                                    String showtime = item.getString();
                                    if (!showtime.isEmpty()) {
                                        // Convert YYYY-MM-DDTHH:mm to YYYY-MM-DD HH:mm
                                        showtime = showtime.replace("T", " ");
                                        showtimes.add(showtime);
                                    }
                                    break;
                            }
                        } else {
                            // Handle file upload
                            String fileName = new File(item.getName()).getName();
                            if (!fileName.isEmpty()) {
                                posterPath = "images/" + fileName;
                                String uploadPath = getServletContext().getRealPath("") + File.separator + "images";
                                File uploadDir = new File(uploadPath);
                                if (!uploadDir.exists()) uploadDir.mkdir();
                                File file = new File(uploadPath + File.separator + fileName);
                                item.write(file);
                            }
                        }
                    }

                    // Use existing posterPath if no new file is uploaded
                    if (posterPath == null) {
                        posterPath = existingPosterPath;
                    }

                    Movie movie = new Movie(id, title, posterPath, description, genre, duration, showtimes);
                    movieService.updateMovie(movie);
                    resp.sendRedirect(req.getContextPath() + "/movie");
                } catch (Exception e) {
                    throw new ServletException(e);
                }
            }
        }
    }
}