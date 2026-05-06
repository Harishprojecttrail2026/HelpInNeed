import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'otp_verification.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => OtpVerificationScreen(
            email: _emailController.text,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0E14),
      body: Stack(
        children: [
          // Background Gradient (matching the app's dark mode glow)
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
                    const SizedBox(height: 40),
                    // Main Glassmorphism Card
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
                                color: Colors.white.withValues(alpha: 0.05), // Ghost Border
                                width: 1,
                              ),
                            ),
                            child: Stack(
                              clipBehavior: Clip.none,
                              children: [
                                Form(
                                  key: _formKey,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Align(
                                        alignment: Alignment.centerLeft,
                                        child: IconButton(
                                          padding: EdgeInsets.zero,
                                          constraints: const BoxConstraints(),
                                          icon: const Icon(
                                            Icons.arrow_back,
                                            color: Color(0xFFA9ABB3),
                                            size: 24,
                                          ),
                                          onPressed: () => Navigator.pop(context),
                                        ),
                                      ),
                                      const SizedBox(height: 24),
                                      Text(
                                        'Forgot Password?',
                                        style: GoogleFonts.manrope(
                                          color: const Color(0xFFECEDF6),
                                          fontSize: 24,
                                          fontWeight: FontWeight.w700,
                                          height: 1.33,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        'Enter your email or phone number to\nreceive an OTP to reset your password.',
                                        style: GoogleFonts.inter(
                                          color: const Color(0xFFA9ABB3),
                                          fontSize: 14,
                                          fontWeight: FontWeight.w400,
                                          height: 1.63,
                                        ),
                                      ),
                                      const SizedBox(height: 32),
                                      Text(
                                        'REGISTERED EMAIL',
                                        style: GoogleFonts.inter(
                                          color: const Color(0xFFA9ABB3),
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                          letterSpacing: 1.2,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      TextFormField(
                                        controller: _emailController,
                                        style: GoogleFonts.inter(color: Colors.white, fontSize: 16),
                                        keyboardType: TextInputType.emailAddress,
                                        validator: (value) {
                                          if (value == null || value.trim().isEmpty) {
                                            return 'Email is required';
                                          }
                                          final emailRegExp = RegExp(
                                            r'^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+',
                                          );
                                          if (!emailRegExp.hasMatch(value.trim())) {
                                            return 'Enter a valid email address';
                                          }
                                          return null;
                                        },
                                        decoration: InputDecoration(
                                          hintText: 'e.g. name@example.com',
                                          hintStyle: GoogleFonts.inter(
                                            color: const Color(0x66A9ABB3),
                                            fontSize: 16,
                                          ),
                                          prefixIcon: const Padding(
                                            padding: EdgeInsets.only(left: 20, right: 12),
                                            child: Icon(Icons.email_outlined, color: Color(0xFFA9ABB3), size: 20),
                                          ),
                                          filled: true,
                                          fillColor: const Color(0xFF22262F),
                                          contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 24),
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(6),
                                            borderSide: BorderSide.none,
                                          ),
                                          errorStyle: const TextStyle(
                                            color: Color(0xFFFF6E84),
                                          ),
                                          errorBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(6),
                                            borderSide: const BorderSide(
                                              color: Color(0xFFFF6E84),
                                              width: 1,
                                            ),
                                          ),
                                          focusedErrorBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(6),
                                            borderSide: const BorderSide(
                                              color: Color(0xFFFF6E84),
                                              width: 1,
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 32),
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
                                              blurRadius: 24,
                                              offset: Offset(0, 8),
                                            ),
                                          ],
                                        ),
                                        child: ElevatedButton(
                                          onPressed: _submit,
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: Colors.transparent,
                                            shadowColor: Colors.transparent,
                                            padding: const EdgeInsets.symmetric(vertical: 16),
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(9999),
                                            ),
                                          ),
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              Text(
                                                'Send OTP',
                                                style: GoogleFonts.manrope(
                                                  color: const Color(0xFF210077),
                                                  fontSize: 18,
                                                  fontWeight: FontWeight.w700,
                                                ),
                                              ),
                                              const SizedBox(width: 8),
                                              const Icon(
                                                Icons.send_outlined,
                                                color: Color(0xFF210077),
                                                size: 18,
                                              ),
                                            ],
                                          ),
                                        ),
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
                    const SizedBox(height: 32),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Remembered your password? ',
                          style: GoogleFonts.inter(
                            color: const Color(0xFFA9ABB3),
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: Text(
                            'Sign In',
                            style: GoogleFonts.inter(
                              color: const Color(0xFFAFA2FF),
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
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
