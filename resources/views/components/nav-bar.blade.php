<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Anycall Mobile - Myanmar</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        /* Custom styles */
        .navbar {
            transition: all 0.3s ease;
        }
        .mobile-menu {
            max-height: 0;
            overflow: hidden;
            transition: max-height 0.3s ease;
        }
        .mobile-menu.open {
            max-height: 1000px;
        }
    </style>
</head>
<body class="font-sans">
    <!-- Navigation Bar -->
    <nav class="navbar bg-blue-600 text-white shadow-lg">
        <div class="container mx-auto px-4">
            <div class="flex justify-between items-center py-4">
                <!-- Logo -->
                <div class="flex items-center space-x-2">
                    <img src="{{ asset('images/logo/phoneHUB.jpg') }}" class="w-10 h-10">
                    <span class="text-xl font-bold">Phone Bar</span>
                </div>

                <!-- Desktop Navigation -->
                <div class="hidden md:flex items-center space-x-6">
                    <a href="#" class="hover:text-blue-200 transition">Smartphone</a>
                    <a href="#" class="hover:text-blue-200 transition">Tablets</a>
                    <a href="#" class="hover:text-blue-200 transition">News</a>
                    <a href="#" class="hover:text-blue-200 transition">FAQs</a>

                </div>

                <!-- Mobile Menu Button -->
                <div class="md:hidden flex items-center">
                    <button id="menu-btn" class="text-white focus:outline-none">
                        <i class="fas fa-bars text-2xl"></i>
                    </button>
                </div>

                <!-- Search and User -->
                <div class="hidden md:flex items-center space-x-4">
                    <div class="relative">
                        <input type="text" placeholder="Search..." class="px-4 py-2 rounded-full text-gray-800 focus:outline-none w-full md:w-48">
                        <button class="absolute right-3 top-2 text-gray-500">
                            <i class="fas fa-search"></i>
                        </button>
                    </div>
                    <a href="#" class="hover:text-blue-200 transition">
                        <i class="fas fa-user-circle text-2xl"></i>
                    </a>
                </div>
            </div>

            <!-- Mobile Menu -->
            <div class="mobile-menu md:hidden">
                <div class="px-2 pt-2 pb-4 space-y-1">
                    <a href="#" class="block px-3 py-2 rounded-md hover:bg-blue-700">Plans</a>
                    <a href="#" class="block px-3 py-2 rounded-md hover:bg-blue-700">Top-Up</a>
                    <a href="#" class="block px-3 py-2 rounded-md hover:bg-blue-700">Roaming</a>
                    <a href="#" class="block px-3 py-2 rounded-md hover:bg-blue-700">Promotions</a>
                    <a href="#" class="block px-3 py-2 rounded-md hover:bg-blue-700">Support</a>
                    <div class="mt-4">
                        <input type="text" placeholder="Search..." class="w-full px-4 py-2 rounded-full text-gray-800 focus:outline-none">
                    </div>
                    <a href="#" class="block px-3 py-2 rounded-md hover:bg-blue-700 mt-2">
                        <i class="fas fa-user-circle mr-2"></i>My Account
                    </a>
                </div>
            </div>
        </div>
    </nav>

    <main class="container mx-auto px-4 py-8">
        <h1 class="text-3xl font-bold text-gray-800 mb-6">Welcome to Anycall Mobile</h1>
        <p class="text-gray-600">Your trusted telecom partner in Myanmar</p>
    </main>

    <script>
        // Mobile menu toggle
        const menuBtn = document.getElementById('menu-btn');
        const mobileMenu = document.querySelector('.mobile-menu');

        menuBtn.addEventListener('click', () => {
            mobileMenu.classList.toggle('open');
            menuBtn.innerHTML = mobileMenu.classList.contains('open')
                ? '<i class="fas fa-times text-2xl"></i>'
                : '<i class="fas fa-bars text-2xl"></i>';
        });

        // Change navbar style on scroll
        window.addEventListener('scroll', () => {
            const navbar = document.querySelector('.navbar');
            if (window.scrollY > 50) {
                navbar.classList.add('shadow-xl');
                navbar.classList.remove('bg-blue-600');
                navbar.classList.add('bg-blue-800');
            } else {
                navbar.classList.remove('shadow-xl');
                navbar.classList.add('bg-blue-600');
                navbar.classList.remove('bg-blue-800');
            }
        });
    </script>
</body>
</html>

