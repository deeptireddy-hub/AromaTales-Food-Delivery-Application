
<%@ page import="com.aromatales.model.UserAddress" %>

<%
    UserAddress address =
        (UserAddress) request.getAttribute("address");

    if (address == null) {
        response.sendRedirect(request.getContextPath() + "/address");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Edit Address | AromaTales</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/add-address.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/botanical.css">

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css">

    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@500;600;700&display=swap"
          rel="stylesheet">
</head>

<body>

<div class="botanical-layer">
    <div class="botanical-glow glow-left"></div>
    <div class="botanical-glow glow-right"></div>

    <% for (int i = 1; i <= 12; i++) { %>
        <i class="fa-solid fa-leaf botanical-leaf leaf-<%= i %>"></i>
    <% } %>
</div>

<header class="navbar">
    <a href="${pageContext.request.contextPath}/Callrestaurant"
       class="logo">
        <i class="fa-solid fa-leaf"></i>
        <span>AromaTales</span>
    </a>

    <nav class="nav-links">
        <a href="${pageContext.request.contextPath}/Callrestaurant">Home</a>
        <a href="${pageContext.request.contextPath}/cart.jsp">
            <i class="fa-solid fa-bag-shopping"></i> Cart
        </a>
        <a href="${pageContext.request.contextPath}/profile">
            <i class="fa-regular fa-user"></i> Profile
        </a>
    </nav>
</header>

<main class="add-address-container">

    <a href="${pageContext.request.contextPath}/address"
       class="back-link">
        <i class="fa-solid fa-arrow-left"></i>
        Back to My Addresses
    </a>

    <section class="address-form-card">

        <div class="form-heading">
            <div class="heading-icon">
                <i class="fa-regular fa-pen-to-square"></i>
            </div>

            <h1>Edit Address</h1>
            <p>Update your delivery address details</p>
        </div>

        <% if ("invalid".equals(request.getParameter("error"))) { %>
            <div class="error-message">
                Please enter valid details in all required fields.
            </div>
        <% } else if ("failed".equals(request.getParameter("error"))) { %>
            <div class="error-message">
                Unable to update address. Please try again.
            </div>
        <% } %>

        <form action="${pageContext.request.contextPath}/edit-address"
              method="post">

            <input type="hidden"
                   name="addressId"
                   value="<%= address.getAddressId() %>">

            <h3 class="form-section-title">
                <i class="fa-regular fa-user"></i>
                Receiver Details
            </h3>

            <div class="form-group">
                <label>Full Name <span>*</span></label>
                <input type="text"
                       name="recipientName"
                       value="<%= address.getRecipientName() %>"
                       maxlength="100"
                       required>
            </div>

            <div class="form-group">
                <label>Mobile Number <span>*</span></label>
                <input type="tel"
                       name="phone"
                       value="<%= address.getPhone() %>"
                       maxlength="10"
                       pattern="[6-9][0-9]{9}"
                       required>
            </div>

            <div class="form-divider"></div>

            <h3 class="form-section-title">
                <i class="fa-solid fa-map-location-dot"></i>
                Address Details
            </h3>

            <div class="form-group">
                <label>House / Flat / Building and Street <span>*</span></label>
                <textarea name="addressLine"
                          rows="3"
                          maxlength="500"
                          required><%= address.getAddressLine() %></textarea>
            </div>

            <div class="form-group">
                <label>Landmark (Optional)</label>
                <input type="text"
                       name="landmark"
                       value="<%= address.getLandmark() == null ? "" : address.getLandmark() %>"
                       maxlength="150">
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label>PIN Code <span>*</span></label>
                    <input type="text"
                           name="pincode"
                           value="<%= address.getPincode() %>"
                           maxlength="6"
                           pattern="[0-9]{6}"
                           required>
                </div>

                <div class="form-group">
                    <label>City <span>*</span></label>
                    <input type="text"
                           name="city"
                           value="<%= address.getCity() %>"
                           maxlength="100"
                           required>
                </div>
            </div>

            <div class="form-group">
                <label>State <span>*</span></label>
                <input type="text"
                       name="state"
                       value="<%= address.getState() %>"
                       maxlength="100"
                       required>
            </div>

            <div class="form-divider"></div>

            <h3 class="form-section-title">
                <i class="fa-solid fa-bookmark"></i>
                Save Address As
            </h3>

            <div class="address-type-options">

                <% String[] types = {"Home", "Work", "Other"}; %>

                <% for (String type : types) { %>
                    <label class="type-option">
                        <input type="radio"
                               name="addressType"
                               value="<%= type %>"
                               <%= type.equalsIgnoreCase(address.getAddressType())
                                   ? "checked" : "" %>
                               required>

                        <span>
                            <% if ("Home".equals(type)) { %>
                                <i class="fa-solid fa-house"></i>
                            <% } else if ("Work".equals(type)) { %>
                                <i class="fa-solid fa-briefcase"></i>
                            <% } else { %>
                                <i class="fa-solid fa-location-dot"></i>
                            <% } %>
                            <%= type %>
                        </span>
                    </label>
                <% } %>

            </div>

            <div class="form-actions">
                <a href="${pageContext.request.contextPath}/address"
                   class="cancel-btn">
                    Cancel
                </a>

                <button type="submit" class="save-btn">
                    <i class="fa-solid fa-check"></i>
                    Update Address
                </button>
            </div>

        </form>
    </section>
</main>

<footer>
    <p>© 2026 AromaTales. Every flavor has a story!</p>
</footer>

</body>
</html>
