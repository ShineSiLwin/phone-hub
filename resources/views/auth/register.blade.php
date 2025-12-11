<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Authentication Portal</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .auth-container {
            transition: all 0.3s ease;
        }
        .hidden {
            display: none;
        }
        .active-form {
            transform: translateX(0);
            opacity: 1;
        }
        .inactive-form {
            transform: translateX(100%);
            opacity: 0;
            display: none;
        }
        .form-switch {
            transition: all 0.3s ease;
        }
        .form-switch:hover {
            transform: translateY(-2px);
        }
    </style>
</head>
<body class="bg-gradient-to-br from-blue-50 to-indigo-100 min-h-screen flex items-center justify-center p-4">
    <div class="max-w-4xl w-full bg-white rounded-2xl shadow-2xl overflow-hidden">
        <div class="grid md:grid-cols-2">
            <!-- Left Side - Branding -->
            <div class="bg-gradient-to-br from-blue-600 to-indigo-700 text-white p-10 hidden md:block">
                <div class="flex flex-col h-full justify-center">
                    <div class="mb-8">

                        <h1 class="text-3xl font-bold mb-2">Phone Hub</h1>
                        <p class="text-blue-100">Your gateway to secure services</p>
                    </div>

                    <div class="space-y-4 mt-8">
                        <!-- <div class="flex items-center">
                            <div class="w-8 h-8 bg-white/20 rounded-full flex items-center justify-center mr-3">
                                <i class="fas fa-shield-alt text-sm"></i>
                            </div>
                            <span>Enterprise-grade security</span>
                        </div> -->
                        <div class="flex items-center">
                            <div class="w-8 h-8 bg-white/20 rounded-full flex items-center justify-center mr-3">
                                <i class="fas fa-bolt text-sm"></i>
                            </div>
                            <span>Lightning fast authentication</span>
                        </div>
                        <div class="flex items-center">
                            <div class="w-8 h-8 bg-white/20 rounded-full flex items-center justify-center mr-3">
                                <i class="fas fa-users text-sm"></i>
                            </div>
                            <span>Seamless user experience</span>
                        </div>
                    </div>

                    <div class="mt-12">
                        <img src="" alt="" class="rounded-lg shadow-lg" />
                    </div>
                </div>
            </div>

            <!-- Right Side - Forms -->
            <div class="p-8 md:p-12">
                <!-- Toggle Switch -->
                <div class="flex bg-gray-100 rounded-lg p-1 mb-8">
                    <button id="login-toggle" class="flex-1 py-3 px-4 rounded-lg text-center font-semibold transition-all duration-300 bg-blue-600 text-white form-switch">
                        Sign In
                    </button>
                    <button id="register-toggle" class="flex-1 py-3 px-4 rounded-lg text-center font-semibold transition-all duration-300 text-gray-600 form-switch">
                        Sign Up
                    </button>
                </div>

                <!-- Login Form -->
                <div id="login-form" class="auth-container active-form">
                    <div class="text-center mb-8">
                        <h2 class="text-2xl font-bold text-gray-800 mb-2">Welcome Back</h2>
                        <p class="text-gray-600">Sign in to your account to continue</p>
                    </div>

                    <form class="space-y-6" method="POST" action="/login">
                        @csrf
                        <div>
                            <label class="block text-sm font-medium text-gray-700 mb-2">Email Address</label>
                            <div class="relative">
                                <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                                    <i class="fas fa-envelope text-gray-400"></i>
                                </div>
                                <input type="email" name="email" required class="pl-10 w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent transition-all" placeholder="Enter your email" required>
                            </div>
                        </div>

                        <div>
                            <label class="block text-sm font-medium text-gray-700 mb-2">Password</label>
                            <div class="relative">
                                <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                                    <i class="fas fa-lock text-gray-400"></i>
                                </div>
                                <input type="password" name="password" required class="pl-10 w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent transition-all" placeholder="Enter your password" required>
                                <button type="submit" class="absolute right-3 top-3 text-gray-400 hover:text-gray-600">
                                    <i class="fas fa-eye"></i>
                                </button>
                            </div>
                        </div>

                        <div class="flex items-center justify-between">
                            <label class="flex items-center">
                                <input type="checkbox" class="h-4 w-4 text-blue-600 focus:ring-blue-500 border-gray-300 rounded">
                                <span class="ml-2 text-sm text-gray-600">Remember me</span>
                            </label>
                            {{-- <a href="#" class="text-sm text-blue-600 hover:text-blue-800 transition-colors">Forgot password?</a> --}}
                        </div>

                        <button type="submit" class="w-full bg-gradient-to-r from-blue-600 to-indigo-700 text-white py-3 px-4 rounded-lg font-semibold hover:from-blue-700 hover:to-indigo-800 transition-all duration-300 transform hover:scale-105">
                            Sign In
                        </button>
                    </form>

                    <div class="mt-6">
                        <div class="relative">
                            <div class="absolute inset-0 flex items-center">
                                <div class="w-full border-t border-gray-300"></div>
                            </div>
                            <div class="relative flex justify-center text-sm">
                                <span class="px-2 bg-white text-gray-500">Or continue with</span>
                            </div>
                        </div>


                    </div>
                </div>

                <!-- Register Form -->
                <div id="register-form" class="auth-container inactive-form">
                    <div class="text-center mb-8">
                        <h2 class="text-2xl font-bold text-gray-800 mb-2">Create Account</h2>
                        <p class="text-gray-600">Join us and start your journey</p>
                    </div>

                    <form class="space-y-6" method="POST">
                        @csrf
                        <div class=" md:grid-cols-2 gap-4">
                            <div>
                                <label class="block text-sm font-medium text-gray-700 mb-2">Name</label>
                                <div class="relative">
                                    <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                                        <i class="fas fa-user text-gray-400"></i>
                                    </div>
                                    <input type="text" name="name" required class="pl-10 w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent transition-all" placeholder="Enter your name" required>
                                </div>
                            </div>
                            {{-- <div>
                                <label class="block text-sm font-medium text-gray-700 mb-2">Last Name</label>
                                <input type="text" class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent transition-all" placeholder="Last name" required>
                            </div> --}}
                        </div>

                        <div>
                            <label class="block text-sm font-medium text-gray-700 mb-2">Email Address</label>
                            <div class="relative">
                                <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                                    <i class="fas fa-envelope text-gray-400"></i>
                                </div>
                                <input type="email" name="email" required class="pl-10 w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent transition-all" placeholder="Enter your email" required>
                            </div>
                        </div>

                        <div>
                            <label class="block text-sm font-medium text-gray-700 mb-2">Username</label>
                            <div class="relative">
                                <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                                    <i class="fas fa-envelope text-gray-400"></i>
                                </div>
                                <input type="text" name="username" required class="pl-10 w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent transition-all" placeholder="Enter your username" required>
                            </div>
                        </div>

                        <div>
                            <label class="block text-sm font-medium text-gray-700 mb-2">Password</label>
                            <div class="relative">
                                <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                                    <i class="fas fa-lock text-gray-400"></i>
                                </div>
                                <input type="password" name="password" required class="pl-10 w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent transition-all" placeholder="Create a password" required>
                            </div>
                            <p class="text-xs text-gray-500 mt-1">Must be at least 8 characters</p>
                        </div>

                        <div>
                            <label class="block text-sm font-medium text-gray-700 mb-2">Confirm Password</label>
                            <div class="relative">
                                <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                                    <i class="fas fa-lock text-gray-400"></i>
                                </div>
                                <input type="password" required class="pl-10 w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent transition-all" placeholder="Confirm your password" required>
                            </div>
                        </div>

                        <label class="flex items-start">
                            <input type="checkbox" class="h-4 w-4 text-blue-600 focus:ring-blue-500 border-gray-300 rounded mt-1">
                            <span class="ml-2 text-sm text-gray-600">
                                I agree to the <a href="#" class="text-blue-600 hover:text-blue-800">Terms of Service</a> and <a href="#" class="text-blue-600 hover:text-blue-800">Privacy Policy</a>
                            </span>
                        </label>

                        <button type="submit" class="w-full bg-gradient-to-r from-green-600 to-emerald-700 text-white py-3 px-4 rounded-lg font-semibold hover:from-green-700 hover:to-emerald-800 transition-all duration-300 transform hover:scale-105">
                            Create Account
                        </button>
                    </form>

                    <div class="mt-6">
                        <div class="relative">
                            <div class="absolute inset-0 flex items-center">
                                <div class="w-full border-t border-gray-300"></div>
                            </div>
                            <div class="relative flex justify-center text-sm">
                                <span class="px-2 bg-white text-gray-500">Or sign up with</span>
                            </div>
                        </div>


                    </div>
                </div>
            </div>
        </div>
    </div>

    <script>
        document.addEventListener('DOMContentLoaded', function() {
            const loginToggle = document.getElementById('login-toggle');
            const registerToggle = document.getElementById('register-toggle');
            const loginForm = document.getElementById('login-form');
            const registerForm = document.getElementById('register-form');

            function switchToLogin() {
                loginToggle.classList.add('bg-blue-600', 'text-white');
                loginToggle.classList.remove('text-gray-600');
                registerToggle.classList.remove('bg-blue-600', 'text-white');
                registerToggle.classList.add('text-gray-600');

                loginForm.classList.remove('inactive-form');
                loginForm.classList.add('active-form');
                registerForm.classList.remove('active-form');
                registerForm.classList.add('inactive-form');
            }

            function switchToRegister() {
                registerToggle.classList.add('bg-blue-600', 'text-white');

                registerToggle.classList.remove('text-gray-600');
                loginToggle.classList.remove('bg-blue-600', 'text-white');
                loginToggle.classList.add('text-gray-600');

                registerForm.classList.remove('inactive-form');
                registerForm.classList.add('active-form');
                loginForm.classList.remove('active-form');
                loginForm.classList.add('inactive-form');
            }

            loginToggle.addEventListener('click', switchToLogin);
            registerToggle.addEventListener('click', switchToRegister);

            // Password visibility toggle
            const passwordInputs = document.querySelectorAll('input[type="password"] + button');
            passwordInputs.forEach(button => {
                button.addEventListener('click', function() {
                    const input = this.previousElementSibling;
                    if (input.type === 'password') {
                        input.type = 'text';
                        this.innerHTML = '<i class="fas fa-eye-slash"></i>';
                    } else {
                        input.type = 'password';
                        this.innerHTML = '<i class="fas fa-eye"></i>';
                    }
                });
            });

            // Form submission
        //     const forms = document.querySelectorAll('form');
        //     forms.forEach(form => {
        //         form.addEventListener('submit', function(e) {
        //             e.preventDefault();
        //             // Add your form submission logic here
        //             alert('Form submitted! (This is a demo)');
        //         });
        //     });
        });
    </script>
</body>
</html>

