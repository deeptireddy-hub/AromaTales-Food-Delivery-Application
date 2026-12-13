
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List, com.aromatales.model.Restaurant, com.aromatales.model.FoodCategory, com.aromatales.model.MenuItem, com.aromatales.daoimplementation.RestaurantDAOImpl"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AromaTales | Every flavor has a story!</title>

    <link rel="stylesheet" href="${pageContext.request.contextPath}/home.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/botanical.css">

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@500;600;700&display=swap"
        rel="stylesheet">

    <link rel="stylesheet"
        href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css">

    <style>
        .search-results-section {
            padding: 45px 8%;
        }

        .search-results-heading {
            margin-bottom: 25px;
        }

        .search-results-heading h2 {
            font-family: 'Playfair Display', serif;
            color: #49382C;
        }

        .search-results-heading p {
            color: #8A5F41;
        }

        .search-result-card {
            background: #fff;
            border-radius: 14px;
            padding: 18px;
            margin-bottom: 15px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 15px;
            box-shadow: 0 4px 15px rgba(73, 56, 44, 0.08);
            text-decoration: none;
            color: #49382C;
            transition: transform 0.2s ease;
        }

        .search-result-card:hover {
            transform: translateY(-3px);
        }

        .search-result-card h3 {
            margin-bottom: 6px;
        }

        .search-result-card p {
            margin: 0;
            color: #8A5F41;
        }

        .search-result-card i {
            color: #8A5F41;
        }

        .no-search-results {
            padding: 35px 20px;
            text-align: center;
            color: #8A5F41;
            background: #F3E4C9;
            border-radius: 14px;
        }

        .search-result-type {
            font-size: 12px;
            font-weight: 700;
            color: #8A5F41;
            text-transform: uppercase;
            margin-bottom: 5px;
        }
    </style>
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

        <a href="${pageContext.request.contextPath}/Callrestaurant" class="logo">
            <i class="fa-solid fa-leaf"></i>
            <span>
                Aroma<span class="logo-highlight">Tales</span>
            </span>
        </a>

        <nav class="nav-links">

            <a href="${pageContext.request.contextPath}/Callrestaurant" class="active">
                Home
            </a>

            <a href="${pageContext.request.contextPath}/Callrestaurant#restaurants">
                Menu
            </a>

            <%
                Integer loggedInUserId =
                    (Integer) session.getAttribute("userId");
            %>

            <% if (loggedInUserId == null) { %>

                <a href="${pageContext.request.contextPath}/login.jsp">
                    Login
                </a>

                <a href="${pageContext.request.contextPath}/signup.jsp">
                    Sign Up
                </a>

            <% } else { %>

                <a href="${pageContext.request.contextPath}/profile">
                    <i class="fa-regular fa-user"></i> Profile
                </a>

                <a href="${pageContext.request.contextPath}/logout">
                    <i class="fa-solid fa-right-from-bracket"></i> Logout
                </a>

            <% } %>

            <a href="${pageContext.request.contextPath}/cart"
                class="cart-link navbar-cart">

                <i class="fa-solid fa-bag-shopping"></i>
                <span>Cart</span>

                <%
                    Integer cartCount =
                        (Integer) session.getAttribute("cartCount");

                    if (cartCount != null && cartCount > 0) {
                %>

                    <span class="cart-count"
                        style="display:inline-flex !important;
                        align-items:center;
                        justify-content:center;
                        min-width:20px;
                        height:20px;
                        padding:0 5px;
                        border-radius:50%;
                        background-color:#CCD67F !important;
                        color:#49382C !important;
                        font-size:11px;
                        font-weight:700;
                        line-height:20px;">

                        <%= cartCount %>

                    </span>

                <% } %>

            </a>

        </nav>
    </header>

    <!-- Hero Section -->
    <section class="hero">

        <div class="hero-content">

            <p class="hero-subtitle">GOOD FOOD. GOOD MOOD.</p>

            <h1>
                Discover flavors,<br>
                <span>create memories.</span>
            </h1>

            <p class="hero-description">
                From your favorite comfort food to exciting new tastes,
                discover restaurants that make every meal special.
            </p>

            <a href="#restaurants" class="explore-btn">
                Explore Restaurants
                <i class="fa-solid fa-arrow-right"></i>
            </a>

            <!-- Search Bar -->
            <form class="hero-search"
                action="${pageContext.request.contextPath}/search"
                method="get">

                <i class="fa-solid fa-magnifying-glass"></i>

                <input
                    type="text"
                    name="q"
                    value="<%= request.getAttribute("searchKeyword") == null ? "" : request.getAttribute("searchKeyword") %>"
                    placeholder="Search restaurants or dishes..."
                    aria-label="Search restaurants or dishes"
                    required>

                <button type="submit">Search</button>

            </form>

        </div>

        <div class="hero-visual">

            <div class="aroma-waves">
                <span class="aroma aroma-one"></span>
                <span class="aroma aroma-two"></span>
                <span class="aroma aroma-three"></span>
                <span class="aroma aroma-four"></span>
            </div>

            <img
                src="https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=900"
                alt="Fresh delicious food"
                class="hero-food">

        </div>

    </section>

    <!-- Search Results -->
    <%
        Boolean searchMode =
            (Boolean) request.getAttribute("searchMode");

        List<Restaurant> searchRestaurants =
            (List<Restaurant>) request.getAttribute("searchRestaurants");

        List<MenuItem> searchMenuItems =
            (List<MenuItem>) request.getAttribute("searchMenuItems");

        boolean hasSearchResults =
            (searchRestaurants != null && !searchRestaurants.isEmpty())
            || (searchMenuItems != null && !searchMenuItems.isEmpty());
    %>

    <% if (Boolean.TRUE.equals(searchMode)) { %>

        <section class="search-results-section" id="restaurants">

            <div class="search-results-heading">
                <p class="section-subtitle">YOUR SEARCH RESULTS</p>

                <h2>
                    Results for "<%= request.getAttribute("searchKeyword") %>"
                </h2>
            </div>

            <% if (hasSearchResults) { %>

                <!-- Matching Restaurants -->
                <% if (searchRestaurants != null && !searchRestaurants.isEmpty()) { %>

                    <h3>Matching Restaurants</h3>

                    <% for (Restaurant restaurant : searchRestaurants) { %>

                        <a class="search-result-card"
                            href="${pageContext.request.contextPath}/menu?restaurantId=<%= restaurant.getRestaurantId() %>">

                            <div>
                                <p class="search-result-type">Restaurant</p>

                                <h3>
                                    <%= restaurant.getRestaurantName() %>
                                </h3>

                                <p>
                                    <%= restaurant.getCuisineType() %>
                                </p>
                            </div>

                            <i class="fa-solid fa-arrow-right"></i>

                        </a>

                    <% } %>

                <% } %>

                <!-- Matching Food Items -->
                <% if (searchMenuItems != null && !searchMenuItems.isEmpty()) { %>

                    <h3 style="margin-top:30px;">Matching Food Items</h3>

                    <%
                        RestaurantDAOImpl restaurantDAOImpl =
                            new RestaurantDAOImpl();

                        for (MenuItem item : searchMenuItems) {

                            Restaurant itemRestaurant =
                                restaurantDAOImpl.getRestaurantById(
                                    item.getRestaurantId()
                                );
                    %>

                        <a class="search-result-card"
                            href="${pageContext.request.contextPath}/menu?restaurantId=<%= item.getRestaurantId() %>&highlightItem=<%= item.getMenuItemId() %>">

                            <div>
                                <p class="search-result-type">Food Item</p>

                                <h3>
                                    <%= item.getItemName() %>
                                </h3>

                                <p>
                                    Restaurant:
                                    <%= itemRestaurant != null
                                        ? itemRestaurant.getRestaurantName()
                                        : "Restaurant unavailable" %>
                                </p>

                                <p>
                                    ₹<%= item.getPrice() %>
                                </p>
                            </div>

                            <i class="fa-solid fa-arrow-right"></i>

                        </a>

                    <%
                        }
                    %>

                <% } %>

            <% } else { %>

                <div class="no-search-results">
                    <i class="fa-solid fa-magnifying-glass"
                        style="font-size:30px;"></i>

                    <h3>No results found!</h3>

                    <p>
                        We couldn't find any restaurants or dishes matching
                        your search. Try another keyword.
                    </p>
                </div>

            <% } %>

        </section>

    <% } else { %>

        <!-- Food Categories Section -->
        <section class="categories-section" id="categories">

            <div class="categories-heading">

                <p class="section-subtitle">EXPLORE YOUR CRAVINGS</p>

                <h2>What's on your <span>mind?</span></h2>

                <p class="categories-description">
                    From comforting classics to delightful treats,
                    discover something delicious today.
                </p>

            </div>

            <%
                List<FoodCategory> allCategories =
                    (List<FoodCategory>) request.getAttribute("allCategories");
            %>

            <div class="categories-container">

                <% if (allCategories != null && !allCategories.isEmpty()) { %>

                    <% for (FoodCategory category : allCategories) { %>

                        <a href="${pageContext.request.contextPath}/category?categoryId=<%= category.getCategoryId() %>"
                            class="category-card">

                            <div class="category-image">
                                <img
                                    src="<%= category.getCategoryImage() %>"
                                    alt="<%= category.getCategoryName() %>">
                            </div>

                            <h3>
                                <%= category.getCategoryName() %>
                            </h3>

                            <p>
                                <%= category.getDescription() %>
                            </p>

                        </a>

                    <% } %>

                <% } else { %>

                    <p>No food categories available at the moment.</p>

                <% } %>

            </div>

        </section>

        <!-- Restaurant Section -->
        <main class="restaurant-section" id="restaurants">

            <div class="section-heading">

                <div>

                    <p class="section-subtitle">MADE WITH LOVE</p>

                    <h2>Explore Restaurants</h2>

                    <p class="section-description">
                        Find the perfect place for your next delicious meal.
                    </p>

                </div>

                <span class="restaurant-count">
                    Discover your favorites
                </span>

            </div>

            <%
                List<Restaurant> allRestaurants =
                    (List<Restaurant>) request.getAttribute("allRestaurants");
            %>

            <div class="restaurant-container">

                <% if (allRestaurants != null && !allRestaurants.isEmpty()) { %>

                    <% for (Restaurant restaurant : allRestaurants) { %>

                        <a href="${pageContext.request.contextPath}/menu?restaurantId=<%= restaurant.getRestaurantId() %>"
                            style="text-decoration:none; color:inherit;">

                            <div class="restaurant-card">

                                <div class="restaurant-image">

                                    <img
                                        src="<%= restaurant.getRestaurantImage() %>"
                                        alt="Restaurant interior">

                                    <span class="offer-tag">
                                        Popular Choice
                                    </span>

                                </div>

                                <div class="restaurant-info">

                                    <div class="restaurant-title">

                                        <h3>
                                            <%= restaurant.getRestaurantName() %>
                                        </h3>

                                        <span class="rating">
                                            <i class="fa-solid fa-star"></i> 4.5
                                        </span>

                                    </div>

                                    <p class="cuisine">
                                        <%= restaurant.getCuisineType() %>
                                    </p>

                                    <div class="restaurant-details">

                                        <span>
                                            <i class="fa-regular fa-clock"></i>
                                            <%= restaurant.getDeliveryTime() %>
                                        </span>

                                        <span>
                                            <i class="fa-solid fa-location-dot"></i>
                                            <%= restaurant.getAddress() %>
                                        </span>

                                    </div>

                                </div>

                            </div>

                        </a>

                    <% } %>

                <% } else { %>

                    <p>No restaurants available at the moment.</p>

                <% } %>

            </div>

        </main>

    <% } %>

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
