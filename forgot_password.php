<?php
session_start();
?>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Forgot Password</title>
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-900 text-white flex items-center justify-center min-h-screen px-4">

  <form action="send_reset_link.php" method="POST" class="bg-white p-10 rounded-2xl w-full max-w-2xl shadow-2xl text-blue-700">
    <h2 class="text-3xl font-bold mb-8 text-center">Reset Your Password</h2>

    <?php if (isset($_SESSION['reset_message'])): ?>
      <div class="px-4 py-3 mb-6 rounded border <?php
        echo strpos($_SESSION['reset_message'], 'sent') !== false
          ? 'bg-green-100 border-green-400 text-green-700'
          : 'bg-red-100 border-red-400 text-red-700';
      ?> text-sm shadow-md" role="alert">
        <?php
          echo $_SESSION['reset_message'];
          unset($_SESSION['reset_message']);
        ?>
      </div>
    <?php endif; ?>

    <div class="mb-6">
      <label class="block mb-2 font-semibold text-gray-700">Email Address</label>
      <input
        type="email"
        name="email"
        placeholder="Enter your registered email"
        required
        class="w-full p-3 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 text-black"
      >
    </div>

    <button
      type="submit"
      class="bg-blue-600 hover:bg-blue-700 w-full p-3 rounded-md text-white font-semibold transition duration-300"
    >
      Send Reset Link
    </button>

    <p class="text-center text-sm text-gray-500 mt-6">
      Remember your password?
      <a href="login.php" class="text-blue-600 hover:underline font-medium">Back to Login</a>
    </p>
  </form>

</body>
</html>
