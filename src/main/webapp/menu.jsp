
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List, java.util.Map, java.util.Collections, com.aromatales.model.MenuItem" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Our Menu | AromaTales</title>

    <link rel="stylesheet"
        href="${pageContext.request.contextPath}/menu.css">
    <link rel="stylesheet"
        href="${pageContext.request.contextPath}/botanical.css">

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@500;600;700&display=swap"
        rel="stylesheet">

    <link rel="stylesheet"
        href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css">

    <!-- Search result highlight styling -->
    <style>
        .menu-card.search-highlight {
            outline: 3px solid #8A5F41;
            box-shadow: 0 8px 28px rgba(138, 95, 65, 0.25);
            transform: translateY(-4px);
            transition: all 0.3s ease;
        }

        html {
            scroll-behavior: smooth;
        }
    </style>
</head>

<body>

    <!-- BOTANICAL LEAVES -->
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

    <!-- NAVBAR -->
    <nav class="navbar">

        <a href="${pageContext.request.contextPath}/Callrestaurant"
            class="logo">
            <i class="fa-solid fa-leaf"></i>
            <span>AromaTales</span>
        </a>

        <div class="nav-links">

            <a href="${pageContext.request.contextPath}/Callrestaurant">
                Home
            </a>

            <a href="${pageContext.request.contextPath}/menu?restaurantId=${restaurantId}"
                class="active">
                Menu
            </a>

            <a href="${pageContext.request.contextPath}/login">
                Login
            </a>

            <a href="${pageContext.request.contextPath}/signup">
                Sign Up
            </a>

            <a href="${pageContext.request.contextPath}/cart" class="cart-link">
                <i class="fa-solid fa-bag-shopping"></i>
                <span>Cart</span>

                <%
                    Integer cartCount = (Integer) session.getAttribute("cartCount");

                    if (cartCount != null && cartCount > 0) {
                %>
                    <span class="cart-count"><%= cartCount %></span>
                <%
                    }
                %>
            </a>

            <a href="${pageContext.request.contextPath}/profile">
                <i class="fa-regular fa-user"></i> Profile
            </a>

        </div>
    </nav>

    <!-- MENU HERO -->
    <section class="menu-hero">

        <div class="menu-hero-content">

            <span class="menu-label">
                A WORLD OF FLAVORS
            </span>

            <h1>
                Explore Our <span>Menu</span>
            </h1>

            <p>
                From comforting classics to delightful favorites,
                discover something delicious in every bite.
            </p>

        </div>

        <div class="menu-hero-decoration">
            <i class="fa-solid fa-leaf"></i>
            <i class="fa-solid fa-leaf"></i>
        </div>

    </section>

    <!-- MENU SECTION -->
    <main class="menu-section">

        <div class="section-heading">

            <span>MADE WITH LOVE</span>

            <h2>Find Your Favorite</h2>

            <p>
                Explore our delicious collection of food items.
            </p>

        </div>

        <!-- CATEGORY FILTERS -->
        <div class="category-filters">

            <a href="#all" class="filter active">All Items</a>
            <a href="#starters" class="filter">Starters</a>
            <a href="#main-course" class="filter">Main Course</a>
            <a href="#biryani" class="filter">Biryani</a>
            <a href="#desserts" class="filter">Desserts</a>
            <a href="#beverages" class="filter">Beverages</a>

        </div>

        <!-- MENU ITEMS -->
        <section class="menu-grid" id="all">

            <%

                List<MenuItem> menuItemsByRestaurant =
                    (List<MenuItem>) request.getAttribute("menuItemsByRestaurant");

                Map<Integer, Integer> cartQuantities =
                    (Map<Integer, Integer>) request.getAttribute("cartQuantities");

                if (cartQuantities == null) {
                    cartQuantities = Collections.emptyMap();
                }

                Integer restaurantId =
                    (Integer) request.getAttribute("restaurantId");

                String returnUrl =
                    request.getContextPath() + "/menu?restaurantId=" + restaurantId;

                // Menu item selected through home page search
                Integer highlightItem =
                    (Integer) request.getAttribute("highlightItem");

                if (menuItemsByRestaurant != null
                        && !menuItemsByRestaurant.isEmpty()) {

                    for (MenuItem menu : menuItemsByRestaurant) {

                        int currentQuantity =
                            cartQuantities.getOrDefault(
                                menu.getMenuItemId(), 0
                            );

                        boolean isHighlighted =
                            highlightItem != null
                            && highlightItem == menu.getMenuItemId();

            %>

            <!-- MENU CARD -->
            <article
                class="menu-card <%= isHighlighted ? "search-highlight" : "" %>"
                id="menu-item-<%= menu.getMenuItemId() %>">

                <!-- FOOD IMAGE -->
                <div class="menu-image">

                    <img src="<%= menu.getItemImage() %>"
                        alt="<%= menu.getItemName() %>">

                    <% if (menu.isAvailable()) { %>

                        <span class="availability available">
                            Available
                        </span>

                    <% } else { %>

                        <span class="availability unavailable">
                            Currently Unavailable
                        </span>

                    <% } %>

                </div>

                <!-- FOOD DETAILS -->
                <div class="menu-details">

                    <div class="item-heading">

                        <h3>
                            <%= menu.getItemName() %>
                        </h3>

                    </div>

                    <p class="item-description">

                        <%= menu.getDescription() == null
                            ? "" : menu.getDescription() %>

                    </p>

                    <!-- PRICE AND CART CONTROLS -->
                    <div class="item-footer">

                        <span class="item-price">
                            ₹<%= menu.getPrice() %>
                        </span>

                        <% if (!menu.isAvailable()) { %>

                            <!-- UNAVAILABLE BUTTON -->
                            <button class="add-button unavailable-button"
                                type="button" disabled>
                                Unavailable
                            </button>

                        <% } else if (currentQuantity <= 0) { %>

                            <!-- ADD BUTTON -->
                            <form
                                action="${pageContext.request.contextPath}/add-to-cart"
                                method="post">

                                <input type="hidden"
                                    name="menuItemId"
                                    value="<%= menu.getMenuItemId() %>">

                                <input type="hidden"
                                    name="quantity"
                                    value="1">

                                <input type="hidden"
                                    name="returnUrl"
                                    value="<%= returnUrl %>">

                                <button class="add-button" type="submit">
                                    <i class="fa-solid fa-plus"></i>
                                    Add
                                </button>

                            </form>

                        <% } else { %>

                            <!-- QUANTITY STEPPER -->
                            <div class="quantity-control">

                                <!-- DECREASE BUTTON -->
                                <form
                                    action="${pageContext.request.contextPath}/update-cart"
                                    method="post"
                                    class="quantity-form">

                                    <input type="hidden"
                                        name="menuItemId"
                                        value="<%= menu.getMenuItemId() %>">

                                    <input type="hidden"
                                        name="action"
                                        value="decrease">

                                    <input type="hidden"
                                        name="returnUrl"
                                        value="<%= returnUrl %>">

                                    <button type="submit"
                                        class="quantity-btn">

                                        <i class="fa-solid fa-minus"></i>

                                    </button>

                                </form>

                                <!-- CURRENT QUANTITY -->
                                <span class="quantity-number">
                                    <%= currentQuantity %>
                                </span>

                                <!-- INCREASE BUTTON -->
                                <form
                                    action="${pageContext.request.contextPath}/update-cart"
                                    method="post"
                                    class="quantity-form">

                                    <input type="hidden"
                                        name="menuItemId"
                                        value="<%= menu.getMenuItemId() %>">

                                    <input type="hidden"
                                        name="action"
                                        value="increase">

                                    <input type="hidden"
                                        name="returnUrl"
                                        value="<%= returnUrl %>">

                                    <button type="submit"
                                        class="quantity-btn">

                                        <i class="fa-solid fa-plus"></i>

                                    </button>

                                </form>

                            </div>

                        <% } %>

                    </div>

                </div>

            </article>

            <%

                    }

                } else {

            %>

                <!-- EMPTY MENU -->
                <p class="no-items">
                    No menu items available for this restaurant.
                </p>

            <%

                }

            %>

        </section>

    </main>

    <!-- FOOTER -->
    <footer class="footer">

        <a href="${pageContext.request.contextPath}/Callrestaurant"
            class="footer-logo">

            <i class="fa-solid fa-leaf"></i>
            AromaTales

        </a>

        <p>
            Every flavor has a story!
        </p>

        <span>
            © 2026 AromaTales. All rights reserved.
        </span>

    </footer>

    <!-- SCROLL TO SEARCHED MENU ITEM -->
    <script>
        document.addEventListener("DOMContentLoaded", function () {

            const highlightedItem =
                document.querySelector(".menu-card.search-highlight");

            if (highlightedItem) {

                highlightedItem.scrollIntoView({
                    behavior: "smooth",
                    block: "center"
                });

            }

        });
    </script>

</body>
</html>
