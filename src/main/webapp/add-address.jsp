
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Add Address | AromaTales</title>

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

<main class="add-address-container">

    <a href="${pageContext.request.contextPath}/address"
       class="back-link">
        <i class="fa-solid fa-arrow-left"></i>
        Back to My Addresses
    </a>

    <section class="address-form-card">

        <div class="form-heading">
            <div class="heading-icon">
                <i class="fa-solid fa-location-dot"></i>
            </div>

            <h1>Add New Address</h1>

            <p>
                Where would you like your delicious food delivered?
            </p>
        </div>

        <% if (request.getAttribute("errorMessage") != null) { %>
            <div class="error-message">
                <i class="fa-solid fa-circle-exclamation"></i>
                <%= request.getAttribute("errorMessage") %>
            </div>
        <% } %>

        <form action="${pageContext.request.contextPath}/add-address"
              method="post"
              id="addressForm">

            <h3 class="form-section-title">
                <i class="fa-regular fa-user"></i>
                Receiver Details
            </h3>

            <div class="form-group">
                <label for="recipientName">Full Name <span>*</span></label>

                <input type="text"
                       id="recipientName"
                       name="recipientName"
                       placeholder="Enter receiver's name"
                       maxlength="100"
                       required>
            </div>

            <div class="form-group">
                <label for="phone">Mobile Number <span>*</span></label>

                <input type="tel"
                       id="phone"
                       name="phone"
                       placeholder="10-digit mobile number"
                       maxlength="10"
                       pattern="[6-9][0-9]{9}"
                       inputmode="numeric"
                       required>
            </div>

            <div class="form-divider"></div>

            <h3 class="form-section-title">
                <i class="fa-solid fa-map-location-dot"></i>
                Address Details
            </h3>

            <div class="form-group">
                <label for="addressLine">
                    House / Flat / Building and Street <span>*</span>
                </label>

                <textarea id="addressLine"
                          name="addressLine"
                          rows="3"
                          maxlength="500"
                          placeholder="Flat number, building name, street and area"
                          required></textarea>
            </div>

            <div class="form-group">
                <label for="landmark">Landmark (Optional)</label>

                <input type="text"
                       id="landmark"
                       name="landmark"
                       maxlength="150"
                       placeholder="Near a school, temple, shop, etc.">
            </div>

            <div class="form-row">

                <div class="form-group">
                    <label for="pincode">PIN Code <span>*</span></label>

                    <input type="text"
                           id="pincode"
                           name="pincode"
                           maxlength="6"
                           pattern="[0-9]{6}"
                           inputmode="numeric"
                           placeholder="6-digit PIN"
                           required>
                </div>

                <div class="form-group">
                    <label for="city">City <span>*</span></label>

                    <input type="text"
                           id="city"
                           name="city"
                           maxlength="100"
                           placeholder="Enter city"
                           required>
                </div>

            </div>

            <div class="form-group">
                <label for="state">State <span>*</span></label>

                <input type="text"
                       id="state"
                       name="state"
                       maxlength="100"
                       placeholder="Enter state"
                       required>
            </div>

            <div class="form-divider"></div>

            <h3 class="form-section-title">
                <i class="fa-solid fa-bookmark"></i>
                Save Address As
            </h3>

            <div class="address-type-options">

                <label class="type-option">
                    <input type="radio"
                           name="addressType"
                           value="Home"
                           required>

                    <span>
                        <i class="fa-solid fa-house"></i>
                        Home
                    </span>
                </label>

                <label class="type-option">
                    <input type="radio"
                           name="addressType"
                           value="Work">

                    <span>
                        <i class="fa-solid fa-briefcase"></i>
                        Work
                    </span>
                </label>

                <label class="type-option">
                    <input type="radio"
                           name="addressType"
                           value="Other">

                    <span>
                        <i class="fa-solid fa-location-dot"></i>
                        Other
                    </span>
                </label>

            </div>

            <label class="default-checkbox">
                <input type="checkbox" name="isDefault">

                <span>
                    Set as my default delivery address
                </span>
            </label>

            <div class="form-actions">

                <a href="${pageContext.request.contextPath}/address"
                   class="cancel-btn">
                    Cancel
                </a>

                <button type="submit" class="save-btn">
                    <i class="fa-solid fa-check"></i>
                    Save Address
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
