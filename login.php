<?php session_start(); ?>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Login - Star Cargo and Logistics</title>
  <script src="https://cdn.tailwindcss.com"></script>
  <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
  <style>
    @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap');
    
    body {
      font-family: 'Poppins', sans-serif;
      background: linear-gradient(135deg,rgb(17, 27, 56) 0%,rgb(5, 25, 37) 100%);
      min-height: 100vh;
    }
    
    .login-card {
      background: white;
      box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
      border-radius: 12px;
    }
    
    .logo-circle {
      background: linear-gradient(135deg, #3b82f6 0%, #1d4ed8 100%);
    }
    
    .btn-login {
      background: linear-gradient(135deg, #3b82f6 0%, #2563eb 100%);
      transition: all 0.2s ease;
    }
    
    .btn-login:hover {
      transform: translateY(-1px);
      box-shadow: 0 4px 8px rgba(59, 130, 246, 0.3);
    }
    
    .error-message {
      animation: fadeIn 0.3s ease-in-out;
      background: #fee2e2;
      border-left: 3px solid #ef4444;
    }
    
    @keyframes fadeIn {
      from { opacity: 0; transform: translateY(-5px); }
      to { opacity: 1; transform: translateY(0); }
    }
    
    .input-field:focus {
      border-color: #3b82f6;
      box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.2);
    }
  </style>
</head>
<body class="flex items-center justify-center p-4">
  <div class="w-full max-w-sm login-card p-6 sm:p-8"> <!-- Changed max-w-xs to max-w-sm -->
    <!-- Logo -->
    <div class="flex justify-center mb-5">
      <div class="logo-circle w-12 h-12 rounded-full flex items-center justify-center">
        <i class="fas fa-shipping-fast text-xl text-white"></i>
      </div>
    </div>
    
    <!-- Title -->
    <h1 class="text-2xl font-bold text-center text-gray-800 mb-1">Star Cargo</h1>
     
    
    <!-- Added Welcome Back message -->
    <h2 class="text-lg font-medium text-center text-gray-700 mb-6">Welcome Back!</h2>
    
    <!-- Error Message -->
    <?php if (isset($_SESSION['error'])): ?>
      <div id="alertMessage" class="error-message text-red-800 px-3 py-2 rounded mb-4 flex items-center text-sm">
        <i class="fas fa-exclamation-circle mr-2 text-red-500"></i>
        <span><?php echo $_SESSION['error']; unset($_SESSION['error']); ?></span>
      </div>
    <?php endif; ?>
    
    <!-- Login Form -->
    <form action="auth.php" method="POST" class="space-y-4">
      <div>
        <label class="block text-sm font-medium text-gray-700 mb-1">Gmail</label>
        <div class="relative">
          <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
            <i class="fas fa-envelope text-gray-400 text-sm"></i>
          </div>
          <input 
            type="email" 
            name="email" 
            required 
            placeholder="your@gmail.com"
            class="input-field w-full pl-9 pr-3 py-2 text-sm rounded border border-gray-300 focus:outline-none text-gray-800 placeholder-gray-400"
          >
        </div>
      </div>
      
      <div>
        <label class="block text-sm font-medium text-gray-700 mb-1">Password</label>
        <div class="relative">
          <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
            <i class="fas fa-lock text-gray-400 text-sm"></i>
          </div>
          <input 
            type="password" 
            name="password" 
            required 
            placeholder="••••••••"
            class="input-field w-full pl-9 pr-9 py-2 text-sm rounded border border-gray-300 focus:outline-none text-gray-800 placeholder-gray-400"
            id="passwordInput"
          >
          <div class="absolute inset-y-0 right-0 pr-3 flex items-center">
            <button type="button" onclick="togglePassword()" class="text-gray-400 hover:text-gray-500">
              <i class="fas fa-eye-slash text-xs" id="toggleIcon"></i>
            </button>
          </div>
        </div>
      </div>
      
      <div class="flex items-center justify-between pt-1">
        <div class="flex items-center">
          <input id="remember-me" name="remember-me" type="checkbox" class="h-3 w-3 rounded border-gray-300 text-blue-600 focus:ring-blue-500">
          <label for="remember-me" class="ml-2 block text-xs text-gray-600">Remember me</label>
        </div>
        <a href="forgot_password.php" class="text-xs text-blue-600 hover:text-blue-500">Forgot password?</a>
      </div>
      
      <button type="submit" class="btn-login w-full py-2 px-4 rounded font-medium text-white text-sm mt-4">
        Sign In
      </button>
    </form>
    
    <div class="mt-6 text-center">
   <p class="text-sm mt-4 text-gray-600 dark:text-gray-400">
    Don't have an account? 
    <a href="https://wa.me/252672081215" target="_blank" class="text-green-600 hover:underline font-semibold">
        Contact Admin 
    </a>
</p>

    </div>
  </div>

  <script>
    // Toggle password visibility
    function togglePassword() {
      const passwordInput = document.getElementById('passwordInput');
      const toggleIcon = document.getElementById('toggleIcon');
      if (passwordInput.type === 'password') {
        passwordInput.type = 'text';
        toggleIcon.classList.replace('fa-eye-slash', 'fa-eye');
      } else {
        passwordInput.type = 'password';
        toggleIcon.classList.replace('fa-eye', 'fa-eye-slash');
      }
    }

    // Auto-remove alert message after 5 seconds
    const alertMessage = document.getElementById('alertMessage');
    if (alertMessage) {
      setTimeout(() => {
        alertMessage.style.display = 'none';
      }, 5000);
    }
  </script>
</body>
</html>