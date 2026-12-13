
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%@ page import="java.util.List, java.util.Map, java.util.Collections,
    com.aromatales.model.MenuItem,
    com.aromatales.model.Restaurant" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Your Cart | AromaTales</title>

    <link rel="stylesheet"
        href="${pageContext.request.contextPath}/cart.css">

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

<%
    List<MenuItem> menuItemsInCart =
        (List<MenuItem>) request.getAttribute("menuItemsInCart");

    Map<Integer, Integer> cartQuantities =
        (Map<Integer, Integer>) request.getAttribute("cartQuantities");

    Restaurant restaurantInCart =
        (Restaurant) request.getAttribute("restaurantInCart");

    Double subtotalObject =
        (Double) request.getAttribute("subtotal");

    double subtotal =
        subtotalObject == null ? 0.0 : subtotalObject;

    if (menuItemsInCart == null) {
        menuItemsInCart = Collections.emptyList();
    }

    if (cartQuantities == null) {
        cartQuantities = Collections.emptyMap();
    }

    boolean cartEmpty = menuItemsInCart.isEmpty();

    String contextPath = request.getContextPath();
    String cartReturnUrl = contextPath + "/cart";

    int totalQuantity = 0;

    for (Integer quantity : cartQuantities.values()) {
        if (quantity != null && quantity > 0) {
            totalQuantity += quantity;
        }
    }
%>

<!-- NAVBAR -->

<nav class="navbar">

    <a href="<%= contextPath %>/Callrestaurant" class="logo">
        <i class="fa-solid fa-leaf"></i>
        <span>AromaTales</span>
    </a>

    <div class="nav-links">

        <a href="<%= contextPath %>/Callrestaurant">
            Home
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

        <a href="<%= contextPath %>/profile">
            <i class="fa-regular fa-user"></i>
            Profile
        </a>

    </div>

</nav>


<!-- PAGE HEADING -->

<section class="cart-hero">

    <span class="cart-label">
        A LITTLE HAPPINESS, IN EVERY BITE
    </span>

    <h1>Your <span>Cart</span></h1>

    <p>Your delicious picks are waiting for you.</p>

</section>


<main class="cart-section">

