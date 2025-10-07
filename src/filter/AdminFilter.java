package filter;

import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebFilter(urlPatterns = {"/movie/*", "/booking/admin", "/upcoming-movie/*", "/admin/*", "/news/*"})
public class AdminFilter implements Filter {
    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse resp = (HttpServletResponse) response;
        HttpSession session = req.getSession(false);

        boolean isAuthenticated = session != null && session.getAttribute("isAdmin") != null
                && (Boolean) session.getAttribute("isAdmin");

        if (isAuthenticated) {
            chain.doFilter(request, response);
        } else {
            req.setAttribute("error", "Please log in to access admin features.");
            req.getRequestDispatcher("/index.jsp").forward(req, resp);
        }
    }

    @Override
    public void destroy() {
    }
}