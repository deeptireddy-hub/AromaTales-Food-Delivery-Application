
<%@ page import="java.util.List" %>
<%@ page import="com.aromatales.model.UserAddress" %>

<%
    List<UserAddress> addresses =
        (List<UserAddress>) request.getAttribute("addresses");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>My Addresses | AromaTales</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/address.css">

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
        <a href="${pageContext.request.contextPath}/Callrestaurant">
            Home
        </a>

        <a href="${pageContext.request.contextPath}/cart.jsp">
            <i class="fa-solid fa-bag-shopping"></i> Cart
        </a>

        <a href="${pageContext.request.contextPath}/profile">
            <i class="fa-regular fa-user"></i> Profile
        </a>
    </nav>

</header>

<main class="address-container">

	
<%
    String status = request.getParameter("added");
    String updated = request.getParameter("updated");
    String deleted = request.getParameter("deleted");
    String defaultStatus = request.getParameter("default");
    String error = request.getParameter("error");

    String message = null;

    if ("success".equals(status)) {
        message = "Address added successfully!";
    } else if ("success".equals(updated)) {
        message = "Address updated successfully!";
    } else if ("success".equals(deleted)) {
        message = "Address deleted successfully!";
    } else if ("success".equals(defaultStatus)) {
        message = "Default address changed successfully!";
    } else if ("delete".equals(error)) {
        message = "Unable to delete address.";
    } else if ("default".equals(error)) {
        message = "Unable to change default address.";
    }
%>

<% if (message != null) { %>
    <div class="success-message">
        <i class="fa-solid fa-circle-check"></i>
        <%= message %>
    </div>
<% } %>
	
	
    <div class="address-heading">
        <div>
            <h1>My Addresses</h1>
            <p>Manage your saved delivery locations</p>
        </div>

        <a href="${pageContext.request.contextPath}/add-address"
           class="add-address-btn">
            <i class="fa-solid fa-plus"></i>
            Add New Address
        </a>
    </div>

    <% if (addresses == null || addresses.isEmpty()) { %>

        <div class="empty-address">
            <i class="fa-solid fa-location-dot"></i>

            <h2>No saved addresses yet</h2>

            <p>
                Add your delivery address to enjoy your
                favourite meals at your doorstep.
            </p>

            <a href="${pageContext.request.contextPath}/add-address"
               class="add-address-btn">
                Add Your First Address
            </a>
        </div>

    <% } else { %>

        <div class="address-grid">

            <% for (UserAddress address : addresses) { %>

                <div class="address-card">

                    <div class="address-card-header">

                        <div class="address-type">
                            <% if ("Home".equalsIgnoreCase(address.getAddressType())) { %>
                                <i class="fa-solid fa-house"></i>
                            <% } else if ("Work".equalsIgnoreCase(address.getAddressType())) { %>
                                <i class="fa-solid fa-briefcase"></i>
                            <% } else { %>
                                <i class="fa-solid fa-location-dot"></i>
                            <% } %>

                            <h3><%= address.getAddressType() %></h3>
                        </div>

                        <% if (address.isDefault()) { %>
                            <span class="default-badge">
                                Default
                            </span>
                        <% } %>

                    </div>

                    <div class="address-details">

                        <h4><%= address.getRecipientName() %></h4>

                        <p><%= address.getAddressLine() %></p>

                        <% if (address.getLandmark() != null
                              && !address.getLandmark().trim().isEmpty()) { %>
                            <p><%= address.getLandmark() %></p>
                        <% } %>

                        <p>
                            <%= address.getCity() %>,
                            <%= address.getState() %> -
                            <%= address.getPincode() %>
                        </p>

                        <p class="address-phone">
                            <i class="fa-solid fa-phone"></i>
                            <%= address.getPhone() %>
                        </p>

                    </div>

                    <div class="address-actions">

                        <a href="${pageContext.request.contextPath}/edit-address?addressId=<%= address.getAddressId() %>"
                           class="edit-action">
                            <i class="fa-regular fa-pen-to-square"></i>
                            Edit
                        </a>

                        <form action="${pageContext.request.contextPath}/delete-address"
                              method="post"
                              onsubmit="return confirm('Are you sure you want to delete this address?');">

                            <input type="hidden"
                                   name="addressId"
                                   value="<%= address.getAddressId() %>">

                            <button type="submit" class="delete-action">
                                <i class="fa-regular fa-trash-can"></i>
                                Delete
                            </button>

                        </form>

                        <% if (!address.isDefault()) { %>

                            <form action="${pageContext.request.contextPath}/set-default-address"
                                  method="post">

                                <input type="hidden"
                                       name="addressId"
                                       value="<%= address.getAddressId() %>">

                                <button type="submit" class="default-action">
                                    Set as Default
                                </button>

                            </form>

                        <% } %>

                    </div>

                </div>

            <% } %>

        </div>

    <% } %>

</main>

<footer>
    <p>© 2026 AromaTales. Every flavor has a story!</p>
</footer>

</body>
	<script>
    setTimeout(function () {
        const message = document.querySelector(".success-message");

        if (message) {
            message.style.transition = "opacity 0.5s ease";
            message.style.opacity = "0";

            setTimeout(function () {
                message.remove();
            }, 500);
        }
    }, 3000);
</script>

</html>
