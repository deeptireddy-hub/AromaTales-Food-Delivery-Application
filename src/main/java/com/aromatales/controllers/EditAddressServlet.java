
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

@WebServlet("/edit-address")
public class EditAddressServlet extends HttpServlet {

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

            request.setAttribute("address", address);

            request.getRequestDispatcher("/edit-address.jsp")
                   .forward(request, response);

        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/address");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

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

            UserAddress existingAddress =
                addressDAO.getAddressById(addressId);

            if (existingAddress == null
                    || existingAddress.getUserId() != userId) {
                response.sendRedirect(request.getContextPath() + "/address");
                return;
            }

            String recipientName = request.getParameter("recipientName");
            String phone = request.getParameter("phone");
            String addressType = request.getParameter("addressType");
            String addressLine = request.getParameter("addressLine");
            String landmark = request.getParameter("landmark");
            String city = request.getParameter("city");
            String state = request.getParameter("state");
            String pincode = request.getParameter("pincode");

            if (recipientName == null || recipientName.trim().isEmpty()
                    || phone == null || !phone.matches("[6-9][0-9]{9}")
                    || addressType == null
                    || !(addressType.equals("Home")
                        || addressType.equals("Work")
                        || addressType.equals("Other"))
                    || addressLine == null || addressLine.trim().isEmpty()
                    || city == null || city.trim().isEmpty()
                    || state == null || state.trim().isEmpty()
                    || pincode == null || !pincode.matches("[0-9]{6}")) {

                response.sendRedirect(
                    request.getContextPath()
                    + "/edit-address?addressId=" + addressId
                    + "&error=invalid"
                );
                return;
            }

            UserAddress address = new UserAddress(
                addressId,
                userId,
                addressType,
                recipientName.trim(),
                phone.trim(),
                addressLine.trim(),
                landmark == null ? "" : landmark.trim(),
                city.trim(),
                state.trim(),
                pincode.trim(),
                existingAddress.isDefault()
            );

            int result = addressDAO.updateAddress(address);

            if (result > 0) {
                response.sendRedirect(
                    request.getContextPath() + "/address?updated=success"
                );
            } else {
                response.sendRedirect(
                    request.getContextPath()
                    + "/edit-address?addressId=" + addressId
                    + "&error=failed"
                );
            }

        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/address");
        }
    }
}