<% if (cartEmpty) { %>

    <!-- EMPTY CART -->

    <section class="empty-cart">

        <div class="empty-cart-icon">
            <i class="fa-solid fa-basket-shopping"></i>
        </div>

        <h2>Your cart is waiting!</h2>

        <p>
            Looks like you haven't added anything delicious yet.
            Explore our restaurants and find your favorites.
        </p>

        <a href="<%= contextPath %>/Callrestaurant"
            class="continue-btn">
            Explore Restaurants
        </a>

    </section>

<% } else { %>

    <!-- CART CONTENT -->

    <div class="cart-layout">

        <!-- CART ITEMS SECTION -->

        <section class="cart-items-section">

            <div class="cart-heading">

                <h2>Your Items</h2>

                <span><%= totalQuantity %> items</span>

            </div>


            <!-- RESTAURANT DETAILS -->

            <% if (restaurantInCart != null) { %>

                <div class="restaurant-info">

                    <i class="fa-solid fa-store"></i>

                    <div>

                        <h3>
                            <%= restaurantInCart.getRestaurantName() %>
                        </h3>

                        <p>
                            <%= restaurantInCart.getCuisineType() %>
                        </p>

                    </div>

                </div>

            <% } %>


            <!-- CART ITEM LOOP -->

            <% for (MenuItem item : menuItemsInCart) {

                int quantity = cartQuantities.getOrDefault(
                    item.getMenuItemId(), 0
                );

                if (quantity <= 0) {
                    continue;
                }

                double itemTotal = item.getPrice() * quantity;

                String imagePath = item.getItemImage();

                if (imagePath == null || imagePath.trim().isEmpty()) {

                    imagePath = contextPath + "/assets/images/default-food.jpg";

                } else if (imagePath.startsWith("http://")
                        || imagePath.startsWith("https://")) {

                    // Keep external image URL unchanged

                } else {

                    imagePath = contextPath + "/"
                        + imagePath.replaceFirst("^/+", "");
                }
            %>

                <article class="cart-item">

                    <!-- ITEM IMAGE -->

                    <div class="cart-item-image">

                        <img src="<%= imagePath %>"
                            alt="<%= item.getItemName() %>">

                    </div>


                    <!-- ITEM DETAILS -->

                    <div class="cart-item-details">

                        <h3>
                            <%= item.getItemName() %>
                        </h3>

                        <p>
                            <%= item.getDescription() %>
                        </p>

                        <span class="cart-item-price">
                            ₹<%= String.format("%.2f", item.getPrice()) %>
                        </span>


                        <!-- QUANTITY AND ITEM TOTAL -->

                        <div class="cart-item-actions">

                            <div class="quantity-control">

                                <!-- DECREASE QUANTITY -->

                                <form action="<%= contextPath %>/update-cart"
                                    method="post"
                                    class="quantity-form">

                                    <input type="hidden"
                                        name="menuItemId"
                                        value="<%= item.getMenuItemId() %>">

                                    <input type="hidden"
                                        name="action"
                                        value="decrease">

                                    <input type="hidden"
                                        name="returnUrl"
                                        value="<%= cartReturnUrl %>">

                                    <button type="submit"
                                        class="quantity-btn">

                                        <i class="fa-solid fa-minus"></i>

                                    </button>

                                </form>


                                <!-- CURRENT QUANTITY -->

                                <span class="quantity-number">
                                    <%= quantity %>
                                </span>


                                <!-- INCREASE QUANTITY -->

                                <form action="<%= contextPath %>/update-cart"
                                    method="post"
                                    class="quantity-form">

                                    <input type="hidden"
                                        name="menuItemId"
                                        value="<%= item.getMenuItemId() %>">

                                    <input type="hidden"
                                        name="action"
                                        value="increase">

                                    <input type="hidden"
                                        name="returnUrl"
                                        value="<%= cartReturnUrl %>">

                                    <button type="submit"
                                        class="quantity-btn">

                                        <i class="fa-solid fa-plus"></i>

                                    </button>

                                </form>

                            </div>


                            <!-- ITEM TOTAL -->

                            <span class="item-total">
                                ₹<%= String.format("%.2f", itemTotal) %>
                            </span>

                        </div>


                        <!-- REMOVE ITEM -->

                        <form action="<%= contextPath %>/remove-from-cart"
                            method="post"
                            class="remove-item-form">

                            <input type="hidden"
                                name="menuItemId"
                                value="<%= item.getMenuItemId() %>">

                            <button type="submit" class="remove-item-btn">

                                <i class="fa-regular fa-trash-can"></i>
                                Remove

                            </button>

                        </form>

                    </div>

                </article>

            <% } %>


            <!-- BACK TO MENU -->

            <% if (restaurantInCart != null) { %>

                <a href="<%= contextPath %>/menu?restaurantId=<%= restaurantInCart.getRestaurantId() %>"
                    class="back-menu">

                    <i class="fa-solid fa-arrow-left"></i>
                    Back to Menu

                </a>

            <% } else { %>

                <a href="<%= contextPath %>/Callrestaurant"
                    class="back-menu">

                    <i class="fa-solid fa-arrow-left"></i>
                    Explore Restaurants

                </a>

            <% } %>

        </section>


        <!-- BILL SUMMARY -->

        <aside class="bill-card">

            <h2>Bill Details</h2>


            <div class="bill-row">

                <span>Item Total</span>

                <span>
                    ₹<%= String.format("%.2f", subtotal) %>
                </span>

            </div>


            <div class="bill-row">

                <span>Delivery Fee</span>

                <span class="bill-note">
                    Calculated at checkout
                </span>

            </div>


            <div class="bill-row">

                <span>Taxes</span>

                <span class="bill-note">
                    Calculated at checkout
                </span>

            </div>


            <div class="bill-divider"></div>


            <div class="bill-row bill-total">

                <strong>Subtotal</strong>

                <strong>
                    ₹<%= String.format("%.2f", subtotal) %>
                </strong>

            </div>


         <a href="<%= request.getContextPath() %>/checkout"
   class="checkout-btn">
    Proceed to Checkout
    <i class="fa-solid fa-arrow-right"></i>
</a>


            <p class="bill-footer">

                <i class="fa-solid fa-heart"></i>

                Made with love, served with flavor.

            </p>

        </aside>

    </div>

<% } %>

</main>


<!-- FOOTER -->

<footer class="footer">

    <a href="<%= contextPath %>/Callrestaurant"
        class="footer-logo">

        <i class="fa-solid fa-leaf"></i>
        AromaTales

    </a>

    <p>Every flavor has a story!</p>

    <span>© 2026 AromaTales. All rights reserved.</span>

</footer>

</body>
</html>
