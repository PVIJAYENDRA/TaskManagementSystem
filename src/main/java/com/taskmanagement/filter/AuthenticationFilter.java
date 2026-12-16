package com.taskmanagement.filter;

import java.io.IOException;
import java.util.UUID;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebFilter(urlPatterns = {
        "/dashboard",
        "/tasks",
        "/tasks/*",
        "/logout"
})
public class AuthenticationFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request,
            ServletResponse response,
            FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req =
                (HttpServletRequest) request;

        HttpServletResponse res =
                (HttpServletResponse) response;

        // Prevent caching of protected pages
        res.setHeader("Cache-Control", "no-store");

        HttpSession session = req.getSession(false);

        // Verify authentication
        if (session == null ||
                session.getAttribute("userId") == null) {

            res.sendRedirect(
                    req.getContextPath() + "/login");

            return;
        }

        // Generate logout CSRF token
        if (session.getAttribute("logoutToken") == null) {

            session.setAttribute("logoutToken",
                    UUID.randomUUID().toString());
        }

        // Continue authenticated request
        chain.doFilter(request, response);
    }
}