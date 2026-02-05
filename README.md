# **CSC517_Program2_Movie_Ticketing_System**

## **👥 Team Members**
1. **Vansh Dodiya**
2. **Aditya Pai**
3. **Riya Bihani**

---

The link to the website: http://152.7.178.100/

---

The Movie Ticketing Software System allows users to seamlessly browse and book movie tickets, while providing admins with tools to manage bookings, and user data. With an intuitive interface, the system ensures a smooth experience for both moviegoers and administrators alike.

---

The movie ticketing system has 2 main modules Admin and User module.

Admin Module
---
1. Login Page:
   - Username: admin
   - Password: teampvr
   - 'Sign up' button will redirect to a form to create a new user.
2. Admin Dashboard
   - Users Button
     - 'Users' button when clicked will redirect to view all the exisitin user.
     - 'Edit' button when clicked will redirect to edit an existing user details.
     - 'Delete' button when clicked will delete an existing user.
     - Admin cannot be deleted
     - 'Add User' button when clicked will redirect a form where details of a new user can be filled to create a new user.
       
   - Movies Button
     - 'View Shows' when clicked will redirect to view all the shows of a movie.
       - 'Add new Show' when clicked will redirect a form where details of a new show can be filled to create a new show.
       - 'Edit' button when clicked will redirect to edit an existing show details.
       - 'Delete' button when clicked will delete an existing show.
     - 'Edit' button when clicked will redirect to edit an existing movie details.
     - 'Delete' button when clicked will delete an existing movie.
     - 'Add New Movie' button when clicked will redirect a form where details of a new movie can be filled to create a new movie.
       
   - Tickets Button
     - 'Search Bar' search bar is implemented where a user can search movies.
     - The status of the ticket can be changed from booked to cancelled by selecting from the drop down menu and clicking on 'Update' button.
     - 'Delete' button when clicked will delete an existing ticket.
     - 'Add Ticket' button when clicked will redirect a form where details of a new ticket can be filled to create a new ticket(Details can be selected from the drop down menu).
   - My Profile
     - 'My Profile' button when clciked will show the details of the Admin and can also edit the profile by clicking on 'Edit Profile'
   - Logout
     - 'Logout' button when clicked will log the user out and redirect to login page.

User Module
---
1. Login Page:
   - 'Sign up' button will redirect to a form to create a new user.
2. User Dashboard
   - All the currently availble movies and also the upcoming movies will be displayed.
   -'Book Ticket' button when clicked of a specific movie will redirect to all the shows of a specific movie.
      - 'Book Ticket' button of a specific show will be redirected to select the number of tickets and select a card for payment.
      - If a user wants to add a card -> click on 'Add New Card' which will redirect to add a new card.
      - After selecting number of tickets and card -> 'Confirm Booking' button can be clicked.
3. My Profile
     - 'My Profile' button when clciked will show the details of the User and can also edit the profile by clicking on 'Edit Profile'
4. Logout
     - 'Logout' button when clicked will log the user out and redirect to login page.
5. My Tickets
   - 'My Tickets' button when clicked will display all the past purchases of the ticket
   - 'Cancel' button can be clicked to cancel the bookings



## **📌 Project Setup Instructions**
Follow these steps to set up and run the **Movie Ticketing System** on your local machine.

### **Step 1: Install Dependencies**
Ensure you have **Ruby on Rails** installed, then run:

```sh
bundle install
```

### **Step 2: Set Up the Database**
Run the following commands to **create, migrate, and seed** the database:

```sh
rails db:create
rails db:migrate
rails db:seed
```


# Installing `libvips` for Active Storage Image Processing

To enable image variant processing in **Rails Active Storage** (using `vips`), you need to install the `libvips` library.

---

## 🛠 **1. Install `libvips`**

### ✅ **For Ubuntu/Debian:**
```bash
sudo apt-get update
sudo apt-get install libvips
```

### ✅ **For Mac (using Homebrew):**
```bash
brew install vips
```

### ✅ **For Fedora/CentOS:**
```bash
sudo dnf install vips
```

---

## 📌 **2. Verify Installation**
To confirm that `vips` is installed successfully, run:
```bash
vips --version
```

### **Step 3: Start the Development Server**
Use the following command to start the Rails server along with **TailwindCSS** and other required processes:

```sh
./bin/dev
```

This will start the application and you can access it at **`http://localhost:3000`**.

---

## **✅ You're Ready!**
Now, the **Movie Ticketing System** should be up and running. 🚀🎬  

Let me know if you need any modifications! 😊
