
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.aromatales.model.Restaurant" %>

<%
    List<Restaurant> restaurants =
        (List<Restaurant>) request.getAttribute("restaurants");

    String message = (String) session.getAttribute("message");
    session.removeAttribute("message");

    String contextPath = request.getContextPath();
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Manage Restaurants | AromaTales</title>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@500;600;700&display=swap" rel="stylesheet">

<link rel="stylesheet"
 href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<link rel="stylesheet"
 href="<%= contextPath %>/botanical.css">

<style>
:root {
    --brown: #8A5F41;
    --brown-light: #A77F60;
    --cream: #F3E4C9;
    --green: #CCD67F;
    --dark: #35251C;
    --white: #FFFFFF;
    --muted: #81766D;
    --border: #E9DED0;
    --danger: #B94B43;
}

* {
    box-sizing: border-box;
}

body {
    margin: 0;
    font-family: 'DM Sans', sans-serif;
    background: #FAF7F2;
    color: var(--dark);
}

.restaurant-page {
    width: 100%;
    padding: 30px 35px 50px;
}

.page-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 18px;
    margin-bottom: 25px;
}

.page-header h1 {
    font-family: 'Playfair Display', serif;
    font-size: 30px;
    color: var(--brown);
    margin: 0 0 6px;
}

.page-header p {
    color: var(--muted);
    margin: 0;
    font-size: 14px;
}

.primary-btn {
    border: none;
    background: var(--brown);
    color: white;
    padding: 12px 18px;
    border-radius: 9px;
    cursor: pointer;
    font-family: inherit;
    font-weight: 600;
}

.primary-btn:hover {
    background: #70482F;
}

.message {
    background: #EDF3D9;
    color: #52621E;
    padding: 13px 16px;
    border-radius: 8px;
    margin-bottom: 20px;
    font-size: 14px;
}

.toolbar {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 15px;
    flex-wrap: wrap;
    margin-bottom: 20px;
}

.search-box {
    display: flex;
    align-items: center;
    gap: 10px;
    background: white;
    border: 1px solid var(--border);
    border-radius: 9px;
    padding: 11px 14px;
    width: min(100%, 350px);
}

.search-box input {
    border: none;
    outline: none;
    width: 100%;
    font-family: inherit;
    font-size: 14px;
}

.restaurant-count {
    color: var(--muted);
    font-size: 14px;
}

.table-card {
    background: white;
    border: 1px solid var(--border);
    border-radius: 13px;
    overflow-x: auto;
}

table {
    width: 100%;
    border-collapse: collapse;
    min-width: 850px;
}

thead {
    background: #F7EFE4;
}

th, td {
    padding: 16px 14px;
    text-align: left;
    border-bottom: 1px solid #F0E9E0;
    font-size: 13px;
}

th {
    color: var(--brown);
    font-weight: 700;
}

td {
    color: #51443B;
}

.restaurant-name {
    font-weight: 700;
    color: var(--dark);
}

.cuisine {
    color: var(--muted);
}

.status {
    display: inline-block;
    padding: 6px 10px;
    border-radius: 20px;
    font-size: 11px;
    font-weight: 700;
}

.active {
    background: #EDF3D9;
    color: #53641D;
}

.inactive {
    background: #FBE7E4;
    color: #A13C34;
}

.action-buttons {
    display: flex;
    align-items: center;
    gap: 8px;
}

.small-btn {
    border: none;
    padding: 8px 10px;
    border-radius: 7px;
    cursor: pointer;
    font-size: 12px;
    font-family: inherit;
    font-weight: 600;
}

.edit-btn {
    background: #F3E4C9;
    color: #70482F;
}

.toggle-btn {
    background: #EDF3D9;
    color: #53641D;
}

.deactivate-btn {
    background: #FBE7E4;
    color: #A13C34;
}

.empty-row {
    text-align: center;
    padding: 35px;
    color: var(--muted);
}

.modal {
    display: none;
    position: fixed;
    inset: 0;
    background: rgba(35, 25, 19, 0.55);
    z-index: 1000;
    justify-content: center;
    align-items: center;
    padding: 20px;
}

.modal-content {
    background: white;
    width: 100%;
    max-width: 580px;
    max-height: 90vh;
    overflow-y: auto;
    border-radius: 15px;
    padding: 28px;
}

.modal-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 20px;
}

.modal-header h2 {
    font-family: 'Playfair Display', serif;
    color: var(--brown);
    margin: 0;
}

.close-btn {
    background: none;
    border: none;
    font-size: 22px;
    cursor: pointer;
    color: var(--muted);
}

.form-grid {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 15px;
}

.form-group {
    display: flex;
    flex-direction: column;
    gap: 7px;
    margin-bottom: 15px;
}

.form-group.full {
    grid-column: 1 / -1;
}

.form-group label {
    font-size: 13px;
    font-weight: 700;
    color: var(--brown);
}

.form-group input {
    width: 100%;
    padding: 11px 12px;
    border: 1px solid var(--border);
    border-radius: 8px;
    outline: none;
    font-family: inherit;
}

