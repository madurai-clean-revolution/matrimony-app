import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'dart:ui';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const LoginPage(),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool _obscurePassword = true;
  bool _rememberMe = false;
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Full-screen background image
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/image.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          // Semi-transparent overlay for better readability
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.white.withAlpha((0.15 * 255).round()),
                ],
              ),
            ),
          ),
          // Main content
          SafeArea(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 20),

                  // // Logo SVG
                  // Container(
                  //   width: 120,
                  //   height: 120,
                  //   decoration: BoxDecoration(
                  //     shape: BoxShape.circle,
                  //     color: Colors.white.withAlpha((0.95 * 255).round()),
                  //     border: Border.all(color: const Color(0xFFD4A017), width: 4),
                  //     boxShadow: [
                  //       BoxShadow(
                  //         color: const Color(0xFFD4A017).withAlpha((0.4 * 255).round()),
                  //         blurRadius: 20,
                  //         spreadRadius: 3,
                  //       ),
                  //     ],
                  //   ),
                  //   child: Align(
                  //     alignment: const Alignment(0.15, 0),
                  //     child: Padding(
                  //       padding: const EdgeInsets.all(12),
                  //       child: SvgPicture.asset(
                  //         'assets/logo.svg',
                  //         fit: BoxFit.contain,
                  //         width: 200,
                  //         height: 200,
                  //       ),
                  //     ),
                  //   ),
                  // ),

                  const SizedBox(height: 20),

                  // Welcome Text
                  const Text('Welcome', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white, shadows: [
                    Shadow(color: Colors.black26, blurRadius: 4, offset: Offset(0, 2)),
                  ])),
                  const SizedBox(height: 8),
                  const Text('Find your life partner', style: TextStyle(fontSize: 14, color: Colors.white, shadows: [
                    Shadow(color: Colors.black26, blurRadius: 4, offset: Offset(0, 1)),
                  ])),
                  const Text('and begin a beautiful journey together', style: TextStyle(fontSize: 14, color: Colors.white, shadows: [
                    Shadow(color: Colors.black26, blurRadius: 4, offset: Offset(0, 1)),
                  ])),

                  const SizedBox(height: 28),

                  // Frosted Glass Login Card
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(40),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white.withAlpha((0.85 * 255).round()),
                              borderRadius: BorderRadius.circular(40),
                            border: Border.all(
                              color: Colors.white.withAlpha((0.5 * 255).round()),
                              width: 1.5,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withAlpha((0.1 * 255).round()),
                                blurRadius: 20,
                                spreadRadius: 5,
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              // Tab Bar
                              Row(
                                children: [
                                  Expanded(
                                    child: GestureDetector(
                                      onTap: () => setState(() => _selectedTab = 0),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(vertical: 16),
                                        decoration: BoxDecoration(
                                          border: Border(
                                            bottom: BorderSide(
                                              color: _selectedTab == 0 ? const Color(0xFFE91E8C) : Colors.transparent,
                                              width: 3,
                                            ),
                                          ),
                                        ),
                                        child: Text(
                                          'Login',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16,
                                            color: _selectedTab == 0 ? const Color(0xFFE91E8C) : Colors.grey,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: GestureDetector(
                                      onTap: () => setState(() => _selectedTab = 1),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(vertical: 16),
                                        decoration: BoxDecoration(
                                          border: Border(
                                            bottom: BorderSide(
                                              color: _selectedTab == 1 ? const Color(0xFFE91E8C) : Colors.transparent,
                                              width: 3,
                                            ),
                                          ),
                                        ),
                                        child: Text(
                                          'Register',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16,
                                            color: _selectedTab == 1 ? const Color(0xFFE91E8C) : Colors.grey,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Padding(
                                padding: const EdgeInsets.all(22),
                                child: Column(
                                  children: [
                                    // Mobile Number Field
                                    TextField(
                                      decoration: InputDecoration(
                                        hintText: 'Mobile Number',
                                        hintStyle: TextStyle(color: Colors.grey.shade600),
                                        prefixIcon: const Icon(Icons.phone_android, color: Color(0xFFE91E8C)),
                                        filled: true,
                                        fillColor: Colors.pink.shade50,
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(14),
                                          borderSide: BorderSide.none,
                                        ),
                                      ),
                                      keyboardType: TextInputType.phone,
                                    ),
                                    const SizedBox(height: 16),

                                    // Password Field
                                    TextField(
                                      obscureText: _obscurePassword,
                                      decoration: InputDecoration(
                                        hintText: 'Password',
                                        hintStyle: TextStyle(color: Colors.grey.shade600),
                                        prefixIcon: const Icon(Icons.lock_outline, color: Color(0xFFE91E8C)),
                                        suffixIcon: IconButton(
                                          icon: Icon(_obscurePassword ? Icons.visibility_off : Icons.visibility, color: const Color(0xFFE91E8C)),
                                          onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                                        ),
                                        filled: true,
                                        fillColor: Colors.pink.shade50,
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(14),
                                          borderSide: BorderSide.none,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 12),

                                    // Remember Me & Forgot Password
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          children: [
                                            Checkbox(
                                              value: _rememberMe,
                                              onChanged: (val) => setState(() => _rememberMe = val!),
                                              activeColor: const Color(0xFFE91E8C),
                                            ),
                                            const Text('Remember me', style: TextStyle(fontSize: 12, color: Colors.grey)),
                                          ],
                                        ),
                                        const Text('Forgot Password?', style: TextStyle(color: Color(0xFFE91E8C), fontSize: 12, fontWeight: FontWeight.w500)),
                                      ],
                                    ),
                                    const SizedBox(height: 18),

                                    // Login Button with gradient
                                    Container(
                                      decoration: BoxDecoration(
                                        gradient: const LinearGradient(
                                          colors: [Color(0xFFE91E8C), Color(0xFFF94899)],
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                        ),
                                        borderRadius: BorderRadius.circular(14),
                                        boxShadow: [
                                          BoxShadow(
                                            color: const Color(0xFFE91E8C).withAlpha((0.4 * 255).round()),
                                            blurRadius: 12,
                                            spreadRadius: 2,
                                          ),
                                        ],
                                      ),
                                      child: ElevatedButton(
                                        onPressed: () {},
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.transparent,
                                          shadowColor: Colors.transparent,
                                          padding: const EdgeInsets.symmetric(vertical: 14),
                                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                                        ),
                                        child: const Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Text('Login', style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold)),
                                            SizedBox(width: 8),
                                            Icon(Icons.arrow_forward, color: Colors.white, size: 20),
                                          ],
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 18),

                                    // Or continue with
                                    const Text('or continue with', style: TextStyle(color: Colors.grey, fontSize: 12)),
                                    const SizedBox(height: 14),

                                    // Social Buttons
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                      children: [
                                        _socialButton('G', Colors.red),
                                        _socialButton('f', Colors.blue),
                                        _socialButton('🍎', Colors.black),
                                        _otpButton(),
                                      ],
                                    ),
                                    const SizedBox(height: 16),

                                    // Security note
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: const [
                                        Icon(Icons.shield_outlined, size: 14, color: Colors.grey),
                                        SizedBox(width: 6),
                                        Text('Your data is safe and secure with us', style: TextStyle(fontSize: 10, color: Colors.grey)),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _socialButton(String label, Color color) {
    return Container(
      width: 52,
      height: 52,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.pink.shade100, width: 1.5),
        borderRadius: BorderRadius.circular(13),
        color: Colors.white.withAlpha((0.8 * 255).round()),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha((0.05 * 255).round()),
            blurRadius: 8,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Center(
        child: Text(
          label,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ),
    );
  }

  Widget _otpButton() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.pink.shade100, width: 1.5),
        borderRadius: BorderRadius.circular(13),
        color: Colors.white.withAlpha((0.8 * 255).round()),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha((0.05 * 255).round()),
            blurRadius: 8,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.message, color: Color(0xFFE91E8C), size: 18),
          const SizedBox(height: 2),
          const Text('OTP', style: TextStyle(fontSize: 8, color: Color(0xFFE91E8C), fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}