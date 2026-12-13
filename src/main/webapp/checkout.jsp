
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
    import="java.util.List,com.aromatales.model.CartItem,com.aromatales.model.MenuItem,com.aromatales.model.UserAddress" %>

<%
    String contextPath = request.getContextPath();

    List<CartItem> cartItems =
        (List<CartItem>) request.getAttribute("cartItems");

    List<MenuItem> menuItems =
        (List<MenuItem>) request.getAttribute("menuItems");

    List<UserAddress> addresses =
        (List<UserAddress>) request.getAttribute("addresses");

    Double itemTotalValue =
        (Double) request.getAttribute("itemTotal");

    Double deliveryFeeValue =
        (Double) request.getAttribute("deliveryFee");

    Double platformFeeValue =
        (Double) request.getAttribute("platformFee");

    Double grandTotalValue =
        (Double) request.getAttribute("grandTotal");

    double itemTotal = itemTotalValue == null ? 0 : itemTotalValue;
    double deliveryFee = deliveryFeeValue == null ? 0 : deliveryFeeValue;
    double platformFee = platformFeeValue == null ? 0 : platformFeeValue;
    double grandTotal = grandTotalValue == null ? 0 : grandTotalValue;

    String checkoutError =
        (String) session.getAttribute("checkoutError");

    String checkoutSuccess =
        (String) session.getAttribute("checkoutSuccess");

    session.removeAttribute("checkoutError");
    session.removeAttribute("checkoutSuccess");

    String selectedAddressId = request.getParameter("addressId");

    if (selectedAddressId == null && addresses != null) {
        for (UserAddress address : addresses) {
            if (address.isDefault()) {
                selectedAddressId =
                    String.valueOf(address.getAddressId());
                break;
            }
        }

        if (selectedAddressId == null && !addresses.isEmpty()) {
            selectedAddressId =
                String.valueOf(addresses.get(0).getAddressId());
        }
    }

    boolean hasAddresses =
        addresses != null && !addresses.isEmpty();
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Checkout | AromaTales</title>

    <link rel="stylesheet"
          href="<%= contextPath %>/checkout.css">
    <link rel="stylesheet"
          href="<%= contextPath %>/botanical.css">

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@500;600;700&display=swap"
          rel="stylesheet">

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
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

<header class="checkout-navbar">

    <a href="<%= contextPath %>/Callrestaurant" class="brand">
        <i class="fa-solid fa-leaf"></i>
        <span>AromaTales</span>
    </a>

    <div class="checkout-progress">
        <div class="progress-step completed">
            <span><i class="fa-solid fa-check"></i></span>
            <small>Cart</small>
        </div>

        <div class="progress-line active"></div>

        <div class="progress-step active">
            <span>2</span>
            <small>Checkout</small>
        </div>

        <div class="progress-line"></div>

        <div class="progress-step">
            <span>3</span>
            <small>Payment</small>
        </div>
    </div>

    <a href="<%= contextPath %>/cart" class="back-cart">
        <i class="fa-solid fa-arrow-left"></i>
        Back to Cart
    </a>

</header>


