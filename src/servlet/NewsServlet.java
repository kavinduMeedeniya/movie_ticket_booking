package servlet;

import model.News;
import service.NewsService;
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

@WebServlet(urlPatterns = {"/news/*", "/user/news"})
public class NewsServlet extends HttpServlet {
    private NewsService newsService;

    @Override
    public void init() {
        newsService = new NewsService();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getPathInfo();
        String servletPath = req.getServletPath();

        if (servletPath.equals("/user/news")) {
            // User: Display news
            List<News> newsList = newsService.getAllNews();
            req.setAttribute("newsList", newsList);
            req.getRequestDispatcher("/user/news.jsp").forward(req, resp);
        } else if (path == null || path.equals("/")) {
            // Admin: List all news
            List<News> newsList = newsService.getAllNews();
            req.setAttribute("newsList", newsList);
            req.getRequestDispatcher("/admin/newsList.jsp").forward(req, resp);
        } else if (path.equals("/add")) {
            // Admin: Show add news form
            req.getRequestDispatcher("/admin/addNews.jsp").forward(req, resp);
        } else if (path.equals("/edit")) {
            // Admin: Show edit news form
            int id = Integer.parseInt(req.getParameter("id"));
            News news = newsService.getNewsById(id);
            req.setAttribute("news", news);
            req.getRequestDispatcher("/admin/editNews.jsp").forward(req, resp);
        } else if (path.equals("/delete")) {
            // Admin: Delete news
            int id = Integer.parseInt(req.getParameter("id"));
            newsService.deleteNews(id);
            resp.sendRedirect(req.getContextPath() + "/news");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getPathInfo();
        if (path.equals("/add")) {
            // Handle file upload and news creation
            if (ServletFileUpload.isMultipartContent(req)) {
                DiskFileItemFactory factory = new DiskFileItemFactory();
                ServletFileUpload upload = new ServletFileUpload(factory);
                try {
                    List<FileItem> items = upload.parseRequest(req);
                    String topic = "";
                    String description = "";
                    String imagePath = "";

                    for (FileItem item : items) {
                        if (item.isFormField()) {
                            switch (item.getFieldName()) {
                                case "topic":
                                    topic = item.getString();
                                    break;
                                case "description":
                                    description = item.getString();
                                    break;
                            }
                        } else {
                            // Handle file upload
                            String fileName = new File(item.getName()).getName();
                            if (!fileName.isEmpty()) {
                                imagePath = "images/" + fileName;
                                String uploadPath = getServletContext().getRealPath("") + File.separator + "images";
                                File uploadDir = new File(uploadPath);
                                if (!uploadDir.exists()) {
                                    uploadDir.mkdirs();
                                    System.out.println("Created directory: " + uploadPath);
                                }
                                File file = new File(uploadPath + File.separator + fileName);
                                item.write(file);
                                System.out.println("Uploaded file to: " + file.getAbsolutePath());
                            }
                        }
                    }

                    if (topic.isEmpty() || description.isEmpty()) {
                        throw new ServletException("Topic and description are required.");
                    }

                    News news = new News(0, topic, imagePath.isEmpty() ? null : imagePath, description);
                    newsService.addNews(news);
                    resp.sendRedirect(req.getContextPath() + "/news");
                } catch (Exception e) {
                    throw new ServletException("Error adding news: " + e.getMessage(), e);
                }
            }
        } else if (path.equals("/edit")) {
            // Update news
            if (ServletFileUpload.isMultipartContent(req)) {
                DiskFileItemFactory factory = new DiskFileItemFactory();
                ServletFileUpload upload = new ServletFileUpload(factory);
                try {
                    List<FileItem> items = upload.parseRequest(req);
                    int id = 0;
                    String topic = "";
                    String description = "";
                    String imagePath = null;

                    // Get existing news to preserve image
                    String existingImagePath = "";
                    for (FileItem item : items) {
                        if (item.isFormField() && item.getFieldName().equals("id")) {
                            id = Integer.parseInt(item.getString());
                            News existingNews = newsService.getNewsById(id);
                            if (existingNews != null) {
                                existingImagePath = existingNews.getImage();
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
                                case "topic":
                                    topic = item.getString();
                                    break;
                                case "description":
                                    description = item.getString();
                                    break;
                            }
                        } else {
                            // Handle file upload
                            String fileName = new File(item.getName()).getName();
                            if (!fileName.isEmpty()) {
                                imagePath = "images/" + fileName;
                                String uploadPath = getServletContext().getRealPath("") + File.separator + "images";
                                File uploadDir = new File(uploadPath);
                                if (!uploadDir.exists()) {
                                    uploadDir.mkdirs();
                                    System.out.println("Created directory: " + uploadPath);
                                }
                                File file = new File(uploadPath + File.separator + fileName);
                                item.write(file);
                                System.out.println("Uploaded file to: " + file.getAbsolutePath());
                            }
                        }
                    }

                    // Use existing image if no new file is uploaded
                    if (imagePath == null) {
                        imagePath = existingImagePath;
                    }

                    if (topic.isEmpty() || description.isEmpty()) {
                        throw new ServletException("Topic and description are required.");
                    }

                    News news = new News(id, topic, imagePath, description);
                    newsService.updateNews(news);
                    resp.sendRedirect(req.getContextPath() + "/news");
                } catch (Exception e) {
                    throw new ServletException("Error updating news: " + e.getMessage(), e);
                }
            }
        }
    }
}