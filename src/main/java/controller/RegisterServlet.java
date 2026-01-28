package controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


import dao.RegisterDao;
import model.RegistrationModel;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        RegistrationModel r = new RegistrationModel();
        r.setUserId(request.getParameter("userid"));
        r.setPassword(request.getParameter("passid"));
        r.setName(request.getParameter("username"));
        r.setAddress(request.getParameter("address"));
        r.setCountry(request.getParameter("country"));
        r.setZip(request.getParameter("zip"));
        r.setEmail(request.getParameter("email"));
        r.setSex(request.getParameter("sex"));
        r.setLanguage(request.getParameterValues("language"));
        r.setAbout(request.getParameter("about"));

        try {
            RegisterDao dao = new RegisterDao();
            int result = dao.register(r);

            if (result == -1) {
                request.setAttribute("dbError", "User Id already exists in Database ❌");
                request.getRequestDispatcher("/index.jsp").forward(request, response);
                return;
            }

            request.setAttribute("reg", r);
            request.getRequestDispatcher("/success.jsp").forward(request, response);

        } catch (Exception ex) {
            request.setAttribute("dbError", "DB Error : " + ex.getMessage());
            request.getRequestDispatcher("/index.jsp").forward(request, response);
        }
    }
}
