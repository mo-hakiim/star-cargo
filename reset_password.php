<?php
session_start();
include 'config.php';

$token = $_GET['token'] ?? '';

$success_message = '';
$error_message = '';

if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    $token = $_POST['token'];
    $new_password = $_POST['new_password'];

    if (strlen($new_password) < 6) {
        $error_message = "Password must be at least 6 characters.";
    } else {
        $hashed_password = password_hash($new_password, PASSWORD_DEFAULT);

        $stmt = $conn->prepare("UPDATE users SET password = ?, reset_token = NULL, token_expires = NULL WHERE reset_token = ?");
        $stmt->bind_param("ss", $hashed_password, $token);

        if ($stmt->execute()) {
            $success_message = "Password has been reset successfully! Please <a href='login.php' class='font-bold underline text-blue-600 hover:text-blue-800'>login now</a>.";
        } else {
            $error_message = "Failed to reset password. Please try again.";
        }
    }
}
?>

<!DOCTYPE html>
<html>
<head>
  <title>Reset Password</title>
  <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-800 flex items-center justify-center min-h-screen px-4">

  <form method="POST" class="bg-white p-10 rounded-xl w-full max-w-xl shadow-lg text-black">
    <h2 class="text-3xl font-bold mb-8 text-center">Set New Password</h2>

    <input type="hidden" name="token" value="<?php echo htmlspecialchars($token); ?>">

    <?php if ($success_message): ?>
      <div class="mb-6 p-4 bg-green-100 border border-green-500 text-green-800 rounded text-center text-sm font-semibold" role="alert">
        <?php echo $success_message; ?>
      </div>
    <?php endif; ?>

    <?php if ($error_message): ?>
      <div class="mb-6 p-4 bg-red-100 border border-red-500 text-red-800 rounded text-center text-sm font-semibold" role="alert">
        <?php echo $error_message; ?>
      </div>
    <?php endif; ?>

    <div class="mb-6">
      <label class="block mb-2 font-semibold">New Password</label>
      <input type="password" name="new_password" required
             class="w-full p-3 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-600">
    </div>

    <button type="submit" class="bg-blue-600 hover:bg-blue-700 w-full p-3 rounded-md text-white font-semibold transition duration-300">
      Update Password
    </button>
  </form>

</body>
</html>