.form-group input:focus {
    border-color: var(--brown-light);
}

.modal-actions {
    display: flex;
    justify-content: flex-end;
    gap: 10px;
    margin-top: 10px;
}

.cancel-btn {
    border: 1px solid var(--border);
    background: white;
    color: var(--muted);
    padding: 11px 17px;
    border-radius: 8px;
    cursor: pointer;
}

@media(max-width: 650px) {
    .restaurant-page {
        padding: 20px 14px;
    }

    .form-grid {
        grid-template-columns: 1fr;
    }

    .form-group.full {
        grid-column: auto;
    }

    .modal-content {
        padding: 20px;
    }
}
</style>
</head>

<body>

	<!-- Botanical Background -->
    <div class="botanical-layer">

        <i class="fa-solid fa-leaf botanical-leaf leaf-1"></i>
        <i class="fa-solid fa-leaf botanical-leaf leaf-2"></i>
        <i class="fa-solid fa-leaf botanical-leaf leaf-3"></i>
        <i class="fa-solid fa-leaf botanical-leaf leaf-4"></i>
        <i class="fa-solid fa-leaf botanical-leaf leaf-5"></i>
        <i class="fa-solid fa-leaf botanical-leaf leaf-6"></i>

    </div>
	

<div class="restaurant-page">

    <div class="page-header">
        <div>
            <h1>Restaurant Management</h1>
            <p>Manage restaurants listed on AromaTales.</p>
        </div>

        <button class="primary-btn" onclick="openAddModal()">
            <i class="fas fa-plus"></i> Add Restaurant
        </button>
    </div>

    <% if (message != null) { %>
        <div class="message">
            <i class="fas fa-circle-check"></i>
            <%= message %>
        </div>
    <% } %>

    <div class="toolbar">

        <div class="search-box">
            <i class="fas fa-search"></i>
            <input type="text" id="restaurantSearch"
                   placeholder="Search restaurants..."
                   onkeyup="searchRestaurants()">
        </div>

        <div class="restaurant-count">
            Total restaurants:
            <strong><%= restaurants == null ? 0 : restaurants.size() %></strong>
        </div>

    </div>

    <div class="table-card">

        <table id="restaurantTable">

            <thead>
                <tr>
                    <th>ID</th>
                    <th>Restaurant</th>
                    <th>Cuisine</th>
                    <th>Delivery Time</th>
                    <th>City</th>
                    <th>Rating</th>
                    <th>Status</th>
                    <th>Actions</th>
                </tr>
            </thead>

            <tbody>

            <% if (restaurants != null && !restaurants.isEmpty()) {
                for (Restaurant r : restaurants) { %>

                <tr>

                    <td><%= r.getRestaurantId() %></td>

                    <td class="restaurant-name">
                        <%= r.getRestaurantName() %>
                    </td>

                    <td class="cuisine">
                        <%= r.getCuisineType() %>
                    </td>

                    <td><%= r.getDeliveryTime() %></td>

                    <td><%= r.getCity() %></td>

                    <td>
                        <i class="fas fa-star" style="color:#D8A93D"></i>
                        <%= r.getRating() %>
                    </td>

                    <td>
                        <% if (r.isActive()) { %>
                            <span class="status active">Active</span>
                        <% } else { %>
                            <span class="status inactive">Inactive</span>
                        <% } %>
                    </td>

                    <td>
                        <div class="action-buttons">

                            <button type="button"
                                class="small-btn edit-btn"
                                onclick="openEditModal(
                                    '<%= r.getRestaurantId() %>',
                                    '<%= r.getRestaurantName().replace("'", "&#39;") %>',
                                    '<%= r.getCuisineType().replace("'", "&#39;") %>',
                                    '<%= r.getDeliveryTime() %>',
                                    '<%= r.getAddress().replace("'", "&#39;") %>',
                                    '<%= r.getCity().replace("'", "&#39;") %>',
                                    '<%= r.getRating() %>',
                                    '<%= r.isActive() %>',
                                    '<%= r.getRestaurantImage() == null ? "" : r.getRestaurantImage().replace("'", "&#39;") %>'
                                )">
                                <i class="fas fa-pen"></i> Edit
                            </button>

                            <form action="<%= contextPath %>/admin/restaurant-management"
                                  method="post">

                                <input type="hidden" name="action"
                                       value="toggleStatus">

                                <input type="hidden" name="restaurantId"
                                       value="<%= r.getRestaurantId() %>">

                                <input type="hidden" name="active"
                                       value="<%= !r.isActive() %>">

                                <% if (r.isActive()) { %>
                                    <button class="small-btn deactivate-btn"
                                            type="submit">
                                        Deactivate
                                    </button>
                                <% } else { %>
                                    <button class="small-btn toggle-btn"
                                            type="submit">
                                        Activate
                                    </button>
                                <% } %>

                            </form>

                        </div>
                    </td>

                </tr>

            <%  }
               } else { %>

                <tr>
                    <td colspan="8" class="empty-row">
                        <i class="fas fa-utensils"></i>
                        <p>No restaurants found.</p>
                    </td>
                </tr>

            <% } %>

            </tbody>
        </table>

    </div>

