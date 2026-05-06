import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'home_screen.dart';
import 'request_page.dart';
import 'chat_screen.dart';
import 'profile_view.dart';

class SafetyCenter extends StatelessWidget {
  const SafetyCenter({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0E14),
      body: Stack(
        children: [
          // Background Gradient to follow Luminous Guardian design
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

          // Main Content
          Positioned.fill(
            child: ListView(
              padding: EdgeInsets.only(
                top: MediaQuery.of(context).padding.top + 80,
                bottom: 120,
                left: 24,
                right: 24,
              ),
              children: [
                _buildSectionTitle('Emergency Contacts'),
                const SizedBox(height: 16),
                _buildEmergencyContacts(),

                const SizedBox(height: 32),
                _buildSectionTitle('Quick Actions'),
                const SizedBox(height: 16),
                _buildQuickActions(),

                const SizedBox(height: 32),
                _buildSectionTitle('Safety Guidelines'),
                const SizedBox(height: 16),
                _buildSafetyGuidelines(),

                const SizedBox(height: 32),
                _buildSectionTitle('Account Security'),
                const SizedBox(height: 16),
                _buildAccountSecurity(),
              ],
            ),
          ),

          // Top Header
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.only(
                  top: MediaQuery.of(context).padding.top + 16,
                  left: 24,
                  right: 24,
                  bottom: 16),
              decoration: const BoxDecoration(
                color: Color(0x660B0E14),
                boxShadow: [
                  BoxShadow(
                    color: Color(0x66000000),
                    blurRadius: 48,
                    offset: Offset(0, 24),
                  )
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      InkWell(
                        onTap: () => Navigator.pop(context),
                        child: const Icon(Icons.arrow_back,
                            color: Color(0xFFAFA2FF), size: 28),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        'Safety Center',
                        style: GoogleFonts.manrope(
                          color: const Color(0xFFAFA2FF),
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.5,
                        ),
                      ),
                    ],
                  ),
                  const CircleAvatar(
                    radius: 20,
                    backgroundColor: Color(0x33AFA2FF),
                    backgroundImage: NetworkImage("https://placehold.co/100x100"),
                  ),
                ],
              ),
            ),
          ),

          // Bottom Navigation Bar
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: _buildBottomNavigationBar(context),
          )
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Text(
        title,
        style: GoogleFonts.manrope(
          color: const Color(0xFFECEDF6),
          fontSize: 20,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.5,
        ),
      ),
    );
  }

  Widget _buildEmergencyContacts() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: ShapeDecoration(
        color: Colors.white.withValues(alpha: 0.04), // Luminous Guardian standard for glass
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(32),
        ),
      ),
      child: Column(
        children: [
          _buildEmergencyRow(
            title: 'College Security',
            subtitle: '+1 (555) 012-3456',
            icon: Icons.security_outlined,
            iconColor: const Color(0xFFAFA2FF),
            iconBgColor: const Color(0x19AFA2FF),
          ),
          const SizedBox(height: 24),
          _buildEmergencyRow(
            title: 'Ambulance 108',
            subtitle: 'Medical Emergency',
            icon: Icons.local_hospital_outlined,
            iconColor: const Color(0xFFFF716C),
            iconBgColor: const Color(0x19FF716C),
          ),
          const SizedBox(height: 24),
          _buildEmergencyRow(
            title: 'Police 100',
            subtitle: 'Law Enforcement',
            icon: Icons.shield_outlined,
            iconColor: const Color(0xFF00CFFC),
            iconBgColor: const Color(0x1900CFFC),
          ),
        ],
      ),
    );
  }

  Widget _buildEmergencyRow({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color iconColor,
    required Color iconBgColor,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: ShapeDecoration(
                color: iconBgColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
              ),
              child: Center(
                child: Icon(icon, color: iconColor),
              ),
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.manrope(
                    color: const Color(0xFFECEDF6),
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  subtitle,
                  style: GoogleFonts.inter(
                    color: const Color(0xFFA9ABB3),
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
          decoration: ShapeDecoration(
            color: const Color(0x1900CFFC),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(9999),
            ),
          ),
          child: Text(
            'Call',
            style: GoogleFonts.inter(
              color: const Color(0xFF00CFFC),
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildQuickActions() {
    return GridView.count(
      crossAxisCount: 2,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      childAspectRatio: 1.1,
      children: [
        _buildActionCard(
          title: 'Share Location',
          icon: Icons.share_location_outlined,
          iconColor: const Color(0xFFAFA2FF),
        ),
        _buildActionCard(
          title: 'Safe Check-in',
          icon: Icons.person_pin_circle_outlined,
          iconColor: const Color(0xFF00CFFC),
        ),
        _buildActionCard(
          title: 'Block User',
          icon: Icons.block_outlined,
          iconColor: const Color(0xFFFF716C),
        ),
        _buildActionCard(
          title: 'Report Activity',
          icon: Icons.report_problem_outlined,
          iconColor: const Color(0xFFAFA2FF),
        ),
      ],
    );
  }

  Widget _buildActionCard({
    required String title,
    required IconData icon,
    required Color iconColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      decoration: ShapeDecoration(
        color: Colors.white.withValues(alpha: 0.04),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(32),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: iconColor, size: 32),
          const SizedBox(height: 16),
          Text(
            title,
            textAlign: TextAlign.center,
            style: GoogleFonts.manrope(
              color: const Color(0xFFECEDF6),
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSafetyGuidelines() {
    return Column(
      children: [
        _buildGuidelineCard(
          title: 'Safe Meetup Tips',
          icon: Icons.lightbulb_outline,
          iconColor: const Color(0xFF00CFFC),
        ),
        const SizedBox(height: 12),
        _buildGuidelineCard(
          title: 'Code of Conduct',
          icon: Icons.gavel_outlined, // Optional: menu_book_outlined
          iconColor: const Color(0xFFAFA2FF),
        ),
        const SizedBox(height: 12),
        _buildGuidelineCard(
          title: 'Emergency Tips',
          icon: Icons.help_outline,
          iconColor: const Color(0xFFFF716C),
        ),
      ],
    );
  }

  Widget _buildGuidelineCard({
    required String title,
    required IconData icon,
    required Color iconColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: ShapeDecoration(
        color: Colors.white.withValues(alpha: 0.04),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(32),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(icon, color: iconColor, size: 24),
              const SizedBox(width: 16),
              Text(
                title,
                style: GoogleFonts.manrope(
                  color: const Color(0xFFECEDF6),
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const Icon(Icons.keyboard_arrow_down, color: Color(0xFFA9ABB3)),
        ],
      ),
    );
  }

  Widget _buildAccountSecurity() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: ShapeDecoration(
        color: Colors.white.withValues(alpha: 0.04),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(32),
        ),
      ),
      child: Column(
        children: [
          _buildSecurityRow(
            title: 'Change Password',
            icon: Icons.password_outlined,
            trailingWidget: const Icon(Icons.chevron_right, color: Color(0xFFA9ABB3)),
          ),
          const SizedBox(height: 24),
          _buildSecurityRow(
            title: 'Two-Factor Authentication',
            subtitle: 'Enhanced account protection',
            icon: Icons.verified_user_outlined,
            iconColor: const Color(0xFFAFA2FF),
            trailingWidget: Container(
              width: 48,
              height: 24,
              padding: const EdgeInsets.all(4),
              decoration: ShapeDecoration(
                color: const Color(0xFFAFA2FF),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(9999),
                ),
              ),
              child: Align(
                alignment: Alignment.centerRight,
                child: Container(
                  width: 16,
                  height: 16,
                  decoration: ShapeDecoration(
                    color: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(9999),
                    ),
                    shadows: const [
                      BoxShadow(
                        color: Color(0x33000000),
                        blurRadius: 2,
                        offset: Offset(0, 1),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          _buildSecurityRow(
            title: 'Active Sessions',
            icon: Icons.devices_outlined,
            trailingWidget: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: ShapeDecoration(
                    color: const Color(0x33AFA2FF),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(9999),
                    ),
                  ),
                  child: Text(
                    '2 Active',
                    style: GoogleFonts.inter(
                      color: const Color(0xFFAFA2FF),
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(Icons.chevron_right, color: Color(0xFFA9ABB3)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSecurityRow({
    required String title,
    String? subtitle,
    required IconData icon,
    Color iconColor = const Color(0xFFECEDF6),
    required Widget trailingWidget,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(icon, color: iconColor, size: 24),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.inter(
                    color: const Color(0xFFECEDF6),
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: GoogleFonts.inter(
                      color: const Color(0xFFA9ABB3),
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ]
              ],
            ),
          ],
        ),
        trailingWidget,
      ],
    );
  }

  Widget _buildBottomNavigationBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 8, left: 16, right: 16, bottom: 24),
      decoration: const ShapeDecoration(
        color: Color(0x9910131A),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(32),
            topRight: Radius.circular(32),
          ),
        ),
        shadows: [
          BoxShadow(
            color: Color(0x4C000000),
            blurRadius: 40,
            offset: Offset(0, -10),
          )
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(
            icon: Icons.home_filled,
            label: 'HOME',
            onTap: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const HomeScreen()),
                (Route<dynamic> route) => false,
              );
            },
          ),
          _buildNavItem(
            icon: Icons.add_circle_outline,
            label: 'REQUEST',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const RequestPage()),
              );
            },
          ),
          _buildNavItem(
            icon: Icons.chat_bubble_outline,
            label: 'CHATS',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ChatScreen()),
              );
            },
          ),
          _buildNavItem(
            icon: Icons.person,
            label: 'PROFILE',
            isActive: true, // Remains highlighted since we entered from profile
            activeColor: const Color(0xFFAFA2FF),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProfileView()),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required String label,
    bool isActive = false,
    Color activeColor = const Color(0xFFAFA2FF),
    VoidCallback? onTap,
  }) {
    final color = isActive ? activeColor : const Color(0xFFA9ABB3);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: isActive
            ? ShapeDecoration(
                color: activeColor.withValues(alpha: 0.1),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              )
            : const BoxDecoration(color: Colors.transparent),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 4),
            Text(
              label,
              style: GoogleFonts.inter(
                color: color,
                fontSize: 10,
                fontWeight: FontWeight.w500,
                letterSpacing: 1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
