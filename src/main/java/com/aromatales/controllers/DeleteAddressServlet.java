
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

@WebServlet("/delete-address")
public class DeleteAddressServlet extends HttpServlet {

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

            int result = addressDAO.deleteAddress(addressId, userId);

            if (result > 0) {
                // If the deleted address was default, choose another one
                if (address.isDefault()) {
                    var addresses =
                        addressDAO.getAddressesByUserId(userId);

                    if (!addresses.isEmpty()) {
                        addressDAO.setDefaultAddress(
                            addresses.get(0).getAddressId(), userId
                        );
                    }
                }

                response.sendRedirect(
                    request.getContextPath() + "/address?deleted=success"
                );
            } else {
                response.sendRedirect(
                    request.getContextPath() + "/address?error=delete"
                );
            }

        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/address");
        }
    }
}