</div>


<!-- ADD RESTAURANT MODAL -->

<div class="modal" id="addModal">

    <div class="modal-content">

        <div class="modal-header">
            <h2>Add Restaurant</h2>
            <button class="close-btn" onclick="closeModal('addModal')">
                &times;
            </button>
        </div>

        <form action="<%= contextPath %>/admin/restaurant-management"
              method="post">

            <input type="hidden" name="action" value="add">

            <div class="form-grid">

                <div class="form-group">
                    <label>Restaurant Name</label>
                    <input type="text" name="restaurantName" required>
                </div>

                <div class="form-group">
                    <label>Cuisine Type</label>
                    <input type="text" name="cuisineType" required>
                </div>

                <div class="form-group">
                    <label>Delivery Time</label>
                    <input type="text" name="deliveryTime"
                           placeholder="30-40 mins" required>
                </div>

                <div class="form-group">
                    <label>City</label>
                    <input type="text" name="city" required>
                </div>

                <div class="form-group full">
                    <label>Address</label>
                    <input type="text" name="address" required>
                </div>

                <div class="form-group full">
                    <label>Restaurant Image Path</label>
                    <input type="text" name="restaurantImage"
                           placeholder="assets/images/restaurants/example.jpg">
                </div>

            </div>

            <div class="modal-actions">
                <button type="button" class="cancel-btn"
                        onclick="closeModal('addModal')">
                    Cancel
                </button>

                <button type="submit" class="primary-btn">
                    Add Restaurant
                </button>
            </div>

        </form>

    </div>

</div>


<!-- EDIT RESTAURANT MODAL -->

<div class="modal" id="editModal">

    <div class="modal-content">

        <div class="modal-header">
            <h2>Edit Restaurant</h2>
            <button class="close-btn" onclick="closeModal('editModal')">
                &times;
            </button>
        </div>

        <form action="<%= contextPath %>/admin/restaurant-management"
              method="post">

            <input type="hidden" name="action" value="update">

            <input type="hidden" name="restaurantId" id="editId">

            <div class="form-grid">

                <div class="form-group">
                    <label>Restaurant Name</label>
                    <input type="text" name="restaurantName"
                           id="editName" required>
                </div>

                <div class="form-group">
                    <label>Cuisine Type</label>
                    <input type="text" name="cuisineType"
                           id="editCuisine" required>
                </div>

                <div class="form-group">
                    <label>Delivery Time</label>
                    <input type="text" name="deliveryTime"
                           id="editDelivery" required>
                </div>

                <div class="form-group">
                    <label>City</label>
                    <input type="text" name="city"
                           id="editCity" required>
                </div>

                <div class="form-group full">
                    <label>Address</label>
                    <input type="text" name="address"
                           id="editAddress" required>
                </div>

                <div class="form-group">
                    <label>Rating</label>
                    <input type="number" name="rating"
                           id="editRating" min="0" max="5"
                           step="0.1" required>
                </div>

                <div class="form-group">
                    <label>Status</label>
                    <select name="isActive" id="editActive"
                            style="padding:11px;border:1px solid #E9DED0;border-radius:8px;">
                        <option value="true">Active</option>
                        <option value="false">Inactive</option>
                    </select>
                </div>

                <div class="form-group full">
                    <label>Restaurant Image Path</label>
                    <input type="text" name="restaurantImage"
                           id="editImage">
                </div>

            </div>

            <div class="modal-actions">
                <button type="button" class="cancel-btn"
                        onclick="closeModal('editModal')">
                    Cancel
                </button>

                <button type="submit" class="primary-btn">
                    Save Changes
                </button>
            </div>

        </form>

    </div>

</div>


<script>

function openAddModal() {
    document.getElementById("addModal").style.display = "flex";
}

function openEditModal(id, name, cuisine, delivery,
                       address, city, rating, active, image) {

    document.getElementById("editId").value = id;
    document.getElementById("editName").value = name;
    document.getElementById("editCuisine").value = cuisine;
    document.getElementById("editDelivery").value = delivery;
    document.getElementById("editAddress").value = address;
    document.getElementById("editCity").value = city;
    document.getElementById("editRating").value = rating;
    document.getElementById("editActive").value = active;
    document.getElementById("editImage").value = image;

    document.getElementById("editModal").style.display = "flex";
}

function closeModal(id) {
    document.getElementById(id).style.display = "none";
}

function searchRestaurants() {

    let input = document.getElementById("restaurantSearch")
                     .value.toLowerCase();

    let rows = document.querySelectorAll("#restaurantTable tbody tr");

    rows.forEach(row => {

        let text = row.innerText.toLowerCase();

        row.style.display = text.includes(input) ? "" : "none";

    });
}

window.onclick = function(event) {

    if (event.target.classList.contains("modal")) {
        event.target.style.display = "none";
    }

};

</script>

</body>
</html>
