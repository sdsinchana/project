<!DOCTYPE html>
<html lang="en">

<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Register</title>
  <link rel="icon" href="https://www.x-workz.in/Logo.png">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <script src="https://cdn.jsdelivr.net/npm/axios/dist/axios.min.js"></script>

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
      <a href="index" class="btn btn-warning text-dark">Home</a>
      <a href="loginUser" class="btn btn-warning text-dark">Login</a>
    </div>
  </header>


 <!-- Form Section -->
  <div class="container form-card card shadow-lg rounded-4">
    <div class="card-body p-4">
      <!-- Heading above form -->
      <h3 class="text-center mb-4 text-primary">User Registration</h3>


<!-- Success message
<c:if test="${not empty successMessage}">
    <div class="alert alert-success">
        ${successMessage}
    </div>
</c:if>
-->

<!-- Validation Errors
 <c:if test="${not empty allErrors}">
     <div class="alert alert-danger rounded-3">
         <strong>Please fix the following errors:</strong>
         <ul>
             <c:forEach var="err" items="${allErrors}">
                 <li>${err}</li>
             </c:forEach>
         </ul>
     </div>
 </c:if>  -->


    <form id ="registerForm" modelAttribute="userDto" action="userRegistration" method="post">
              <div class="row mb-3"><b>

                <div class="col">
                  <label for="firstname" class="form-label">First Name</label>
                  <input type="text" class="form-control" name="firstName" id="firstname" placeholder="Enter first name" required >
                  <span id="firstnameError" class="text-danger small"></span>
                </div>

                <div class="col">
                  <label for="lastname" class="form-label">Last Name</label>
                  <input type="text" class="form-control" name="lastName" id="lastname" placeholder="Enter last name" required>
                  <span id="lastnameError" class ="text-danger small"></span>
                </div>
              </div>

              <div class="mb-3">
                <label for="email" class="form-label">Email</label>
                <input type="email" class="form-control" name="email" id="email" placeholder="Enter email" required >
                <span id="emailError" class="text-danger small"></span>
              </div>

              <div class="mb-3">
                <label for="phonenumber" class="form-label">Phone Number</label>
                <input type="phonenumber" class="form-control" name="phoneNumber" id="phno" placeholder="Enter phone number" required>
                <span id="phonenumberError" class="text-danger small"></span>
              </div>

              <div class="mb-3">
                <label for="dob" class="form-label">Date of Birth</label>
                <input type="date" class="form-control" name="dob" id="dob" required>
                <span id = "dobError" class="text-danger small"></span>
              </div>

              <div class="mb-3">
                <label class="form-label d-block">Gender</label>
                <div class="form-check form-check-inline">
                  <input class="form-check-input" type="radio" name="gender" id="male" value="Male" required>
                  <label class="form-check-label" for="male">Male</label>
                </div>
                <div class="form-check form-check-inline">
                  <input class="form-check-input" type="radio" name="gender" id="female" value="Female" required>
                  <label class="form-check-label" for="female">Female</label>
                </div>
                <span id="genderError" style="color:red; font-size:small;"></span>
              </div>

              <div class="row mb-3">
                <div class="col-md-6">
                  <label for="country" class="form-label">Country</label>
                  <input type="text" class="form-control" name="country" id="country" placeholder="Enter country" required>
                  <span id = "countryError" class= "text-danger small"></span>
                </div>

                <div class="col-md-6">
                  <label for="state" class="form-label">State</label>
                  <input type="text" class="form-control" name="state" id="state" placeholder="Enter state" required>
                  <span id="stateError" class= "text-danger small"></span>
                </div>
              </div>

              <div class="row mb-3">
                <div class="col-md-6">
                  <label for="city" class="form-label">City</label>
                  <input type="text" class="form-control" name="city" id="city" placeholder="Enter city" required>
                  <span id="cityError" class= "text-danger small"></span>
                </div>
                <div class="col-md-6">
                  <label for="pincode" class="form-label">Pincode</label>
                  <input type="text" class="form-control" name="pincode" id="pincode" placeholder="Enter pincode" required>
                  <span id="pincodeError" class= "text-danger small"></span>
                </div>
              </div>

              <div class="mb-3">
                <label for="password" class="form-label">Password</label>
                <input type="password" class="form-control" name="password" id="password" placeholder="Enter password" required>
                <span id="passwordError" class="text-danger small"></span>
              </div>

              <div class="mb-4">
                <label for="confirmpassword" class="form-label">Confirm Password</label>
                <input type="password" class="form-control" name="confirmPassword" id="confirmpassword" placeholder="Confirm password" required>
                <span id="confirmpasswordError" class="text-danger small"></span>
              </div>

              <div class="d-grid">
                <button type="submit" id="submitBtn" class="btn btn-primary btn-lg rounded-3" disabled>Submit</button>
              </div>
            </form>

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
        <script src="resource\script\validation.js"></script>

</body>
</html>
