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

<div class="container my-5">
  <div class="card shadow-lg p-4 mx-auto" style="max-width: 500px; border-radius: 15px;">
    <h3 class="text-center mb-4 text-primary">Reset Password</h3>

    <!-- Form 1: Email + Send OTP -->
    <form action="sendOtp" method="post" class="mb-3">
      <div class="mb-3">
        <input type="email" name="email" class="form-control" placeholder="Enter your email" required>
      </div>
      <div class="d-grid">
        <button type="submit" class="btn btn-warning">Send OTP</button>
      </div>
      <small id="emailMsg" class="text-danger"></small>
    </form>

    <!-- Form 2: Hidden Email + OTP + Submit -->
    <form action="verifyOtp" method="post">
      <!-- Hidden email (pre-filled after Form 1 success) -->
      <input type="hidden" name="hiddenEmail" value="${email}">

      <div class="mb-3">
        <input type="text" name="otp" class="form-control" placeholder="Enter OTP" required>
      </div>

      <div class="d-grid">
        <button type="submit" class="btn btn-primary">Submit</button>
      </div>
      <small id="otpMsg" class="text-danger"></small>
    </form>
  </div>
</div>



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


  </body>
  </html>