<main class="checkout-container">

    <div class="checkout-heading">
        <div>
            <p class="eyebrow">ALMOST THERE!</p>
            <h1>Complete your order</h1>
            <p class="heading-subtitle">
                A delicious meal is just a few steps away.
            </p>
        </div>

        <div class="secure-note">
            <i class="fa-solid fa-shield-halved"></i>
            Secure Checkout
        </div>
    </div>


    <% if (checkoutError != null) { %>
        <div class="checkout-alert">
            <i class="fa-solid fa-circle-exclamation"></i>
            <%= checkoutError %>
        </div>
    <% } %>

    <% if (checkoutSuccess != null) { %>
        <div class="checkout-success">
            <i class="fa-solid fa-circle-check"></i>
            <%= checkoutSuccess %>
        </div>
    <% } %>


    <div class="checkout-layout">

        <section class="checkout-main">

            <!-- DELIVERY ADDRESS -->

            <div class="checkout-card">

                <div class="section-heading">
                    <div class="section-icon">
                        <i class="fa-solid fa-location-dot"></i>
                    </div>

                    <div>
                        <h2>Delivery address</h2>
                        <p>Where would you like your order delivered?</p>
                    </div>
                </div>


                <% if (hasAddresses) { %>

                    <form action="<%= contextPath %>/payment"
                          method="post"
                          id="checkoutForm">

                        <div class="address-list">

                            <% for (UserAddress address : addresses) {

                                String currentAddressId =
                                    String.valueOf(address.getAddressId());

                                boolean selected =
                                    currentAddressId.equals(selectedAddressId);

                                String type = address.getAddressType();

                                String addressIcon =
                                    "HOME".equalsIgnoreCase(type)
                                    ? "fa-house"
                                    : "fa-location-dot";
                            %>

                                <label class="address-option <%= selected ? "selected" : "" %>">

                                    <input type="radio"
                                           name="addressId"
                                           value="<%= address.getAddressId() %>"
                                           <%= selected ? "checked" : "" %>
                                           required>

                                    <span class="radio-custom"></span>

                                    <div class="address-details">

                                        <div class="address-top">
                                            <div class="address-type">
                                                <i class="fa-solid <%= addressIcon %>"></i>

                                                <strong><%= address.getAddressType() %></strong>

                                                <% if (address.isDefault()) { %>
                                                    <span class="default-badge">
                                                        DEFAULT
                                                    </span>
                                                <% } %>
                                            </div>
                                        </div>

                                        <h3><%= address.getRecipientName() %></h3>

                                        <p>
                                            <%= address.getAddressLine() %>

                                            <% if (address.getLandmark() != null
                                                && !address.getLandmark().trim().isEmpty()) { %>
                                                , <%= address.getLandmark() %>
                                            <% } %>
                                        </p>

                                        <p>
                                            <%= address.getCity() %>,
                                            <%= address.getState() %>
                                            - <%= address.getPincode() %>
                                        </p>

                                        <p class="address-phone">
                                            <i class="fa-solid fa-phone"></i>
                                            <%= address.getPhone() %>
                                        </p>

                                    </div>

                                </label>

                            <% } %>

                        </div>
                        <!-- PAYMENT METHOD -->

						<div class="payment-method-section">
						
						    <div class="section-heading">
						        <div class="section-icon">
						            <i class="fa-solid fa-wallet"></i>
						        </div>
						
						        <div>
						            <h2>Payment Method</h2>
						            <p>Choose how you would like to pay.</p>
						        </div>
						    </div>
						
						    <div class="payment-method-list">
						
						        <label class="payment-method-option selected">
						            <input type="radio"
						                   name="paymentMethod"
						                   value="UPI"
						                   checked
						                   required>
						
						            <span class="payment-method-icon">
						                <i class="fa-solid fa-mobile-screen-button"></i>
						            </span>
						
						            <span class="payment-method-details">
						                <strong>UPI</strong>
						                <small>Google Pay, PhonePe, Paytm</small>
						            </span>
						
						            <span class="radio-custom"></span>
						        </label>
						
						        <label class="payment-method-option">
						            <input type="radio"
						                   name="paymentMethod"
						                   value="CREDIT_CARD">
						
						            <span class="payment-method-icon">
						                <i class="fa-regular fa-credit-card"></i>
						            </span>
						
						            <span class="payment-method-details">
						                <strong>Credit Card</strong>
						                <small>Pay using your credit card</small>
						            </span>
						
						            <span class="radio-custom"></span>
						        </label>
						
						        <label class="payment-method-option">
						            <input type="radio"
						                   name="paymentMethod"
						                   value="DEBIT_CARD">
						
						            <span class="payment-method-icon">
						                <i class="fa-regular fa-credit-card"></i>
						            </span>
						
						            <span class="payment-method-details">
						                <strong>Debit Card</strong>
						                <small>Pay using your debit card</small>
						            </span>
						
						            <span class="radio-custom"></span>
						        </label>
						
						        <label class="payment-method-option">
						            <input type="radio"
						                   name="paymentMethod"
						                   value="NET_BANKING">
						
						            <span class="payment-method-icon">
						                <i class="fa-solid fa-building-columns"></i>
						            </span>
						
						            <span class="payment-method-details">
						                <strong>Net Banking</strong>
						                <small>Pay through your bank</small>
						            </span>
						
						            <span class="radio-custom"></span>
						        </label>
						
						        <label class="payment-method-option">
						            <input type="radio"
						                   name="paymentMethod"
						                   value="WALLET">
						
						            <span class="payment-method-icon">
						                <i class="fa-solid fa-wallet"></i>
						            </span>
						
						            <span class="payment-method-details">
						                <strong>Wallet</strong>
						                <small>Use a supported digital wallet</small>
						            </span>
						
						            <span class="radio-custom"></span>
						        </label>
						
						        <label class="payment-method-option">
						            <input type="radio"
						                   name="paymentMethod"
						                   value="COD">
						
						            <span class="payment-method-icon">
						                <i class="fa-solid fa-money-bill-wave"></i>
						            </span>
						
						            <span class="payment-method-details">
						                <strong>Cash on Delivery</strong>
						                <small>Pay when your order arrives</small>
						            </span>
						
						            <span class="radio-custom"></span>
						        </label>
						
						    </div>
						
						</div>

                        <input type="hidden"
                               name="contactless"
                               id="contactlessHidden"
                               value="false">

                        <input type="hidden"
                               name="avoidCalling"
                               id="avoidCallingHidden"
                               value="false">

                        <input type="hidden"
                               name="deliveryNote"
                               id="deliveryNoteHidden">

                    </form>

                <% } else { %>

                    <div class="no-address">
                        <div class="empty-address-icon">
                            <i class="fa-solid fa-house-circle-exclamation"></i>
                        </div>

                        <h3>No saved addresses yet</h3>

                        <p>
                            Add your delivery address to continue.
                        </p>
                    </div>

                <% } %>


                <button type="button"
                        class="add-address-trigger"
                        onclick="toggleAddressForm()">

                    <i class="fa-solid fa-plus"></i>

                    <%= hasAddresses
                        ? "Add a new address"
                        : "Add your delivery address" %>

                </button>


                <!-- NEW ADDRESS FORM -->

                <div class="new-address-form" id="newAddressForm">

                    <div class="new-address-heading">
                        <div>
                            <h3>Add a new address</h3>
                            <p>Enter your delivery details.</p>
                        </div>

                        <button type="button"
                                class="close-form"
                                onclick="toggleAddressForm()">
                            <i class="fa-solid fa-xmark"></i>
                        </button>
                    </div>


                    <form action="<%= contextPath %>/checkout"
                          method="post"
                          class="address-form">

                        <input type="hidden"
                               name="action"
                               value="addAddress">

                        <div class="form-row">

                            <div class="form-group">
                                <label>Recipient name *</label>

                                <input type="text"
                                       name="recipientName"
                                       placeholder="Enter full name"
                                       maxlength="100"
                                       required>
                            </div>

                            <div class="form-group">
                                <label>Phone number *</label>

                                <input type="tel"
                                       name="phone"
                                       placeholder="10-digit mobile number"
                                       pattern="[6-9][0-9]{9}"
                                       maxlength="10"
                                       required>
                            </div>

                        </div>


                        <div class="form-group">
                            <label>Address type *</label>

                            <div class="address-type-options">

                                <label>
                                    <input type="radio"
                                           name="addressType"
                                           value="HOME"
                                           checked>
                                    <span>
                                        <i class="fa-solid fa-house"></i>
                                        Home
                                    </span>
                                </label>

                                <label>
                                    <input type="radio"
                                           name="addressType"
                                           value="WORK">
                                    <span>
                                        <i class="fa-solid fa-briefcase"></i>
                                        Work
                                    </span>
                                </label>

                                <label>
                                    <input type="radio"
                                           name="addressType"
                                           value="OTHER">
                                    <span>
                                        <i class="fa-solid fa-location-dot"></i>
                                        Other
                                    </span>
                                </label>

                            </div>
                        </div>


                        <div class="form-group">
                            <label>Full address *</label>

                            <textarea name="addressLine"
                                      placeholder="House / Flat number, Street, Area"
                                      rows="3"
                                      maxlength="500"
                                      required></textarea>
                        </div>


                        <div class="form-group">
                            <label>Landmark</label>

                            <input type="text"
                                   name="landmark"
                                   placeholder="Nearby landmark (optional)"
                                   maxlength="150">
                        </div>


                        <div class="form-row">

                            <div class="form-group">
                                <label>City *</label>

                                <input type="text"
                                       name="city"
                                       placeholder="City"
                                       maxlength="100"
                                       required>
                            </div>

                            <div class="form-group">
                                <label>State *</label>

                                <input type="text"
                                       name="state"
                                       placeholder="State"
                                       maxlength="100"
                                       required>
                            </div>

                        </div>


                        <div class="form-group">
                            <label>Pincode *</label>

                            <input type="text"
                                   name="pincode"
                                   placeholder="6-digit pincode"
                                   pattern="[0-9]{6}"
                                   maxlength="6"
                                   required>
                        </div>


                        <label class="default-address-check">
                            <input type="checkbox" name="isDefault">
                            <span>Save as my default address</span>
                        </label>


                        <div class="address-form-actions">

                            <button type="button"
                                    class="cancel-address"
                                    onclick="toggleAddressForm()">
                                Cancel
                            </button>

                            <button type="submit"
                                    class="save-address">
                                Save Address
                                <i class="fa-solid fa-arrow-right"></i>
                            </button>

                        </div>

                    </form>

                </div>

            </div>


            <!-- DELIVERY INSTRUCTIONS -->

            <div class="checkout-card">

                <div class="section-heading">
                    <div class="section-icon">
                        <i class="fa-solid fa-motorcycle"></i>
                    </div>

                    <div>
                        <h2>Delivery instructions</h2>
                        <p>Let us know how you would like your order delivered.</p>
                    </div>
                </div>


                <div class="delivery-instructions">

                    <label class="instruction-option">
                        <input type="checkbox"
                               id="contactless"
                               onchange="updateInstructions()">

                        <span>
                            <i class="fa-solid fa-bell-slash"></i>
                            Leave at the door
                        </span>
                    </label>

                    <label class="instruction-option">
                        <input type="checkbox"
                               id="avoidCalling"
                               onchange="updateInstructions()">

                        <span>
                            <i class="fa-solid fa-phone-slash"></i>
                            Avoid calling
                        </span>
                    </label>

                </div>


                <div class="form-group delivery-note-group">
                    <label>Note for the delivery partner</label>

                    <textarea id="deliveryNote"
                              rows="2"
                              maxlength="250"
                              placeholder="E.g. Please ring the doorbell..."
                              oninput="updateInstructions()"></textarea>
                </div>

            </div>


            <!-- ORDER ITEMS -->

            <div class="checkout-card">

                <div class="section-heading">
                    <div class="section-icon">
                        <i class="fa-solid fa-bag-shopping"></i>
                    </div>

                    <div>
                        <h2>Your order</h2>
                        <p>
                            <%= cartItems.size() %> different items in your cart
                        </p>
                    </div>
                </div>


                <div class="checkout-items">

                    <% for (int i = 0; i < cartItems.size(); i++) {

                        CartItem cartItem = cartItems.get(i);
                        MenuItem menuItem = menuItems.get(i);

                        double lineTotal =
                            menuItem.getPrice() * cartItem.getQuantity();

                        String imagePath = menuItem.getItemImage();

                        if (imagePath == null || imagePath.trim().isEmpty()) {
                            imagePath = "assets/images/default-food.jpg";
                        }

                        if (!imagePath.startsWith("http")
                            && !imagePath.startsWith("/")) {
                            imagePath = contextPath + "/" + imagePath;
                        }
                    %>

                        <div class="checkout-item">

                            <img src="<%= imagePath %>"
                                 alt="<%= menuItem.getItemName() %>"
                                 class="checkout-item-image">

                            <div class="checkout-item-info">
                                <h3><%= menuItem.getItemName() %></h3>

                                <p>
                                    ₹<%= String.format("%.2f", menuItem.getPrice()) %>
                                    × <%= cartItem.getQuantity() %>
                                </p>
                            </div>

                            <strong class="checkout-item-price">
                                ₹<%= String.format("%.2f", lineTotal) %>
                            </strong>

                        </div>

                    <% } %>

                </div>


                <a href="<%= contextPath %>/cart"
                   class="edit-cart-link">
                    <i class="fa-regular fa-pen-to-square"></i>
                    Edit your cart
                </a>

            </div>

        </section>


        <!-- BILL SUMMARY -->

        <aside class="checkout-sidebar">

            <div class="bill-card">

                <div class="bill-heading">
                    <h2>Bill details</h2>
                    <i class="fa-solid fa-receipt"></i>
                </div>


                <div class="bill-row">
                    <span>Item total</span>
                    <strong>₹<%= String.format("%.2f", itemTotal) %></strong>
                </div>


                <div class="bill-row">
                    <span>Delivery fee</span>

                    <strong class="<%= deliveryFee == 0 ? "free-delivery" : "" %>">
                        <% if (deliveryFee == 0) { %>
                            FREE
                        <% } else { %>
                            ₹<%= String.format("%.2f", deliveryFee) %>
                        <% } %>
                    </strong>
                </div>


                <div class="bill-row">
                    <span>Platform fee</span>
                    <strong>₹<%= String.format("%.2f", platformFee) %></strong>
                </div>


                <div class="bill-divider"></div>


                <div class="bill-total">
                    <span>To Pay</span>
                    <strong>₹<%= String.format("%.2f", grandTotal) %></strong>
                </div>


                <p class="bill-note">
                    <i class="fa-solid fa-circle-info"></i>
                    Final charges will be confirmed before payment.
                </p>


                <button type="submit"
                        form="checkoutForm"
                        class="continue-payment-btn"
                        <%= hasAddresses ? "" : "disabled" %>>

                    Continue to Payment
                    <i class="fa-solid fa-arrow-right"></i>

                </button>


                <div class="checkout-assurance">
                    <div>
                        <i class="fa-solid fa-lock"></i>
                        <span>Secure checkout</span>
                    </div>

                    <div>
                        <i class="fa-solid fa-leaf"></i>
                        <span>Made with care</span>
                    </div>
                </div>

            </div>


            <div class="help-card">
                <div class="help-icon">
                    <i class="fa-regular fa-circle-question"></i>
                </div>

                <div>
                    <h3>Need help?</h3>
                    <p>We're here to help with your order.</p>

					<a href="${pageContext.request.contextPath}/help-support.jsp"
  						 class="help-link">
                        Visit Help & Support
                        <i class="fa-solid fa-arrow-right"></i>
					</a>
                    
                </div>
            </div>


            <div class="checkout-footer-note">
                <i class="fa-solid fa-heart"></i>
                Thank you for choosing AromaTales.
                <br>
                Every flavor has a story!
            </div>

        </aside>

    </div>

