
package com.aromatales.controllers;

import java.io.IOException;
import java.util.List;

import com.aromatales.dao.UserAddressDAO;
import com.aromatales.daoimplementation.UserAddressDAOImpl;
import com.aromatales.model.UserAddress;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/address")
public class AddressServlet extends HttpServlet {

    private UserAddressDAO addressDAO;

    @Override
    public void init() throws ServletException {
        addressDAO = new UserAddressDAOImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect(
                request.getContextPath() + "/login.jsp"
            );
            return;
        }

        int userId = (Integer) session.getAttribute("userId");

        List<UserAddress> addresses =
                addressDAO.getAddressesByUserId(userId);

        request.setAttribute("addresses", addresses);

        request.getRequestDispatcher("/address.jsp")
               .forward(request, response);
    }
}
