package servlet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet(urlPatterns = {"/login", "/admin/dashboard"})
public class LoginServlet extends HttpServlet {
    private static final String ADMIN_USERNAME = "admin";
    private static final String ADMIN_PASSWORD = "password";

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getServletPath();
        if ("/admin/dashboard".equals(path)) {
            // Forward to admin dashboard
            HttpSession session = req.getSession(false);
            boolean isAuthenticated = session != null && session.getAttribute("isAdmin") != null
                    && (Boolean) session.getAttribute("isAdmin");
            if (isAuthenticated) {
                req.getRequestDispatcher("/admin/adminDashboard.jsp").forward(req, resp);
            } else {
                req.setAttribute("error", "Please log in to access the admin dashboard.");
                req.getRequestDispatcher("/index.jsp").forward(req, resp);
            }
        } else {
            // Handle logout
            HttpSession session = req.getSession(false);
            if (session != null) {
                session.invalidate();
            }
            resp.sendRedirect(req.getContextPath() + "/");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String username = req.getParameter("username");
        String password = req.getParameter("password");

        if (ADMIN_USERNAME.equals(username) && ADMIN_PASSWORD.equals(password)) {
            HttpSession session = req.getSession();
            session.setAttribute("isAdmin", true);
            resp.sendRedirect(req.getContextPath() + "/admin/dashboard");
        } else {
            req.setAttribute("error", "Invalid username or password.");
            req.getRequestDispatcher("/index.jsp").forward(req, resp);
        }
    }
}