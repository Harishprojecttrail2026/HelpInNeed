import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class EditProfile extends StatelessWidget {
  const EditProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0E14),
      body: Stack(
        children: [
          // Background Gradient (Luminous Guardian style)
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment(0.0, -0.8),
                  radius: 1.2,
                  colors: [
                    Color(0xFF2A0091),
                    Color(0xFF0B0E14),
                  ],
                ),
              ),
            ),
          ),
          
          SafeArea(
            child: Column(
              children: [
                _buildAppBar(context),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
                    child: Column(
                      children: [
                        _buildProfileImage(),
                        const SizedBox(height: 16),
                        Text(
                          'Alex Johnson',
                          style: GoogleFonts.manrope(
                            color: const Color(0xFFECEDF6),
                            fontSize: 24,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Member since October 2023',
                          style: GoogleFonts.inter(
                            color: const Color(0xFFA9ABB3),
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        const SizedBox(height: 32),
                        
                        _buildField(
                          label: 'FULL NAME',
                          value: 'Alex Johnson',
                          icon: Icons.person_outline,
                          iconColor: const Color(0xFFAFA2FF),
                        ),
                        const SizedBox(height: 16),
                        _buildField(
                          label: 'EMAIL ADDRESS',
                          value: 'alex.j@helpinneed.org',
                          icon: Icons.email_outlined,
                          iconColor: const Color(0xFFAFA2FF),
                        ),
                        const SizedBox(height: 16),
                        _buildField(
                          label: 'PHONE NUMBER',
                          value: '+1 (555) 0123-4567',
                          icon: Icons.phone_outlined,
                          iconColor: const Color(0xFFAFA2FF),
                        ),
                        const SizedBox(height: 16),
                        _buildField(
                          label: 'ROLE / PROFESSION',
                          value: 'Volunteer Student',
                          icon: Icons.badge_outlined,
                          iconColor: const Color(0xFFAFA2FF),
                        ),
                        const SizedBox(height: 16),
                        _buildField(
                          label: 'BIO',
                          value: 'Passionate about community service and helping elderly residents in the North District.',
                          icon: Icons.description_outlined,
                          iconColor: const Color(0xFFAFA2FF),
                          maxLines: 3,
                        ),
                        
                        const SizedBox(height: 40),
                        
                        // Update Profile Button
                        Container(
                          width: double.infinity,
                          height: 64,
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
                                blurRadius: 24,
                                offset: Offset(0, 12),
                              ),
                            ],
                          ),
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              borderRadius: BorderRadius.circular(9999),
                              onTap: () {
                                Navigator.pop(context);
                              },
                              child: Center(
                                child: Text(
                                  'Update Profile',
                                  style: GoogleFonts.manrope(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                      ],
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

  Widget _buildAppBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Icon(
                  Icons.arrow_back,
                  color: Color(0xFFAFA2FF),
                  size: 28,
                ),
              ),
              const SizedBox(width: 16),
              Text(
                'Edit Profile',
                style: GoogleFonts.manrope(
                  color: const Color(0xFFECEDF6),
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.5,
                ),
              ),
            ],
          ),
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Text(
              'Save',
              style: GoogleFonts.inter(
                color: const Color(0xFFAFA2FF),
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileImage() {
    return Stack(
      alignment: Alignment.center,
      clipBehavior: Clip.none,
      children: [
        Container(
          width: 128,
          height: 128,
          padding: const EdgeInsets.all(4),
          decoration: ShapeDecoration(
            gradient: const LinearGradient(
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
              colors: [Color(0xFFAFA2FF), Color(0xFF00CFFC)],
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(9999),
            ),
            shadows: const [
              BoxShadow(
                color: Color(0x3FAFA2FF),
                blurRadius: 50,
                offset: Offset(0, 25),
              )
            ],
          ),
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFF0B0E14), width: 4),
              image: const DecorationImage(
                image: NetworkImage("https://placehold.co/120x120"),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
        Positioned(
          bottom: 0,
          right: 0,
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: const BoxDecoration(
              color: Color(0xFFAFA2FF),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Color(0x33000000),
                  blurRadius: 10,
                  offset: Offset(0, 5),
                )
              ],
            ),
            child: const Icon(
              Icons.camera_alt_outlined,
              color: Color(0xFF0B0E14),
              size: 20,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildField({
    required String label,
    required String value,
    required IconData icon,
    required Color iconColor,
    int maxLines = 1,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.04), // Luminous Guardian floating card style
        borderRadius: BorderRadius.circular(32),
      ),
      child: Row(
        crossAxisAlignment: maxLines > 1 ? CrossAxisAlignment.start : CrossAxisAlignment.center,
        children: [
          Padding(
            padding: EdgeInsets.only(top: maxLines > 1 ? 4.0 : 0.0),
            child: Icon(icon, color: iconColor, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: GoogleFonts.inter(
                    color: const Color(0xFFA9ABB3),
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1,
                  ),
                ),
                const SizedBox(height: 4),
                TextFormField(
                  initialValue: value,
                  maxLines: maxLines,
                  style: GoogleFonts.inter(
                    color: const Color(0xFFECEDF6),
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                  decoration: const InputDecoration(
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                    border: InputBorder.none,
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
