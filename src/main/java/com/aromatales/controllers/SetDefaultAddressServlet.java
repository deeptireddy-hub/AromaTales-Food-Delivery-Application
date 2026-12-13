
package com.aromatales.controllers;

import java.io.IOException;

import com.aromatales.dao.UserAddressDAO;
import com.aromatales.daoimplementation.UserAddressDAOImpl;
import com.aromatales.model.UserAddress;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/set-default-address")
public class SetDefaultAddressServlet extends HttpServlet {

    private UserAddressDAO addressDAO;

    @Override
    public void init() throws ServletException {
        addressDAO = new UserAddressDAOImpl();
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        int userId = (Integer) session.getAttribute("userId");

        try {
            int addressId = Integer.parseInt(
                request.getParameter("addressId")
            );

            UserAddress address = addressDAO.getAddressById(addressId);

            if (address == null || address.getUserId() != userId) {
                response.sendRedirect(request.getContextPath() + "/address");
                return;
            }

            int result = addressDAO.setDefaultAddress(addressId, userId);

            if (result > 0) {
                response.sendRedirect(
                    request.getContextPath() + "/address?default=success"
                );
            } else {
                response.sendRedirect(
                    request.getContextPath() + "/address?error=default"
                );
            }

        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/address");
        }
    }
}
