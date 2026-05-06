import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'admin_verifying.dart';
import 'forgot_password.dart';
import 'home_screen.dart';

void main() {
  runApp(const HelpInNeedApp());
}

class HelpInNeedApp extends StatelessWidget {
  const HelpInNeedApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'HelpInNeed',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0B0E14),
      ),
      home: const LoginSignupScreen(),
    );
  }
}

class LoginSignupScreen extends StatefulWidget {
  const LoginSignupScreen({super.key});

  @override
  State<LoginSignupScreen> createState() => _LoginSignupScreenState();
}

class _LoginSignupScreenState extends State<LoginSignupScreen> {
  bool isLogin = false;
  String selectedRole = 'Student';

  Widget _buildTextField({
    required String hintText,
    required IconData prefixIcon,
    Widget? suffixIcon,
    bool obscureText = false,
  }) {
    return TextField(
      obscureText: obscureText,
      style: GoogleFonts.inter(color: Colors.white, fontSize: 16),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: GoogleFonts.inter(
          color: const Color(0x7FA9ABB3),
          fontSize: 14,
        ),
        prefixIcon: Padding(
          padding: const EdgeInsets.only(left: 20, right: 12),
          child: Icon(prefixIcon, color: const Color(0xFFA9ABB3), size: 20),
        ),
        suffixIcon: suffixIcon != null
            ? Padding(
                padding: const EdgeInsets.only(right: 16),
                child: suffixIcon,
              )
            : null,
        filled: true,
        fillColor: const Color(0xFF22262F), // surface-container-highest
        contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 24),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(32),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(32),
          borderSide: const BorderSide(color: Color(0x6600CFFC), width: 2), // 40% secondary
        ),
      ),
    );
  }

  Widget _buildSignInForm() {
    return Column(
      key: const ValueKey('signin'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTextField(
          hintText: 'Email or Phone Number',
          prefixIcon: Icons.email_outlined,
        ),
        const SizedBox(height: 16),
        _buildTextField(
          hintText: 'Password',
          prefixIcon: Icons.lock_outline,
          suffixIcon: const Icon(Icons.visibility_outlined,
              color: Color(0xFFA9ABB3), size: 20),
          obscureText: true,
        ),
        const SizedBox(height: 8),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ForgotPasswordScreen(),
                ),
              );
            },
            child: Text(
              'FORGOT PASSWORD?',
              style: GoogleFonts.inter(
                color: const Color(0xFF00CFFC),
                fontSize: 10,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.5,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRoleSelector() {
    final roles = ['Student', 'Volunteer', 'Others'];

    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: const Color(0x4C22262F),
        borderRadius: BorderRadius.circular(9999),
        border: Border.all(color: const Color(0x1945484F)),
      ),
      child: Row(
        children: roles.map((role) {
          final isSelected = selectedRole == role;
          return Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  selectedRole = role;
                });
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: isSelected ? const Color(0xFFAFA2FF) : Colors.transparent,
                  borderRadius: BorderRadius.circular(9999),
                  boxShadow: isSelected
                      ? [
                          const BoxShadow(
                            color: Color(0x33AFA2FF),
                            blurRadius: 10,
                            offset: Offset(0, 4),
                          )
                        ]
                      : [],
                ),
                child: Text(
                  role,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    color: isSelected
                        ? const Color(0xFF2C0097)
                        : const Color(0xFFA9ABB3),
                    fontSize: 12,
                    fontWeight:
                        isSelected ? FontWeight.w700 : FontWeight.w600,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildRegisterForm() {
    return Column(
      key: const ValueKey('register'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTextField(
          hintText: 'Full Name',
          prefixIcon: Icons.person_outline,
        ),
        const SizedBox(height: 16),
        _buildTextField(
          hintText: 'Email or Phone Number',
          prefixIcon: Icons.email_outlined,
        ),
        const SizedBox(height: 16),
        _buildTextField(
          hintText: 'Password',
          prefixIcon: Icons.lock_outline,
          suffixIcon: const Icon(Icons.visibility_outlined,
              color: Color(0xFFA9ABB3), size: 20),
          obscureText: true,
        ),
        const SizedBox(height: 16),
        _buildTextField(
          hintText: 'Confirm Password',
          prefixIcon: Icons.lock_outline,
          suffixIcon: const Icon(Icons.visibility_outlined,
              color: Color(0xFFA9ABB3), size: 20),
          obscureText: true,
        ),
        const SizedBox(height: 24),
        Text(
          'Who are you?',
          style: GoogleFonts.inter(
            color: const Color(0xCCA9ABB3),
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        _buildRoleSelector(),
        const SizedBox(height: 24),
        _buildTextField(
          hintText: 'Profession (e.g. Med Student, Nurse, etc.)',
          prefixIcon: Icons.work_outline,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Gradients
          Positioned(
            left: 0,
            right: 0,
            top: -200,
            child: Container(
              height: 600,
              decoration: const BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment.center,
                  radius: 0.5,
                  colors: [
                    Color(0x26AFA2FF),
                    Color(0x00AFA2FF),
                  ],
                ),
              ),
            ),
          ),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                    horizontal: 24.0, vertical: 48.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Top Logo / Icon
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: const BoxDecoration(
                        color: Color(0xFF22262F),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Color(0x33AFA2FF),
                            blurRadius: 30,
                            offset: Offset(0, 0),
                          )
                        ],
                      ),
                      child: const Icon(
                        Icons.volunteer_activism,
                        color: Color(0xFFAFA2FF),
                        size: 40,
                      ),
                    ),
                    const SizedBox(height: 24),

                    // App Name
                    Text(
                      'HelpInNeed',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.manrope(
                        color: const Color(0xFFAFA2FF),
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -1.5,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 4),

                    // Subtitle
                    Text(
                      'COMMUNITY FOR COMMUNITY',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(
                        color: const Color(0xFFA9ABB3),
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 2,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 40),

                    // Glassmorphism Card Container
                    Container(
                      constraints: const BoxConstraints(maxWidth: 448),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(32),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x3F000000),
                            blurRadius: 50,
                            offset: Offset(0, 25),
                            spreadRadius: -12,
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(32),
                        child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
                          child: Container(
                            padding: const EdgeInsets.all(32),
                            decoration: BoxDecoration(
                              color: const Color(0x9922262F), // 60% of surface-container-highest
                              borderRadius: BorderRadius.circular(32),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.05),
                                width: 1,
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Tab Bar
                                Row(
                                  children: [
                                    Expanded(
                                      child: GestureDetector(
                                        onTap: () =>
                                            setState(() => isLogin = true),
                                        child: Container(
                                          padding: const EdgeInsets.only(
                                              bottom: 16),
                                          decoration: BoxDecoration(
                                            border: Border(
                                              bottom: BorderSide(
                                                width: 2,
                                                color: isLogin
                                                    ? const Color(0xFFAFA2FF)
                                                    : Colors.transparent,
                                              ),
                                            ),
                                          ),
                                          alignment: Alignment.center,
                                          child: Text(
                                            'Sign In',
                                            style: GoogleFonts.inter(
                                              color: isLogin
                                                  ? const Color(0xFFAFA2FF)
                                                  : const Color(0xFFA9ABB3),
                                              fontSize: 14,
                                              fontWeight: isLogin
                                                  ? FontWeight.w700
                                                  : FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: GestureDetector(
                                        onTap: () =>
                                            setState(() => isLogin = false),
                                        child: Container(
                                          padding: const EdgeInsets.only(
                                              bottom: 16),
                                          decoration: BoxDecoration(
                                            border: Border(
                                              bottom: BorderSide(
                                                width: 2,
                                                color: !isLogin
                                                    ? const Color(0xFFAFA2FF)
                                                    : Colors.transparent,
                                              ),
                                            ),
                                          ),
                                          alignment: Alignment.center,
                                          child: Text(
                                            'Register',
                                            style: GoogleFonts.inter(
                                              color: !isLogin
                                                  ? const Color(0xFFAFA2FF)
                                                  : const Color(0xFFA9ABB3),
                                              fontSize: 14,
                                              fontWeight: !isLogin
                                                  ? FontWeight.w700
                                                  : FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 32),

                                // Animated Form Switcher
                                AnimatedSize(
                                  duration: const Duration(milliseconds: 300),
                                  curve: Curves.easeInOut,
                                  child: AnimatedSwitcher(
                                    duration: const Duration(milliseconds: 300),
                                    child: isLogin
                                        ? _buildSignInForm()
                                        : _buildRegisterForm(),
                                  ),
                                ),
                                const SizedBox(height: 32),

                                // Main Button
                                Container(
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      colors: [
                                        Color(0xFFAFA2FF),
                                        Color(0xFF7459F7)
                                      ],
                                      begin: Alignment.centerLeft,
                                      end: Alignment.centerRight,
                                    ),
                                    borderRadius: BorderRadius.circular(9999),
                                    boxShadow: const [
                                      BoxShadow(
                                        color: Color(0x4C7459F7),
                                        blurRadius: 20,
                                        offset: Offset(0, 8),
                                      ),
                                    ],
                                  ),
                                  child: ElevatedButton(
                                    onPressed: () {
                                      if (!isLogin) {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => const AdminVerifyingScreen(),
                                          ),
                                        );
                                      } else {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => const HomeScreen(),
                                          ),
                                        );
                                      }
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.transparent,
                                      shadowColor: Colors.transparent,
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 16),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(9999),
                                      ),
                                    ),
                                    child: Text(
                                      isLogin ? 'Sign In' : 'Register',
                                      style: GoogleFonts.inter(
                                        color: const Color(0xFF2C0097),
                                        fontSize: 18,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 32),

                                // Divider
                                Row(
                                  children: [
                                    const Expanded(
                                      child: Divider(
                                        color: Color(0x3345484F),
                                        thickness: 1,
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 16),
                                      child: Text(
                                        'OR CONTINUE WITH',
                                        style: GoogleFonts.inter(
                                          color: const Color(0xFFA9ABB3),
                                          fontSize: 10,
                                          fontWeight: FontWeight.w700,
                                          letterSpacing: 1,
                                        ),
                                      ),
                                    ),
                                    const Expanded(
                                      child: Divider(
                                        color: Color(0x3345484F),
                                        thickness: 1,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 24),

                                // Google Log In Button
                                Container(
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF1C2028),
                                    borderRadius: BorderRadius.circular(48),
                                    border: Border.all(
                                      color: const Color(0x1945484F),
                                      width: 1,
                                    ),
                                  ),
                                  child: Material(
                                    color: Colors.transparent,
                                    child: InkWell(
                                      borderRadius: BorderRadius.circular(48),
                                      onTap: () {},
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 16),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            const FaIcon(
                                              FontAwesomeIcons.google,
                                              color: Colors.white,
                                              size: 20,
                                            ),
                                            const SizedBox(width: 12),
                                            Text(
                                              'Google',
                                              style: GoogleFonts.inter(
                                                color: const Color(0xFFECEDF6),
                                                fontSize: 16,
                                                fontWeight: FontWeight.w600,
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
                      ),
                    ),
                    const SizedBox(height: 40),

                    // Privacy Policy / TOC
                    Wrap(
                      alignment: WrapAlignment.center,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          'By proceeding, you agree to our ',
                          style: GoogleFonts.inter(
                            color: const Color(0xFFA9ABB3),
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                            height: 1.63,
                          ),
                        ),
                        Text(
                          'Terms of Service',
                          style: GoogleFonts.inter(
                            color: const Color(0xFFAFA2FF),
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          ' • ',
                          style: GoogleFonts.inter(
                            color: const Color(0xFFA9ABB3),
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          'Privacy Policy',
                          style: GoogleFonts.inter(
                            color: const Color(0xFFAFA2FF),
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
