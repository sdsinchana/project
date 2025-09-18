

<!DOCTYPE html>
<html lang="en">

<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>IndexPage</title>
  <link rel="icon" href="https://www.x-workz.in/Logo.png">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    /* To prevent content from hiding behind fixed header/footer */
    body {
      padding-top: 80px; /* space for header */
      padding-bottom: 80px; /* space for footer */
    }
  </style>
</head>

<body class="bg-light">

  <!-- Fixed Header -->
  <header class="bg-dark text-white py-2 fixed-top position-fixed">
    <div class="container-fluid d-flex align-items-center justify-content-between">
      <img src="https://www.x-workz.in/Logo.png" alt="Logo" height="30">
      <h1 class="m-0 text-center flex-grow-1">PET SHOP</h1>
      <a href="userRegistration" class="btn btn-warning text-dark">User Register</a><br>
      <a href="loginUser" class="btn btn-warning text-dark">Login User</a>
    </div>
  </header>

  <!-- Background image section -->
  <main class="d-flex justify-content-center align-items-center text-success"
    style="background: url('https://i.pinimg.com/originals/68/4b/7d/684b7d697d29b379dcfe147c849fa9b2.jpg') no-repeat center center/cover; height: 635px;">
    <h2 class="fw-bold">Welcome to Pet Shop Page</h2>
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

</body>

</html>
