import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AdminVerifyingScreen extends StatelessWidget {
  const AdminVerifyingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Gradient (1)
          Positioned(
            right: -100,
            top: -50,
            child: Container(
              width: 300,
              height: 300,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    Color(0x19AFA2FF),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          // Background Gradient (2)
          Positioned(
            left: -50,
            bottom: 100,
            child: Container(
              width: 250,
              height: 250,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    Color(0x1900CFFC),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          
          SafeArea(
            child: Column(
              children: [
                // Custom AppBar
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'HelpInNeed',
                        style: GoogleFonts.manrope(
                          color: const Color(0xFFAFA2FF),
                          fontSize: 24,
                          fontWeight: FontWeight.w900,
                          letterSpacing: -1.20,
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        borderRadius: BorderRadius.circular(9999),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(9999),
                            color: Colors.white.withValues(alpha: 0.05),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.logout_rounded, color: Color(0xFFA9ABB3), size: 16),
                              const SizedBox(width: 8),
                              Text(
                                'Log Out',
                                style: GoogleFonts.inter(
                                  color: const Color(0xFFA9ABB3),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                
                Expanded(
                  child: Center(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          // Shield Icon Container
                          Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Container(
                                width: 96,
                                height: 96,
                                decoration: BoxDecoration(
                                  color: const Color(0x33AFA2FF),
                                  borderRadius: BorderRadius.circular(32),
                                  border: Border.all(
                                    color: Colors.white.withValues(alpha: 0.10),
                                  ),
                                  boxShadow: const [
                                    BoxShadow(
                                      color: Color(0x3F000000),
                                      blurRadius: 50,
                                      offset: Offset(0, 25),
                                      spreadRadius: -12,
                                    ),
                                  ],
                                ),
                                child: const Center(
                                  child: Icon(
                                    Icons.security_outlined,
                                    size: 40,
                                    color: Color(0xFFAFA2FF),
                                  ),
                                ),
                              ),
                              Positioned(
                                right: -8,
                                bottom: -8,
                                child: Container(
                                  width: 32,
                                  height: 32,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF22262F),
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: const Color(0xFF0B0E14),
                                      width: 4,
                                    ),
                                  ),
                                  child: Center(
                                    child: Container(
                                      width: 8,
                                      height: 8,
                                      decoration: const BoxDecoration(
                                        color: Color(0xFF00CFFC),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          
                          const SizedBox(height: 32),
                          
                          // Checking Status Pill
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.05),
                              borderRadius: BorderRadius.circular(9999),
                              border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 6,
                                  height: 6,
                                  decoration: const BoxDecoration(
                                    color: Color(0xFF00CFFC),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'CHECKING STATUS...',
                                  style: GoogleFonts.inter(
                                    color: const Color(0xFF00CFFC),
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 2,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          
                          const SizedBox(height: 48),
                          
                          // Glassmorphism Main Card
                          Container(
                            width: double.infinity,
                            constraints: const BoxConstraints(maxWidth: 400),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(48),
                              boxShadow: const [
                                BoxShadow(
                                  color: Color(0x66000000),
                                  blurRadius: 48,
                                  offset: Offset(0, 24),
                                ),
                              ],
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(48),
                              child: BackdropFilter(
                                filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
                                child: Container(
                                  padding: const EdgeInsets.all(32),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.04), // Slightly visible dark bg
                                    borderRadius: BorderRadius.circular(48),
                                    border: Border.all(
                                      color: Colors.white.withValues(alpha: 0.05),
                                    ),
                                  ),
                                  child: Stack(
                                    children: [
                                      // Top subtle highlight line
                                      Positioned(
                                        top: 0,
                                        left: 0,
                                        right: 0,
                                        child: Container(
                                          height: 2,
                                          decoration: const BoxDecoration(
                                            gradient: LinearGradient(
                                              colors: [
                                                Color(0x00AFA2FF),
                                                Color(0x66AFA2FF),
                                                Color(0x00AFA2FF),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                      Column(
                                        children: [
                                          Text(
                                            'Verifying your\ncredentials...',
                                            textAlign: TextAlign.center,
                                            style: GoogleFonts.manrope(
                                              color: const Color(0xFFECEDF6),
                                              fontSize: 30,
                                              fontWeight: FontWeight.w800,
                                              height: 1.2,
                                              letterSpacing: -0.75,
                                            ),
                                          ),
                                          const SizedBox(height: 16),
                                          Text(
                                            "Our admins are reviewing your\nprofile to keep the community\nsafe. You'll receive a notification\nonce approved.",
                                            textAlign: TextAlign.center,
                                            style: GoogleFonts.inter(
                                              color: const Color(0xFFA9ABB3),
                                              fontSize: 16,
                                              fontWeight: FontWeight.w400,
                                              height: 1.6,
                                            ),
                                          ),
                                          const SizedBox(height: 32),
                                          
                                          // Email Support Button
                                          Container(
                                            width: double.infinity,
                                            decoration: BoxDecoration(
                                              gradient: const LinearGradient(
                                                begin: Alignment.topLeft,
                                                end: Alignment.bottomRight,
                                                colors: [Color(0xFFAFA2FF), Color(0xFF7459F7)],
                                              ),
                                              borderRadius: BorderRadius.circular(9999),
                                              boxShadow: const [
                                                BoxShadow(
                                                  color: Color(0x33AFA2FF),
                                                  blurRadius: 15,
                                                  offset: Offset(0, 10),
                                                ),
                                              ],
                                            ),
                                            child: ElevatedButton.icon(
                                              onPressed: () {},
                                              icon: const Icon(Icons.email_outlined, color: Colors.black, size: 20),
                                              label: Text(
                                                'Email Support',
                                                style: GoogleFonts.inter(
                                                  color: Colors.black,
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w700,
                                                ),
                                              ),
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor: Colors.transparent,
                                                shadowColor: Colors.transparent,
                                                padding: const EdgeInsets.symmetric(vertical: 16),
                                                shape: RoundedRectangleBorder(
                                                  borderRadius: BorderRadius.circular(9999),
                                                ),
                                              ),
                                            ),
                                          ),
                                          const SizedBox(height: 16),
                                          
                                          // Refresh App Button
                                          Container(
                                            width: double.infinity,
                                            decoration: BoxDecoration(
                                              color: Colors.white.withValues(alpha: 0.05),
                                              borderRadius: BorderRadius.circular(9999),
                                              border: Border.all(
                                                color: Colors.white.withValues(alpha: 0.10),
                                              ),
                                            ),
                                            child: ElevatedButton.icon(
                                              onPressed: () {},
                                              icon: const Icon(Icons.refresh_rounded, color: Color(0xFFECEDF6), size: 20),
                                              label: Text(
                                                'Refresh App',
                                                style: GoogleFonts.inter(
                                                  color: const Color(0xFFECEDF6),
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor: Colors.transparent,
                                                shadowColor: Colors.transparent,
                                                padding: const EdgeInsets.symmetric(vertical: 16),
                                                shape: RoundedRectangleBorder(
                                                  borderRadius: BorderRadius.circular(9999),
                                                ),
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
                          ),
                          
                          const SizedBox(height: 48),
                          
                          Text(
                            'ESTIMATED REVIEW TIME: 2-4 BUSINESS DAYS.\nTHANK YOU FOR YOUR PATIENCE AS WE BUILD A\nTRUSTED COMMUNITY.',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.inter(
                              color: const Color(0x99A9ABB3),
                              fontSize: 11,
                              fontWeight: FontWeight.w400,
                              height: 2,
                              letterSpacing: 1.10,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
