import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'request_page.dart';
import 'chat_screen.dart';
import 'profile_view.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0E14),
      body: Stack(
        children: [
          // Background Depth
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment.center,
                  radius: 1.2,
                  colors: [
                    Color(0xFF0B0E14),
                    Color(0xFF0B0E14),
                  ],
                ),
              ),
            ),
          ),

          // Map Nodes Extracted from Design
          Positioned(
            left: 70,
            top: 270,
            child: _buildMapNode(
                color: const Color(0xFFFF6E84),
                icon: Icons.medical_services_outlined,
                label: 'Emergency Kit Needed'),
          ),
          Positioned(
            left: 188,
            top: 418,
            child: _buildMapNode(
                color: const Color(0xFF00CFFC),
                icon: Icons.favorite_border,
                label: 'Listening Ear'),
          ),
          Positioned(
            left: 232,
            top: 529,
            child: _buildMapNode(
                color: const Color(0xFFFF6E84),
                size: 40,
                icon: Icons.local_hospital_outlined),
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
                      const Icon(Icons.menu,
                          color: Color(0xFFAFA2FF), size: 28),
                      const SizedBox(width: 8),
                      Text(
                        'HelpInNeed',
                        style: GoogleFonts.manrope(
                          color: const Color(0xFFAFA2FF),
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.5,
                        ),
                      ),
                    ],
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const ProfileView()),
                      );
                    },
                    child: const CircleAvatar(
                      radius: 20,
                      backgroundColor: Color(0x33AFA2FF),
                      backgroundImage:
                          NetworkImage("https://placehold.co/100x100"),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Search Bar and Tags
          Positioned(
            top: 110,
            left: 0,
            right: 0,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                spacing: 16,
                children: [
                  Container(
                    padding: const EdgeInsets.only(
                        left: 16, right: 8, top: 4, bottom: 4),
                    decoration: ShapeDecoration(
                      color: const Color(0x6622262F),
                      shape: RoundedRectangleBorder(
                        side: BorderSide(
                            width: 1,
                            color: Colors.white.withAlpha(13)), // 0.05
                        borderRadius: BorderRadius.circular(9999),
                      ),
                      shadows: const [
                        BoxShadow(
                          color: Color(0x3F000000),
                          blurRadius: 50,
                          offset: Offset(0, 25),
                          spreadRadius: -12,
                        )
                      ],
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.search,
                            color: Color(0xFFA9ABB3), size: 20),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextField(
                            style: GoogleFonts.inter(
                                color: Colors.white, fontSize: 14),
                            decoration: InputDecoration(
                              hintText: 'Search for nearby needs...',
                              hintStyle: GoogleFonts.inter(
                                color: const Color(0xFFA9ABB3),
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                        const Icon(Icons.tune,
                            color: Color(0xFFA9ABB3), size: 20),
                        const SizedBox(width: 8),
                        Container(
                          width: 40,
                          height: 40,
                          decoration: const BoxDecoration(
                            color: Color(0xFFAFA2FF),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.near_me,
                              color: Color(0xFF0B0E14), size: 20),
                        )
                      ],
                    ),
                  ),

                  // Action Chips
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _buildFilterChip('URGENT', const Color(0xFFFF6E84)),
                      _buildFilterChip('EMOTIONAL', const Color(0xFF00CFFC)),
                      _buildFilterChip('MEDICAL', const Color(0xFFAFA2FF)),
                    ],
                  )
                ],
              ),
            ),
          ),

          // Request Help Floating Button
          Positioned(
            right: 24,
            bottom: 110,
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const RequestPage()),
                );
              },
              child: Row(
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Color(0xFFAFA2FF), Color(0xFF7459F7)],
                      ),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Color(0x66AFA2FF),
                          blurRadius: 30,
                        )
                      ],
                    ),
                    child: const Icon(Icons.add, color: Colors.white, size: 32),
                  ),
                ],
              ),
            ),
          ),

          // Bottom Content
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Bottom Navigation Bar
                Container(
                  padding: const EdgeInsets.only(
                      top: 8, left: 16, right: 16, bottom: 24),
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
                          isActive: true,
                          activeColor: const Color(0xFFAFA2FF)),
                      _buildNavItem(
                          icon: Icons.add_circle_outline,
                          label: 'REQUEST',
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => const RequestPage()),
                            );
                          }),
                      _buildNavItem(
                          icon: Icons.chat_bubble_outline,
                          label: 'CHATS',
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => const ChatScreen()),
                            );
                          }),
                      _buildNavItem(
                          icon: Icons.person_outline,
                          label: 'PROFILE',
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => const ProfileView()),
                            );
                          }),
                    ],
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildMapNode(
      {double size = 48,
      required Color color,
      required IconData icon,
      String? label}) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (label != null)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            margin: const EdgeInsets.only(bottom: 8),
            decoration: ShapeDecoration(
              color: const Color(0x6622262F),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(9999),
              ),
            ),
            child: Text(
              label,
              style: GoogleFonts.inter(
                color: const Color(0xFFECEDF6),
                fontSize: 10,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: const Color(0x6622262F),
            shape: BoxShape.circle,
            border: Border.all(color: color.withAlpha(76)), // 0.3
          ),
          child: Stack(
            alignment: Alignment.center,
            clipBehavior: Clip.none,
            children: [
              Positioned(
                child: Container(
                  width: size * 1.6,
                  height: size * 1.6,
                  decoration: BoxDecoration(
                    color: color.withAlpha(51), // 0.2
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              Icon(icon, color: color, size: size * 0.5),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFilterChip(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: ShapeDecoration(
        color: const Color(0x6622262F),
        shape: RoundedRectangleBorder(
          side: BorderSide(width: 1, color: color.withAlpha(51)), // 0.2
          borderRadius: BorderRadius.circular(9999),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            margin: const EdgeInsets.only(right: 6),
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          Text(
            label,
            style: GoogleFonts.inter(
              color: color,
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(
      {required IconData icon,
      required String label,
      bool isActive = false,
      Color activeColor = const Color(0xFFAFA2FF),
      VoidCallback? onTap}) {
    final color = isActive ? activeColor : const Color(0xFFA9ABB3);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: isActive
            ? ShapeDecoration(
                color: activeColor.withAlpha(25), // 0.1
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
              )
            : null,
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
