package servlet;

import model.UpcomingMovie;
import service.UpcomingMovieService;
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
import java.util.List;

@WebServlet(urlPatterns = {"/upcoming-movie/*", "/user/upcomingMovies"})
public class UpcomingMovieServlet extends HttpServlet {
    private UpcomingMovieService upcomingMovieService;

    @Override
    public void init() {
        upcomingMovieService = new UpcomingMovieService();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getPathInfo();
        String servletPath = req.getServletPath();

        if (servletPath.equals("/user/upcomingMovies")) {
            // User: Display upcoming movies
            List<UpcomingMovie> movies = upcomingMovieService.getAllUpcomingMovies();
            req.setAttribute("upcomingMovies", movies);
            req.getRequestDispatcher("/user/upcomingMovies.jsp").forward(req, resp);
        } else if (path == null || path.equals("/")) {
            // Admin: List all upcoming movies
            List<UpcomingMovie> movies = upcomingMovieService.getAllUpcomingMovies();
            req.setAttribute("upcomingMovies", movies);
            req.getRequestDispatcher("/admin/upcomingMovieList.jsp").forward(req, resp);
        } else if (path.equals("/add")) {
            // Admin: Show add upcoming movie form
            req.getRequestDispatcher("/admin/addUpcomingMovie.jsp").forward(req, resp);
        } else if (path.equals("/edit")) {
            // Admin: Show edit upcoming movie form
            int id = Integer.parseInt(req.getParameter("id"));
            UpcomingMovie movie = upcomingMovieService.getUpcomingMovieById(id);
            req.setAttribute("upcomingMovie", movie);
            req.getRequestDispatcher("/admin/editUpcomingMovie.jsp").forward(req, resp);
        } else if (path.equals("/delete")) {
            // Admin: Delete upcoming movie
            int id = Integer.parseInt(req.getParameter("id"));
            upcomingMovieService.deleteUpcomingMovie(id);
            resp.sendRedirect(req.getContextPath() + "/upcoming-movie");
        } else if (path.equals("/search")) {
            // Admin: Search upcoming movies
            String query = req.getParameter("query");
            List<UpcomingMovie> movies = upcomingMovieService.searchUpcomingMovies(query);
            req.setAttribute("upcomingMovies", movies);
            req.getRequestDispatcher("/admin/upcomingMovieList.jsp").forward(req, resp);
        } else if (path.equals("/filter")) {
            // Admin: Filter upcoming movies by date range
            String startDate = req.getParameter("startDate");
            String endDate = req.getParameter("endDate");
            List<UpcomingMovie> movies = upcomingMovieService.filterUpcomingMoviesByDateRange(startDate, endDate);
            req.setAttribute("upcomingMovies", movies);
            req.getRequestDispatcher("/admin/upcomingMovieList.jsp").forward(req, resp);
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
                    String name = "";
                    String releaseDate = "";
                    String description = "";
                    double estimatedPrice = 0.0;
                    String posterPath = "";

                    for (FileItem item : items) {
                        if (item.isFormField()) {
                            switch (item.getFieldName()) {
                                case "name":
                                    name = item.getString();
                                    break;
                                case "releaseDate":
                                    releaseDate = item.getString();
                                    break;
                                case "description":
                                    description = item.getString();
                                    break;
                                case "estimatedPrice":
                                    estimatedPrice = Double.parseDouble(item.getString());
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

                    UpcomingMovie movie = new UpcomingMovie(0, name, releaseDate, description, estimatedPrice, posterPath);
                    upcomingMovieService.addUpcomingMovie(movie);
                    resp.sendRedirect(req.getContextPath() + "/upcoming-movie");
                } catch (Exception e) {
                    throw new ServletException(e);
                }
            }
        } else if (path.equals("/edit")) {
            // Update upcoming movie
            if (ServletFileUpload.isMultipartContent(req)) {
                DiskFileItemFactory factory = new DiskFileItemFactory();
                ServletFileUpload upload = new ServletFileUpload(factory);
                try {
                    List<FileItem> items = upload.parseRequest(req);
                    int id = 0;
                    String name = "";
                    String releaseDate = "";
                    String description = "";
                    double estimatedPrice = 0.0;
                    String posterPath = null;

                    // Get existing movie to preserve posterPath if no new file is uploaded
                    String existingPosterPath = "";
                    for (FileItem item : items) {
                        if (item.isFormField() && item.getFieldName().equals("id")) {
                            id = Integer.parseInt(item.getString());
                            UpcomingMovie existingMovie = upcomingMovieService.getUpcomingMovieById(id);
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
                                case "name":
                                    name = item.getString();
                                    break;
                                case "releaseDate":
                                    releaseDate = item.getString();
                                    break;
                                case "description":
                                    description = item.getString();
                                    break;
                                case "estimatedPrice":
                                    estimatedPrice = Double.parseDouble(item.getString());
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

                    UpcomingMovie movie = new UpcomingMovie(id, name, releaseDate, description, estimatedPrice, posterPath);
                    upcomingMovieService.updateUpcomingMovie(movie);
                    resp.sendRedirect(req.getContextPath() + "/upcoming-movie");
                } catch (Exception e) {
                    throw new ServletException(e);
                }
            }
        }
    }
}