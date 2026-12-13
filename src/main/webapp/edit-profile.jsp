
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.aromatales.model.User"%>

<%
    User user = (User) request.getAttribute("user");

    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/profile");
        return;
    }

    String error = (String) request.getAttribute("error");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Edit Profile | AromaTales</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/profile.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/botanical.css">

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@500;600;700&display=swap"
          rel="stylesheet">

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css">
</head>

<body>

    <!-- Botanical Animation -->
    <div class="botanical-layer">

        <div class="botanical-glow glow-left"></div>
        <div class="botanical-glow glow-right"></div>

        <i class="fa-solid fa-leaf botanical-leaf leaf-1"></i>
        <i class="fa-solid fa-leaf botanical-leaf leaf-2"></i>
        <i class="fa-solid fa-leaf botanical-leaf leaf-3"></i>
        <i class="fa-solid fa-leaf botanical-leaf leaf-4"></i>
        <i class="fa-solid fa-leaf botanical-leaf leaf-5"></i>
        <i class="fa-solid fa-leaf botanical-leaf leaf-6"></i>
        <i class="fa-solid fa-leaf botanical-leaf leaf-7"></i>
        <i class="fa-solid fa-leaf botanical-leaf leaf-8"></i>
        <i class="fa-solid fa-leaf botanical-leaf leaf-9"></i>
        <i class="fa-solid fa-leaf botanical-leaf leaf-10"></i>
        <i class="fa-solid fa-leaf botanical-leaf leaf-11"></i>
        <i class="fa-solid fa-leaf botanical-leaf leaf-12"></i>

    </div>

    <!-- Navbar -->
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

            <a href="${pageContext.request.contextPath}/profile"
               class="active">

                <i class="fa-regular fa-user"></i> Profile

            </a>

        </nav>

    </header>

    <!-- Edit Profile Section -->
    <main class="profile-container">

        <section class="page-heading">

            <span class="eyebrow">YOUR PERSONAL SPACE</span>

            <h1>Edit Profile</h1>

            <p>Update your personal information.</p>

        </section>

        <section class="edit-profile-wrapper">

            <div class="edit-form-card">

                <div class="edit-form-heading">

                    <div>
                        <span class="section-label">ACCOUNT SETTINGS</span>
                        <h2>Personal Information</h2>
                        <p>Keep your account details up to date.</p>
                    </div>

                    <i class="fa-regular fa-id-card heading-icon"></i>

                </div>

                <% if (error != null) { %>
                    <div class="profile-error">
                        <i class="fa-solid fa-circle-exclamation"></i>
                        <%= error %>
                    </div>
                <% } %>

                <form action="${pageContext.request.contextPath}/edit-profile"
                      method="post"
                      class="edit-profile-form">

                    <div class="form-group">

                        <label for="userName">Full Name</label>

                        <div class="input-wrapper">
                            <i class="fa-regular fa-user"></i>

                            <input type="text"
                                   id="userName"
                                   name="userName"
                                   value="<%= user.getUserName() %>"
                                   placeholder="Enter your full name"
                                   required>
                        </div>

                    </div>

                    <div class="form-group">

                        <label for="email">Email Address</label>

                        <div class="input-wrapper">
                            <i class="fa-regular fa-envelope"></i>

                            <input type="email"
                                   id="email"
                                   name="email"
                                   value="<%= user.getEmail() %>"
                                   placeholder="Enter your email"
                                   required>
                        </div>

                    </div>

                    <div class="form-group">

                        <label for="phone">Phone Number</label>

                        <div class="input-wrapper">
                            <i class="fa-solid fa-phone"></i>

                            <input type="tel"
                                   id="phone"
                                   name="phone"
                                   value="<%= user.getPhone() %>"
                                   placeholder="Enter your phone number"
                                   pattern="[0-9]{10}"
                                   maxlength="10"
                                   required>
                        </div>

                    </div>

                    <div class="form-actions">

                        <a href="${pageContext.request.contextPath}/profile"
                           class="cancel-btn">
                            Cancel
                        </a>

                        <button type="submit" class="save-btn">
                            <i class="fa-solid fa-check"></i>
                            Save Changes
                        </button>

                    </div>

                </form>

            </div>

        </section>

    </main>

    <footer>
        <p>© 2026 AromaTales. Every flavor has a story!</p>
    </footer>

</body>
</html>
