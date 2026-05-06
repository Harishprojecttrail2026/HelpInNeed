import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'request_page.dart';
import 'profile_view.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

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
                  center: Alignment(0, -0.6),
                  radius: 1.5,
                  colors: [
                    Color(0xFF1A1535),
                    Color(0xFF0B0E14),
                  ],
                ),
              ),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                // Header
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: const Icon(Icons.arrow_back, color: Color(0xFFAFA2FF)),
                      ),
                      const SizedBox(width: 16),
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: const Color(0x4CAFA2FF), width: 2),
                          image: const DecorationImage(
                            image: NetworkImage("https://placehold.co/40x40"),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Elena Vance',
                              style: GoogleFonts.manrope(color: const Color(0xFFECEDF6), fontSize: 18, fontWeight: FontWeight.w700, letterSpacing: -0.45),
                            ),
                            Text(
                              'VERIFIED VOLUNTEER',
                              style: GoogleFonts.inter(color: const Color(0xFF00CFFC), fontSize: 10, fontWeight: FontWeight.w500, letterSpacing: 1),
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.call_outlined, color: Color(0xFFA9ABB3)),
                      const SizedBox(width: 16),
                      const Icon(Icons.more_vert, color: Color(0xFFA9ABB3)),
                    ],
                  ),
                ),

                // Status Card
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 24),
                  padding: const EdgeInsets.all(16),
                  decoration: ShapeDecoration(
                    color: const Color(0x6622262F),
                    shape: RoundedRectangleBorder(
                      side: BorderSide(color: Colors.white.withAlpha(13), width: 1),
                      borderRadius: BorderRadius.circular(32),
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: const BoxDecoration(color: Color(0x33AFA2FF), shape: BoxShape.circle),
                        child: const Icon(Icons.medical_services, color: Color(0xFFAFA2FF), size: 20),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Prescription Pickup', style: GoogleFonts.manrope(color: const Color(0xFFECEDF6), fontSize: 14, fontWeight: FontWeight.w700)),
                            const SizedBox(height: 2),
                            Text('St. Mary\'s Pharmacy • 0.8 miles away', style: GoogleFonts.inter(color: const Color(0xFFA9ABB3), fontSize: 12)),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(color: const Color(0x1900CFFC), borderRadius: BorderRadius.circular(9999)),
                        child: Text('IN\nPROGRESS', textAlign: TextAlign.center, style: GoogleFonts.inter(color: const Color(0xFF00CFFC), fontSize: 10, fontWeight: FontWeight.w700, height: 1.2, letterSpacing: -0.5)),
                      ),
                    ],
                  ),
                ),

                // Chat Messages
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
                    children: [
                      Center(child: Text('TODAY, 10:45 AM', style: GoogleFonts.inter(color: const Color(0x99A9ABB3), fontSize: 10, letterSpacing: 2))),
                      const SizedBox(height: 24),

                      // Received 1
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(16),
                              constraints: const BoxConstraints(maxWidth: 290),
                              decoration: ShapeDecoration(
                                color: const Color(0x6622262F),
                                shape: RoundedRectangleBorder(
                                  side: BorderSide(color: Colors.white.withAlpha(13), width: 1),
                                  borderRadius: const BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16), bottomRight: Radius.circular(16)),
                                ),
                              ),
                              child: Text('Hi! I\'m just leaving the pharmacy now. They had both items in stock for you.', style: GoogleFonts.inter(color: const Color(0xFFECEDF6), fontSize: 14, height: 1.5)),
                            ),
                            const SizedBox(height: 4),
                            Padding(
                              padding: const EdgeInsets.only(left: 4),
                              child: Text('10:46 AM', style: GoogleFonts.inter(color: const Color(0xFFA9ABB3), fontSize: 10)),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Sent 1
                      Align(
                        alignment: Alignment.centerRight,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(16),
                              constraints: const BoxConstraints(maxWidth: 290),
                              decoration: const ShapeDecoration(
                                gradient: LinearGradient(colors: [Color(0xFFAFA2FF), Color(0xFF7459F7)]),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16), bottomLeft: Radius.circular(16)),
                                ),
                                shadows: [BoxShadow(color: Color(0x33AFA2FF), blurRadius: 24, offset: Offset(0, 8))],
                              ),
                              child: Text('That\'s such a relief, thank you so much Elena. I\'ve been struggling to get out since the rain started.', style: GoogleFonts.inter(color: const Color(0xFF210077), fontSize: 14, height: 1.5)),
                            ),
                            const SizedBox(height: 4),
                            Padding(
                              padding: const EdgeInsets.only(right: 4),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text('10:48 AM', style: GoogleFonts.inter(color: const Color(0xFFA9ABB3), fontSize: 10)),
                                  const SizedBox(width: 4),
                                  const Icon(Icons.done_all, color: Color(0xFFAFA2FF), size: 12),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Received 2
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(16),
                              constraints: const BoxConstraints(maxWidth: 290),
                              decoration: ShapeDecoration(
                                color: const Color(0x6622262F),
                                shape: RoundedRectangleBorder(
                                  side: BorderSide(color: Colors.white.withAlpha(13), width: 1),
                                  borderRadius: const BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(16), bottomRight: Radius.circular(16)),
                                ),
                              ),
                              child: Text('No problem at all! Happy to help. I should be at your doorstep in about 10 minutes.', style: GoogleFonts.inter(color: const Color(0xFFECEDF6), fontSize: 14, height: 1.5)),
                            ),
                            const SizedBox(height: 4),
                            Padding(
                              padding: const EdgeInsets.only(left: 4),
                              child: Text('10:50 AM', style: GoogleFonts.inter(color: const Color(0xFFA9ABB3), fontSize: 10)),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 32),

                      // Volunteer Actions
                      Row(
                        children: [
                          const Expanded(child: Divider(color: Color(0x4C45484F))),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Text('VOLUNTEER ACTIONS', style: GoogleFonts.inter(color: const Color(0xFFA9ABB3), fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 1)),
                          ),
                          const Expanded(child: Divider(color: Color(0x4C45484F))),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                            decoration: ShapeDecoration(
                              color: Colors.white.withAlpha(13),
                              shape: RoundedRectangleBorder(
                                side: BorderSide(color: Colors.white.withAlpha(26), width: 1),
                                borderRadius: BorderRadius.circular(48),
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.location_on_outlined, color: Color(0xFF00CFFC), size: 16),
                                const SizedBox(width: 8),
                                Text('I\'VE ARRIVED', style: GoogleFonts.manrope(color: const Color(0xFF00CFFC), fontSize: 12, fontWeight: FontWeight.w700)),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(colors: [Color(0xFFAFA2FF), Color(0xFF7459F7)]),
                              borderRadius: BorderRadius.circular(48),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.check_circle_outline, color: Colors.black, size: 16),
                                const SizedBox(width: 8),
                                Text('MARK COMPLETE', style: GoogleFonts.manrope(color: Colors.black, fontSize: 12, fontWeight: FontWeight.w700)),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 160), // Space for message input + bottom nav
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Message Box
          Positioned(
            left: 24,
            right: 24,
            bottom: 120, // Sit nicely above the navigation bar
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: ShapeDecoration(
                color: const Color(0x9922262F),
                shape: RoundedRectangleBorder(
                  side: BorderSide(color: Colors.white.withAlpha(26), width: 1),
                  borderRadius: BorderRadius.circular(9999),
                ),
                shadows: const [BoxShadow(color: Color(0x3F000000), blurRadius: 50, offset: Offset(0, 25), spreadRadius: -12)],
              ),
              child: Row(
                children: [
                  const SizedBox(width: 8),
                  const Icon(Icons.add_circle_outline, color: Color(0xFFA9ABB3)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      style: GoogleFonts.inter(color: Colors.white, fontSize: 14),
                      decoration: InputDecoration(
                        hintText: 'Message Elena...',
                        hintStyle: GoogleFonts.inter(color: const Color(0xFFA9ABB3), fontSize: 14),
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                  Container(
                    width: 40,
                    height: 40,
                    decoration: const BoxDecoration(
                      color: Color(0xFFAFA2FF),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.send, color: Color(0xFF2C0097), size: 18),
                  ),
                ],
              ),
            ),
          ),

          // Bottom Navigation
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: _buildBottomNav(context),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 8, left: 16, right: 16, bottom: 24),
      decoration: const ShapeDecoration(
        color: Color(0x9910131A),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(topLeft: Radius.circular(32), topRight: Radius.circular(32)),
        ),
        shadows: [BoxShadow(color: Color(0x4C000000), blurRadius: 40, offset: Offset(0, -10))],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(
              icon: Icons.home_filled,
              label: 'HOME',
              onTap: () => Navigator.popUntil(context, (route) => route.isFirst)),
          _buildNavItem(
              icon: Icons.add_circle_outline,
              label: 'REQUEST',
              onTap: () {
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const RequestPage()));
              }),
          _buildNavItem(
              icon: Icons.chat_bubble,
              label: 'CHATS',
              isActive: true,
              activeColor: const Color(0xFFAFA2FF)),
          _buildNavItem(
              icon: Icons.person_outline,
              label: 'PROFILE',
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const ProfileView()),
                );
              }),
        ],
      ),
    );
  }

  Widget _buildNavItem({required IconData icon, required String label, bool isActive = false, Color activeColor = const Color(0xFFAFA2FF), VoidCallback? onTap}) {
    final color = isActive ? activeColor : const Color(0xFFA9ABB3);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: isActive
            ? ShapeDecoration(color: activeColor.withAlpha(25), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)))
            : null,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 4),
            Text(label, style: GoogleFonts.inter(color: color, fontSize: 10, fontWeight: FontWeight.w500, letterSpacing: 1)),
          ],
        ),
      ),
    );
  }
}
