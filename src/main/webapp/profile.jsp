
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.aromatales.model.User, java.text.SimpleDateFormat"%>

<%
    User user = (User) request.getAttribute("user");

    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    String memberSince = "N/A";

    if (user.getCreatedTime() != null) {
        SimpleDateFormat sdf = new SimpleDateFormat("dd MMMM yyyy");
        memberSince = sdf.format(user.getCreatedTime());
    }

    String role = user.getRole() != null
            ? user.getRole().toUpperCase()
            : "CUSTOMER";
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>My Profile | AromaTales</title>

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

            <a href="${pageContext.request.contextPath}/cart">
                <i class="fa-solid fa-bag-shopping"></i> Cart
            </a>

            <a href="${pageContext.request.contextPath}/profile"
               class="active">

                <i class="fa-regular fa-user"></i> Profile

            </a>

        </nav>

    </header>

    <!-- Profile Section -->
    <main class="profile-container">
    
    	<% if ("success".equals(request.getParameter("passwordChanged"))) { %>
    <div class="success-message" id="successMessage">
        Password changed successfully!
    </div>
<% } %>

<% if ("success".equals(request.getParameter("updated"))) { %>
    <div class="success-message" id="successMessage">
        Profile updated successfully!
    </div>
<% } %>

        <section class="page-heading">

            <span class="eyebrow">YOUR PERSONAL SPACE</span>

            <h1>My Profile</h1>

            <p>Manage your account and personal information.</p>

        </section>

        <section class="profile-layout">

            <!-- Left Profile Card -->
            <div class="profile-card">

                <div class="avatar">
                    <i class="fa-solid fa-user"></i>
                </div>

                <h2><%= user.getUserName() %></h2>

                <p class="profile-email">
                    <%= user.getEmail() %>
                </p>

                <span class="role-badge">
                    <%= role %>
                </span>

                <div class="member-info">

                    <i class="fa-regular fa-calendar"></i>

                    <span>Member since <%= memberSince %></span>

                </div>

                <a href="${pageContext.request.contextPath}/edit-profile"
                   class="edit-btn">

                    <i class="fa-solid fa-pen"></i>
                    Edit Profile

                </a>

            </div>

            <!-- Right Content -->
            <div class="profile-content">

                <!-- Personal Details -->
                <div class="details-card">

                    <div class="card-heading">

                        <div>

                            <span class="section-label">
                                ACCOUNT INFORMATION
                            </span>

                            <h2>Personal Details</h2>

                        </div>

                        <i class="fa-regular fa-id-card heading-icon"></i>

                    </div>

                    <div class="detail-row">

                        <div class="detail-icon">
                            <i class="fa-regular fa-user"></i>
                        </div>

                        <div>
                            <span>Full Name</span>
                            <h3><%= user.getUserName() %></h3>
                        </div>

                    </div>

                    <div class="detail-row">

                        <div class="detail-icon">
                            <i class="fa-regular fa-envelope"></i>
                        </div>

                        <div>
                            <span>Email Address</span>
                            <h3><%= user.getEmail() %></h3>
                        </div>

                    </div>

                    <div class="detail-row">

                        <div class="detail-icon">
                            <i class="fa-solid fa-phone"></i>
                        </div>

                        <div>
                            <span>Phone Number</span>
                            <h3><%= user.getPhone() %></h3>
                        </div>

                    </div>

                    <div class="detail-row">

                        <div class="detail-icon">
                            <i class="fa-solid fa-shield-halved"></i>
                        </div>

                        <div>
                            <span>Account Role</span>
                            <h3><%= role %></h3>
                        </div>

                    </div>

                </div>

                <!-- Account Shortcuts -->
                <div class="quick-links">

                    <a href="${pageContext.request.contextPath}/order-history"
                       class="quick-card">

                        <div class="quick-icon">
                            <i class="fa-solid fa-box-open"></i>
                        </div>
							
                        <div>
                            <h3>My Orders</h3>
                            <p>View your order history</p>
                        </div>

                        <i class="fa-solid fa-chevron-right arrow"></i>

                    </a>

                    <a href="${pageContext.request.contextPath}/address"
                       class="quick-card">

                        <div class="quick-icon">
                            <i class="fa-solid fa-location-dot"></i>
                        </div>

                        <div>
                            <h3>My Addresses</h3>
                            <p>Manage delivery addresses</p>
                        </div>

                        <i class="fa-solid fa-chevron-right arrow"></i>

                    </a>

                    <a href="${pageContext.request.contextPath}/help-support.jsp"
                       class="quick-card">

                        <div class="quick-icon">
    						<i class="fa-solid fa-headset"></i>
						</div>
						<div>
   							 <h3>Help &amp; Support</h3>
    							<p>We're here to help you</p>
						</div>
						<i class="fa-solid fa-chevron-right arrow"></i>

                    </a>

                    <a href="${pageContext.request.contextPath}/change-password"
  						 class="quick-card">

                        <div class="quick-icon">
                            <i class="fa-solid fa-lock"></i>
                        </div>

                        <div>
                            <h3>Change Password</h3>
                            <p>Keep your account secure</p>
                        </div>

                        <i class="fa-solid fa-chevron-right arrow"></i>

                    </a>

                </div>

                <!-- Logout -->
                <a href="${pageContext.request.contextPath}/logout"
                   class="logout-btn">

                    <i class="fa-solid fa-right-from-bracket"></i>
                    Logout

                </a>

            </div>

        </section>

    </main>

    <footer>
        <p>© 2026 AromaTales. Every flavor has a story!</p>
    </footer>

</body>
<script>
    window.addEventListener("DOMContentLoaded", function () {
        const message = document.getElementById("successMessage");

        if (message) {
            setTimeout(function () {
                message.style.transition = "opacity 0.5s ease";
                message.style.opacity = "0";

                setTimeout(function () {
                    message.remove();
                }, 500);

            }, 3000);
        }
    });
</script>
</html>
