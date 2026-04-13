<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Unauthorized Access</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>
    <script>
        tailwind.config = {
            theme: {
                extend: {
                    fontFamily: {
                        sans: ['Inter', 'sans-serif'],
                    },
                    animation: {
                        'pulse-slow': 'pulse 3s cubic-bezier(0.4, 0, 0.6, 1) infinite',
                    }
                }
            }
        }
    </script>
    <style>
        .gradient-bg {
            background: linear-gradient(135deg, #ef4444 0%, #991b1b 100%);
        }
        .btn-hover-effect {
            transition: all 0.3s ease;
            transform: translateY(0);
        }
        .btn-hover-effect:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.2);
        }
    </style>
</head>
<body class="gradient-bg text-white min-h-screen flex items-center justify-center p-4 font-sans">
    <div class="max-w-md w-full bg-white/10 backdrop-blur-sm rounded-2xl p-8 shadow-2xl border border-white/20 animate__animated animate__fadeIn">
        <div class="flex justify-center mb-6">
            <svg xmlns="http://www.w3.org/2000/svg" class="h-20 w-20 text-red-300 animate-pulse-slow" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-3L13.732 4c-.77-1.333-2.694-1.333-3.464 0L3.34 16c-.77 1.333.192 3 1.732 3z" />
            </svg>
        </div>
        
        <h1 class="text-4xl font-bold mb-3 text-center bg-clip-text text-transparent bg-gradient-to-r from-red-100 to-white">
            Access Denied
        </h1>
        
        <p class="text-red-100 text-lg mb-8 text-center">
            You don't have permission to view this page. Please contact your administrator if you believe this is an error.
        </p>
        
        <div class="flex flex-col space-y-4">
            <a href="adminpanel.php" class="btn-hover-effect bg-white text-red-900 font-semibold px-6 py-3 rounded-lg text-center shadow-md hover:bg-gray-100">
                Return to Dashboard
            </a>
           <a href="https://wa.me/+252672081215" target="_blank" class="btn-hover-effect text-white font-medium px-6 py-3 rounded-lg text-center border border-white/30 hover:bg-white/10 flex items-center justify-center gap-2">
    <svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5" fill="currentColor" viewBox="0 0 24 24">
        <path d="M.057 24l1.687-6.163c-1.041-1.804-1.588-3.849-1.587-5.946.003-6.556 5.338-11.891 11.893-11.891 3.181.001 6.167 1.24 8.413 3.488 2.245 2.248 3.481 5.236 3.48 8.414-.003 6.557-5.338 11.892-11.893 11.892-1.99-.001-3.951-.5-5.688-1.448l-6.305 1.654zm6.597-3.807c1.676.995 3.276 1.479 5.093 1.479h.005c5.488 0 9.95-4.464 9.95-9.951 0-2.754-1.119-5.333-3.141-7.141-2.017-1.809-4.688-2.804-7.432-2.804-5.489 0-9.949 4.464-9.949 9.951 0 1.633.39 3.203 1.141 4.627.045.075.107.23.046.45l-.999 3.646 3.733-.983c.12-.035.261-.023.376.028.14.062.27.147.386.255z"/>
    </svg>
    WhatsApp Support
</a>
        </div>
        
        <div class="mt-8 pt-6 border-t border-white/20 text-sm text-white/70 text-center">
            <p>Error code: 403 Forbidden</p>
        </div>
    </div>
</body>
</html>
