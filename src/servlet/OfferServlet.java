package servlet;

import model.Offer;
import service.OfferService;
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
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

@WebServlet(urlPatterns = {"/offer/*", "/user/offers"})
public class OfferServlet extends HttpServlet {
    private OfferService offerService;
    private static final SimpleDateFormat DATE_FORMAT = new SimpleDateFormat("yyyy-MM-dd");

    @Override
    public void init() {
        offerService = new OfferService();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getPathInfo();
        String servletPath = req.getServletPath();

        if (servletPath.equals("/user/offers")) {
            // User: Display offers
            List<Offer> offerList = offerService.getAllOffers();
            req.setAttribute("offerList", offerList);
            req.getRequestDispatcher("/user/offers.jsp").forward(req, resp);
        } else if (path == null || path.equals("/")) {
            // Admin: List all offers
            List<Offer> offerList = offerService.getAllOffers();
            req.setAttribute("offerList", offerList);
            req.getRequestDispatcher("/admin/offerList.jsp").forward(req, resp);
        } else if (path.equals("/add")) {
            // Admin: Show add offer form
            req.getRequestDispatcher("/admin/addOffer.jsp").forward(req, resp);
        } else if (path.equals("/edit")) {
            // Admin: Show edit offer form
            int id = Integer.parseInt(req.getParameter("id"));
            Offer offer = offerService.getOfferById(id);
            req.setAttribute("offer", offer);
            req.getRequestDispatcher("/admin/editOffer.jsp").forward(req, resp);
        } else if (path.equals("/delete")) {
            // Admin: Delete offer
            int id = Integer.parseInt(req.getParameter("id"));
            offerService.deleteOffer(id);
            resp.sendRedirect(req.getContextPath() + "/offer");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getPathInfo();
        if (path.equals("/add")) {
            // Handle file upload and offer creation
            if (ServletFileUpload.isMultipartContent(req)) {
                DiskFileItemFactory factory = new DiskFileItemFactory();
                ServletFileUpload upload = new ServletFileUpload(factory);
                try {
                    List<FileItem> items = upload.parseRequest(req);
                    String offerTitle = "";
                    String discountValue = "";
                    String offerDescription = "";
                    Date startDate = null;
                    Date endDate = null;
                    String imagePath = "";

                    for (FileItem item : items) {
                        if (item.isFormField()) {
                            switch (item.getFieldName()) {
                                case "offerTitle":
                                    offerTitle = item.getString();
                                    break;
                                case "discountValue":
                                    discountValue = item.getString();
                                    break;
                                case "offerDescription":
                                    offerDescription = item.getString();
                                    break;
                                case "startDate":
                                    if (!item.getString().isEmpty()) {
                                        startDate = DATE_FORMAT.parse(item.getString());
                                    }
                                    break;
                                case "endDate":
                                    if (!item.getString().isEmpty()) {
                                        endDate = DATE_FORMAT.parse(item.getString());
                                    }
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

                    // Validation
                    if (offerTitle.isEmpty() || discountValue.isEmpty() || offerDescription.isEmpty() || startDate == null || endDate == null) {
                        throw new ServletException("All fields are required.");
                    }
                    Date today = new Date();
                    if (startDate.before(today)) {
                        throw new ServletException("Start date cannot be in the past.");
                    }
                    if (endDate.before(startDate)) {
                        throw new ServletException("End date must be after start date.");
                    }

                    Offer offer = new Offer(0, offerTitle, discountValue, offerDescription, startDate, endDate, imagePath.isEmpty() ? null : imagePath);
                    offerService.addOffer(offer);
                    resp.sendRedirect(req.getContextPath() + "/offer");
                } catch (Exception e) {
                    throw new ServletException("Error adding offer: " + e.getMessage(), e);
                }
            }
        } else if (path.equals("/edit")) {
            // Update offer
            if (ServletFileUpload.isMultipartContent(req)) {
                DiskFileItemFactory factory = new DiskFileItemFactory();
                ServletFileUpload upload = new ServletFileUpload(factory);
                try {
                    List<FileItem> items = upload.parseRequest(req);
                    int id = 0;
                    String offerTitle = "";
                    String discountValue = "";
                    String offerDescription = "";
                    Date startDate = null;
                    Date endDate = null;
                    String imagePath = null;

                    // Get existing offer to preserve image
                    String existingImagePath = "";
                    for (FileItem item : items) {
                        if (item.isFormField() && item.getFieldName().equals("id")) {
                            id = Integer.parseInt(item.getString());
                            Offer existingOffer = offerService.getOfferById(id);
                            if (existingOffer != null) {
                                existingImagePath = existingOffer.getImage();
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
                                case "offerTitle":
                                    offerTitle = item.getString();
                                    break;
                                case "discountValue":
                                    discountValue = item.getString();
                                    break;
                                case "offerDescription":
                                    offerDescription = item.getString();
                                    break;
                                case "startDate":
                                    if (!item.getString().isEmpty()) {
                                        startDate = DATE_FORMAT.parse(item.getString());
                                    }
                                    break;
                                case "endDate":
                                    if (!item.getString().isEmpty()) {
                                        endDate = DATE_FORMAT.parse(item.getString());
                                    }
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

                    // Validation
                    if (offerTitle.isEmpty() || discountValue.isEmpty() || offerDescription.isEmpty() || startDate == null || endDate == null) {
                        throw new ServletException("All fields are required.");
                    }
                    Date today = new Date();
                    if (startDate.before(today)) {
                        throw new ServletException("Start date cannot be in the past.");
                    }
                    if (endDate.before(startDate)) {
                        throw new ServletException("End date must be after start date.");
                    }

                    Offer offer = new Offer(id, offerTitle, discountValue, offerDescription, startDate, endDate, imagePath);
                    offerService.updateOffer(offer);
                    resp.sendRedirect(req.getContextPath() + "/offer");
                } catch (Exception e) {
                    throw new ServletException("Error updating offer: " + e.getMessage(), e);
                }
            }
        }
    }
}