package servlet;

import model.Feedback;
import service.FeedbackService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(urlPatterns = {"/feedback/*", "/user/feedback"})
public class FeedbackServlet extends HttpServlet {
    private FeedbackService feedbackService;

    @Override
    public void init() {
        feedbackService = new FeedbackService();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getPathInfo();
        String servletPath = req.getServletPath();

        if (servletPath.equals("/user/feedback")) {
            // User: Display feedback form and approved feedback
            List<Feedback> feedbackList = feedbackService.getFeedbackForDisplay();
            req.setAttribute("feedbackList", feedbackList);
            req.getRequestDispatcher("/user/feedback.jsp").forward(req, resp);
        } else if (path == null || path.equals("/")) {
            // Admin: List all feedback
            List<Feedback> feedbackList = feedbackService.getAllFeedback();
            req.setAttribute("feedbackList", feedbackList);
            req.getRequestDispatcher("/admin/feedbackList.jsp").forward(req, resp);
        } else if (path.equals("/edit")) {
            // Admin: Show edit feedback form
            int id = Integer.parseInt(req.getParameter("id"));
            Feedback feedback = feedbackService.getFeedbackById(id);
            req.setAttribute("feedback", feedback);
            req.getRequestDispatcher("/admin/editFeedback.jsp").forward(req, resp);
        } else if (path.equals("/delete")) {
            // Admin: Delete feedback
            int id = Integer.parseInt(req.getParameter("id"));
            feedbackService.deleteFeedback(id);
            resp.sendRedirect(req.getContextPath() + "/feedback");
        } else if (path.equals("/toggle")) {
            // Admin: Toggle showOnFeedbackPage
            int id = Integer.parseInt(req.getParameter("id"));
            boolean show = Boolean.parseBoolean(req.getParameter("show"));
            feedbackService.toggleFeedbackDisplay(id, show);
            resp.sendRedirect(req.getContextPath() + "/feedback");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getPathInfo();
        String servletPath = req.getServletPath();

        if (servletPath.equals("/user/feedback")) {
            // User: Submit feedback
            String name = req.getParameter("name");
            String feedbackText = req.getParameter("feedback");

            if (name == null || name.trim().isEmpty() || feedbackText == null || feedbackText.trim().isEmpty()) {
                req.setAttribute("error", "Name and feedback are required.");
                List<Feedback> feedbackList = feedbackService.getFeedbackForDisplay();
                req.setAttribute("feedbackList", feedbackList);
                req.getRequestDispatcher("/user/feedback.jsp").forward(req, resp);
                return;
            }

            Feedback feedback = new Feedback(0, name.trim(), feedbackText.trim(), false);
            feedbackService.addFeedback(feedback);
            resp.sendRedirect(req.getContextPath() + "/user/feedback");
        } else if (path.equals("/edit")) {
            // Admin: Update feedback
            int id = Integer.parseInt(req.getParameter("id"));
            String name = req.getParameter("name");
            String feedbackText = req.getParameter("feedback");
            boolean showOnFeedbackPage = Boolean.parseBoolean(req.getParameter("showOnFeedbackPage"));

            if (name == null || name.trim().isEmpty() || feedbackText == null || feedbackText.trim().isEmpty()) {
                req.setAttribute("error", "Name and feedback are required.");
                Feedback feedback = feedbackService.getFeedbackById(id);
                req.setAttribute("feedback", feedback);
                req.getRequestDispatcher("/admin/editFeedback.jsp").forward(req, resp);
                return;
            }

            Feedback updatedFeedback = new Feedback(id, name.trim(), feedbackText.trim(), showOnFeedbackPage);
            feedbackService.updateFeedback(updatedFeedback);
            resp.sendRedirect(req.getContextPath() + "/feedback");
        }
    }
}