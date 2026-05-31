<!DOCTYPE html>
<html lang="en">

<head>

  <meta charset="utf-8">
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
  <meta name="description" content="">
  <meta name="author" content="">

  <title>Login Administrator</title>

  <!-- Custom fonts for this template-->
  <link href="<?php echo base_url(''); ?>admin/vendor/fontawesome-free/css/all.min.css" rel="stylesheet" type="text/css">
  <link href="https://fonts.googleapis.com/css?family=Nunito:200,200i,300,300i,400,400i,600,600i,700,700i,800,800i,900,900i" rel="stylesheet">

  <!-- Custom styles for this template-->
  <link href="<?php echo base_url(''); ?>admin/css/sb-admin-2.min.css" rel="stylesheet">

</head>
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css" rel="stylesheet">

<body class="bg-gradient-primary">

  <div class="container full-height-center">
    <style>
      .full-height-center {
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
      }
    </style>


    <!-- Outer Row -->
    <div class="row justify-content-center">

      <div class="col-xl-100 col-lg-12 col-md-90">

        <div class="card o-hidden border-0 shadow-lg my-5">
          <div class="card-body p-0">
            <!-- Nested Row within Card Body -->
            <div class="row">
              <div class="col-lg-6 d-none d-lg-block bg-login-image"></div>
              <div class="col-lg-6">
                <div class="p-5">
                  <div class="text-center">
                    <h1 class="h4 text-gray-900 mb-4">Hanya Untuk Administrator Website!</h1>
                  </div>
                  <p><?php echo $this->session->flashdata('msg'); ?></p>
                  <form action="<?php echo site_url() . 'admin/login/auth' ?>" method="post">
                    <div class="form-group">
                      <input type="text" name="username" class="form-control form-control-user" aria-describedby="emailHelp" placeholder="Username" autocomplete="off">
                    </div>
                    <div class="form-group position-relative">
                      <input type="password" name="password" class="form-control form-control-user pr-5" id="exampleInputPassword" placeholder="Password">
                      <span class="position-absolute" onclick="togglePassword()" style="right: 15px; top: 50%; transform: translateY(-50%); cursor: pointer;">
                        <i class="fas fa-eye" id="eyeIcon"></i>
                      </span>
                    </div>
                    <script>
                      function togglePassword() {
                        const passwordInput = document.getElementById("exampleInputPassword");
                        const eyeIcon = document.getElementById("eyeIcon");
                        if (passwordInput.type === "password") {
                          passwordInput.type = "text";
                          eyeIcon.classList.remove("fa-eye");
                          eyeIcon.classList.add("fa-eye-slash");
                        } else {
                          passwordInput.type = "password";
                          eyeIcon.classList.remove("fa-eye-slash");
                          eyeIcon.classList.add("fa-eye");
                        }
                      }
                    </script>
                    <div class="form-group">
                      <div class="custom-control custom-checkbox small">
                        <input type="checkbox" class="custom-control-input" id="customCheck">
                        <label class="custom-control-label" for="customCheck">Remember Me</label>
                      </div>
                    </div>
                    <button type="submit" class="btn btn-primary btn-block btn-flat">Login</button>
                    <hr>
                  </form>
                  <hr>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>

  <!-- Bootstrap core JavaScript-->
  <script src="<?php echo base_url(''); ?>admin/vendor/jquery/jquery.min.js"></script>
  <script src="<?php echo base_url(''); ?>admin/vendor/bootstrap/js/bootstrap.bundle.min.js"></script>

  <!-- Core plugin JavaScript-->
  <script src="<?php echo base_url(''); ?>admin/vendor/jquery-easing/jquery.easing.min.js"></script>

  <!-- Custom scripts for all pages-->
  <script src="<?php echo base_url(''); ?>admin/js/sb-admin-2.min.js"></script>

</body>

</html>