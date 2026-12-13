
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List, com.aromatales.model.MenuItem, com.aromatales.model.FoodCategory"%>

<%
    FoodCategory selectedCategory =
        (FoodCategory) request.getAttribute("selectedCategory");

    List<MenuItem> categoryItems =
        (List<MenuItem>) request.getAttribute("categoryItems");

    boolean hasAvailableItems = false;

    if (categoryItems != null) {
        for (MenuItem item : categoryItems) {
            if (item.isAvailable()) {
                hasAvailableItems = true;
                break;
            }
        }
    }
%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>
        AromaTales | <%= selectedCategory.getCategoryName() %>
    </title>

    <link rel="stylesheet"
        href="${pageContext.request.contextPath}/category.css">
        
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

	<div class="botanical-layer">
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
	
    <!-- Navigation Bar -->
    <header class="navbar">

        <a href="${pageContext.request.contextPath}/Callrestaurant"
            class="logo">

            <i class="fa-solid fa-leaf"></i>

            <span>
                Aroma<span class="logo-highlight">Tales</span>
            </span>

        </a>

        <nav class="nav-links">

            <a href="${pageContext.request.contextPath}/Callrestaurant">
                Home
            </a>

            <a href="${pageContext.request.contextPath}/login.jsp">
                Login
            </a>

            <a href="${pageContext.request.contextPath}/signup.jsp">
                Sign Up
            </a>

            <a href="${pageContext.request.contextPath}/cart.jsp">
                <i class="fa-solid fa-bag-shopping"></i> Cart
            </a>

            <a href="${pageContext.request.contextPath}/profile">
    			<i class="fa-regular fa-user"></i> Profile
			</a>
        </nav>

    </header>


    <!-- Category Heading -->
    <main class="category-section">

        <div class="category-heading">

            <p class="section-subtitle">EXPLORE YOUR CRAVINGS</p>

            <h1>
                <%= selectedCategory.getCategoryName() %>
            </h1>

            <p>
                <%= selectedCategory.getDescription() %>
            </p>

            <a href="${pageContext.request.contextPath}/Callrestaurant"
                class="back-link">

                <i class="fa-solid fa-arrow-left"></i>
                Back to Home

            </a>

        </div>


        <!-- Food Items -->
        <div class="food-container">

            <% if (hasAvailableItems) { %>

                <% for (MenuItem item : categoryItems) { %>

                    <% if (item.isAvailable()) { %>

                        <div class="food-card">

                            <div class="food-image">

                                <img
                                    src="<%= item.getItemImage() %>"
                                    alt="<%= item.getItemName() %>">

                            </div>

                            <div class="food-info">

                                <h3>
                                    <%= item.getItemName() %>
                                </h3>

                                <p class="food-description">
                                    <%= item.getDescription() %>
                                </p>

                                <div class="food-bottom">

                                    <span class="food-price">
                                        ₹<%= item.getPrice() %>
                                    </span>

                                    <button type="button" class="add-btn">
                                        <i class="fa-solid fa-plus"></i>
                                        Add
                                    </button>

                                </div>

                            </div>

                        </div>

                    <% } %>

                <% } %>

            <% } else { %>

                <div class="empty-message">

                    <i class="fa-solid fa-bowl-food"></i>

                    <h2>No food items available</h2>

                    <p>
                        There are currently no available items in this category.
                        Please explore other categories.
                    </p>

                    <a href="${pageContext.request.contextPath}/Callrestaurant">
                        Explore Categories
                    </a>

                </div>

            <% } %>

        </div>

    </main>


    <!-- Footer -->
    <footer class="footer">

        <h2>AromaTales</h2>

        <p>Every flavor has a story!</p>

        <p class="copyright">
            &copy; 2026 AromaTales. All rights reserved.
        </p>

    </footer>

</body>

</html>
