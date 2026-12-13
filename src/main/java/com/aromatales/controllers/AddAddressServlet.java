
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

@WebServlet("/add-address")
public class AddAddressServlet extends HttpServlet {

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

        request.getRequestDispatcher("/add-address.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect(
                request.getContextPath() + "/login.jsp"
            );
            return;
        }

        int userId = (Integer) session.getAttribute("userId");

        String recipientName = request.getParameter("recipientName");
        String phone = request.getParameter("phone");
        String addressType = request.getParameter("addressType");
        String addressLine = request.getParameter("addressLine");
        String landmark = request.getParameter("landmark");
        String city = request.getParameter("city");
        String state = request.getParameter("state");
        String pincode = request.getParameter("pincode");

        boolean isDefault =
            "on".equals(request.getParameter("isDefault"));

        // Validate required fields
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

            request.setAttribute("errorMessage",
                "Please enter valid details in all required fields.");

            request.getRequestDispatcher("/add-address.jsp")
                   .forward(request, response);
            return;
        }

        // First saved address should become the default automatically
        List<UserAddress> existingAddresses =
                addressDAO.getAddressesByUserId(userId);

        if (existingAddresses.isEmpty()) {
            isDefault = true;
        }

        if (landmark == null) {
            landmark = "";
        }

        UserAddress address = new UserAddress(
            userId,
            addressType,
            recipientName.trim(),
            phone.trim(),
            addressLine.trim(),
            landmark.trim(),
            city.trim(),
            state.trim(),
            pincode.trim(),
            isDefault
        );

        int result = addressDAO.addAddress(address);

        if (result > 0) {
            response.sendRedirect(
                request.getContextPath() + "/address?added=success"
            );
        } else {
            request.setAttribute("errorMessage",
                "Unable to save your address. Please try again.");

            request.getRequestDispatcher("/add-address.jsp")
                   .forward(request, response);
        }
    }
}
