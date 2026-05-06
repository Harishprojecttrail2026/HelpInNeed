import 'dart:ui';
import 'package:flutter/material.dart';

class AdminHomeScreen extends StatelessWidget {
  const AdminHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0E14),
      body: Stack(
        children: [
          // Background Gradient (Luminous Guardian glow)
          Positioned(
            top: -100,
            left: -100,
            child: Container(
              width: 350,
              height: 350,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    Color(0x26AFA2FF),
                    Color(0x00AFA2FF),
                  ],
                ),
              ),
            ),
          ),
          
          SafeArea(
            bottom: false,
            child: Column(
              children: [
                _buildHeader(),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.only(left: 24, right: 24, top: 16, bottom: 120),
                    children: [
                      _buildStatCard(
                        title: 'TOTAL ACTIVE REQUESTS',
                        value: '1,284',
                        subtitle: '+12% ↑',
                        subtitleColor: const Color(0xFF00CFFC),
                        valueColor: const Color(0xFFAFA2FF),
                        iconColor: const Color(0x19AFA2FF),
                      ),
                      const SizedBox(height: 16),
                      _buildStatCard(
                        title: 'TOTAL VERIFIED VOLUNTEERS',
                        value: '8,421',
                        subtitle: 'New Milestone',
                        subtitleColor: const Color(0xFFAFA2FF),
                        valueColor: const Color(0xFF00CFFC),
                        iconColor: const Color(0x1900CFFC),
                      ),
                      const SizedBox(height: 16),
                      _buildStatCard(
                        title: 'TOTAL PENDING APPROVALS',
                        value: '42',
                        subtitle: 'Requires Action',
                        subtitleColor: const Color(0xFFA9ABB3),
                        valueColor: const Color(0xFFFF716C),
                        iconColor: const Color(0x19FF716C),
                      ),
                      const SizedBox(height: 32),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Pending Approvals',
                            style: TextStyle(
                              color: Color(0xFFECEDF6),
                              fontSize: 20,
                              fontFamily: 'Manrope',
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          TextButton(
                            onPressed: () {},
                            child: const Text(
                              'View All Queue',
                              style: TextStyle(
                                color: Color(0xFF00CFFC),
                                fontSize: 14,
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      _buildApprovalCard(
                        name: 'Marcus Thorne',
                        role: 'Medical Volunteer',
                        imageUrl: 'https://placehold.co/100x100/10131a/afa2ff.png?text=MT',
                        tag1: 'URGENT',
                        tag1Color: const Color(0xFFFF716C),
                        tag1Bg: const Color(0x33FF716C),
                        tag2: 'ID VERIFIED',
                        tag2Color: const Color(0xFFA9ABB3),
                        tag2Bg: Colors.white.withOpacity(0.05),
                      ),
                      const SizedBox(height: 16),
                      _buildApprovalCard(
                        name: 'Elena Rodriguez',
                        role: 'Emotional Support',
                        imageUrl: 'https://placehold.co/100x100/10131a/00cffc.png?text=ER',
                        tag1: 'CERTIFIED',
                        tag1Color: const Color(0xFF00CFFC),
                        tag1Bg: const Color(0x3300CFFC),
                      ),
                      const SizedBox(height: 16),
                      _buildApprovalCard(
                        name: 'Samuel Jenkins',
                        role: 'General Assistance',
                        imageUrl: 'https://placehold.co/100x100/10131a/ecedf6.png?text=SJ',
                        tag1: 'LOCAL RESIDENT',
                        tag1Color: const Color(0xFFA9ABB3),
                        tag1Bg: Colors.white.withOpacity(0.05),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          _buildBottomNavBar(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        children: [
          const Icon(Icons.admin_panel_settings_outlined, color: Color(0xFFAFA2FF), size: 28),
          const SizedBox(width: 12),
          const Text(
            'Admin Control',
            style: TextStyle(
              color: Color(0xFFAFA2FF),
              fontSize: 24,
              fontFamily: 'Manrope',
              fontWeight: FontWeight.w700,
              letterSpacing: -0.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required String subtitle,
    required Color subtitleColor,
    required Color valueColor,
    required Color iconColor,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.04), // Base glass layer
        borderRadius: BorderRadius.circular(32),
        border: Border.all(
          color: const Color(0xFF45484F).withOpacity(0.15),
          width: 1,
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(32),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
          child: Stack(
            children: [
              Positioned(
                right: -24,
                top: -24,
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: iconColor,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Color(0xFFA9ABB3),
                        fontSize: 14,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w500,
                        letterSpacing: 0.70,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          value,
                          style: TextStyle(
                            color: valueColor,
                            fontSize: 36,
                            fontFamily: 'Manrope',
                            fontWeight: FontWeight.w800,
                            height: 1.1,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: Text(
                            subtitle,
                            style: TextStyle(
                              color: subtitleColor,
                              fontSize: 14,
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildApprovalCard({
    required String name,
    required String role,
    required String imageUrl,
    required String tag1,
    required Color tag1Color,
    required Color tag1Bg,
    String? tag2,
    Color? tag2Color,
    Color? tag2Bg,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.04), // Base glass layer
        borderRadius: BorderRadius.circular(32),
        border: Border.all(
          color: const Color(0xFF45484F).withOpacity(0.15),
          width: 1,
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(32),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: const Color(0xFF10131A),
                      backgroundImage: NetworkImage(imageUrl),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            name,
                            style: const TextStyle(
                              color: Color(0xFFECEDF6),
                              fontSize: 16,
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Applied as: $role',
                            style: const TextStyle(
                              color: Color(0xFFA9ABB3),
                              fontSize: 12,
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              _buildTag(tag1, tag1Color, tag1Bg),
                              if (tag2 != null) const SizedBox(width: 8),
                              if (tag2 != null && tag2Color != null && tag2Bg != null)
                                _buildTag(tag2, tag2Color, tag2Bg),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          side: const BorderSide(color: Color(0xFF45484F)),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(9999),
                          ),
                        ),
                        child: const Text(
                          'Reject',
                          style: TextStyle(
                            color: Color(0xFFA9ABB3),
                            fontSize: 14,
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(9999),
                          gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [Color(0xFFAFA2FF), Color(0xFF7459F7)],
                          ),
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x33AFA2FF),
                              blurRadius: 15,
                              offset: Offset(0, 10),
                              spreadRadius: -3,
                            ),
                          ],
                        ),
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: () {},
                            borderRadius: BorderRadius.circular(9999),
                            child: const Padding(
                              padding: EdgeInsets.symmetric(vertical: 14),
                              child: Center(
                                child: Text(
                                  'Approve',
                                  style: TextStyle(
                                    color: Color(0xFF2C0097),
                                    fontSize: 14,
                                    fontFamily: 'Inter',
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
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
    );
  }

  Widget _buildTag(String text, Color textColor, Color bgColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(9999),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontSize: 10,
          fontFamily: 'Inter',
          fontWeight: FontWeight.w700,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildBottomNavBar() {
    return Align(
      alignment: Alignment.bottomCenter,
      child: ClipRRect(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 40, sigmaY: 40),
          child: Container(
            height: 95,
            decoration: const BoxDecoration(
              color: Color(0x9910131A), // slightly transparent
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildNavItem(
                  icon: Icons.grid_view_rounded,
                  label: 'DASHBOARD',
                  isActive: true,
                ),
                _buildNavItem(
                  icon: Icons.people_outline_rounded,
                  label: 'USERS',
                  isActive: false,
                ),
                _buildNavItem(
                  icon: Icons.bar_chart_rounded,
                  label: 'REPORTS',
                  isActive: false,
                ),
                _buildNavItem(
                  icon: Icons.settings_outlined,
                  label: 'SETTINGS',
                  isActive: false,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({required IconData icon, required String label, required bool isActive}) {
    if (isActive) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFAFA2FF), Color(0xFF7459F7)],
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Color(0x4CAFA2FF),
              blurRadius: 15,
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white, size: 24),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 10,
                fontFamily: 'Inter',
                fontWeight: FontWeight.w600,
                letterSpacing: 1,
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: const Color(0xFF64748B), size: 24),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFF64748B),
            fontSize: 10,
            fontFamily: 'Inter',
            fontWeight: FontWeight.w500,
            letterSpacing: 1,
          ),
        ),
      ],
    );
  }
}