</main>


<footer class="checkout-footer">
    <p>© 2026 AromaTales. Every flavor has a story!</p>
</footer>


<script>

    function toggleAddressForm() {
        const form = document.getElementById("newAddressForm");

        form.classList.toggle("show");

        if (form.classList.contains("show")) {
            form.scrollIntoView({
                behavior: "smooth",
                block: "center"
            });
        }
    }


    // Highlight selected address
    document.querySelectorAll(
        '.address-option input[type="radio"]'
    ).forEach(function(radio) {

        radio.addEventListener("change", function() {

            document.querySelectorAll(".address-option")
                .forEach(function(card) {
                    card.classList.remove("selected");
                });

            this.closest(".address-option")
                .classList.add("selected");

        });

    });


    // Pass delivery instructions with the payment form
    function updateInstructions() {

        const contactless =
            document.getElementById("contactless");

        const avoidCalling =
            document.getElementById("avoidCalling");

        const deliveryNote =
            document.getElementById("deliveryNote");

        document.getElementById("contactlessHidden").value =
            contactless.checked ? "true" : "false";

        document.getElementById("avoidCallingHidden").value =
            avoidCalling.checked ? "true" : "false";

        document.getElementById("deliveryNoteHidden").value =
            deliveryNote.value;
    }

    updateInstructions();
	
 // Highlight selected payment method

    document.querySelectorAll(
        '.payment-method-option input[type="radio"]'
    ).forEach(function(radio) {

        radio.addEventListener("change", function() {

            document.querySelectorAll(".payment-method-option")
                .forEach(function(option) {
                    option.classList.remove("selected");
                });

            this.closest(".payment-method-option")
                .classList.add("selected");

        });

    });
</script>

</body>
</html>
