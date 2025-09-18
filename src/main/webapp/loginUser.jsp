<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
 <%@ page isELIgnored="false" %>
 <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>


<!DOCTYPE html>
<html lang="en">

<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Register</title>
  <link rel="icon" href="https://www.x-workz.in/Logo.png">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
 <!-- <script src="validation.js"></script>  -->
  <style>
    body {
      background-color: #f8f9fa;
      min-height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
      padding-top: 50px;   /* to avoid overlap with fixed header */
      padding-bottom: 50px; /* to avoid overlap with fixed footer */
    }

    .form-card {
      width: 100%;
      max-width: 600px;
    }
  </style>
</head>


<body>
<!-- Fixed Header -->
  <header class="bg-dark text-white py-2 fixed-top position-fixed">
    <div class="container-fluid d-flex align-items-center justify-content-between">
      <img src="https://www.x-workz.in/Logo.png" alt="Logo" height="30">
      <h1 class="m-0 text-center flex-grow-1">PET SHOP</h1>
      <a href="userRegister" class="btn btn-warning text-dark">Home</a>
    </div>
  </header>


 <!-- Form Section -->
  <div class="container form-card card shadow-lg rounded-4">
    <div class="card-body p-4">
      <!-- Heading above form -->
      <h3 class="text-center mb-4 text-primary">Login User </h3>

<!-- Login Form -->
<!-- Login Form -->
<main class="container my-5">
    <div class="card shadow-lg p-4 mx-auto" style="max-width: 400px; border-radius: 15px;">
        <section class="container">
            <c:if test="${not empty error}">
                <div class="alert alert-danger">${error}</div>
            </c:if>
        </section>


        <form id="loginForm" action="loginUser" method="post" novalidate>
            <div class="mb-3">
                <b><label class="form-label">Email or Contact</label>
                <input type="text" name="emailOrPhone" id="emailOrPhone" class="form-control" placeholder="Enter email or contact" required>
                <small id="emailmsg" class="text-danger"></small>
            </div>

            <div class="mb-3">
               <b> <label class="form-label">Password</label>
                <input type="password" name="password" id="password" class="form-control" placeholder="Enter password" required>
                <small id="passwordmsg" class="text-danger"></small>
            </div>

            <div class="d-grid">
            <button type="submit" id="loginBtn" class="btn btn-primary btn-lg rounded-3" disabled>Login</button>
            </div>

            <!-- Forgot Password Link -->
            <div class="text-center mt-2">
                <a href="forgotPassword" class="text-decoration-none">Forgot Password?</a>
            </div>
        </form>

        <!-- Register Section -->
        <p class="mt-3 text-center">
            Don't have an account?
            <a href="userRegistration" class="text-danger fw-bold text-decoration-none">Register here</a>
        </p>
    </div>
</main>


  <!-- Fixed Footer -->
    <footer class="bg-dark text-white py-2 fixed-bottom position-fixed text-center">
       <p class="mb-0">&copy; 2025, All Rights Reserved</p>
       <!-- Date/Time fixed to bottom right -->
       <span id="dateTime" class="position-absolute bottom-0 end-0 me-3 mb-1 fw-bold"></span>
     </footer>

      <!-- Script for current date & time -->
       <script>
         function updateDateTime() {
           document.getElementById("dateTime").textContent = new Date().toLocaleString();
         }
         setInterval(updateDateTime, 1000);
         updateDateTime();
       </script>
     <!--   <script src="resource\script\validation.js"></script>  -->



<script>
document.addEventListener('DOMContentLoaded', () => {
  const emailOrPhone = document.getElementById('emailOrPhone');
  const password = document.getElementById('password');
  const loginBtn = document.getElementById('loginBtn');

  function validateForm() {
    let valid = true;

    const value = emailOrPhone.value.trim();

    // Regex for email OR 10-digit phone
    const emailRegex = /^\S+@\S+\.\S+$/;
    const phoneRegex = /^[0-9]{10}$/;

    if (!(emailRegex.test(value) || phoneRegex.test(value))) {
      emailOrPhone.classList.add('is-invalid');
      document.getElementById('emailmsg').textContent = 'Enter valid email or 10-digit phone number.';
      valid = false;
    } else {
      emailOrPhone.classList.remove('is-invalid');
      document.getElementById('emailmsg').textContent = '';
    }

    if (password.value.length < 6) {
      password.classList.add('is-invalid');
      document.getElementById('passwordmsg').textContent = 'Password must be at least 6 characters.';
      valid = false;
    } else {
      password.classList.remove('is-invalid');
      document.getElementById('passwordmsg').textContent = '';
    }

    loginBtn.disabled = !valid;
  }

  emailOrPhone.addEventListener('input', validateForm);
  password.addEventListener('input', validateForm);

  document.getElementById('loginForm').addEventListener('submit', e => {
    validateForm();
    if (loginBtn.disabled) e.preventDefault();
  });
});
</script>



</body>
</html>