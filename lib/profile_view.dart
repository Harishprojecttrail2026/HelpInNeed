import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'home_screen.dart';
import 'request_page.dart';
import 'chat_screen.dart';
import 'edit_profile.dart';
import 'payment_history.dart';
import 'safety_center.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0E14),
      body: Stack(
        children: [
          // Background Color / Profile Gradient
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

          // Main Scrollable Content
          Positioned.fill(
            child: ListView(
              padding: EdgeInsets.only(
                top: MediaQuery.of(context).padding.top + 80,
                bottom: 120,
                left: 24,
                right: 24,
              ),
              children: [
                const SizedBox(height: 16),
                _buildProfileHeader(),
                const SizedBox(height: 32),
                _buildStatsCards(),
                const SizedBox(height: 32),
                _buildRatingSection(
                  title: 'Volunteer Rating',
                  icon: Icons.volunteer_activism_outlined,
                  iconColor: const Color(0xFFAFA2FF),
                  ratings: [
                    _RatingItem('Reliability', 5.0, const Color(0xFFAFA2FF)),
                    _RatingItem('Communication', 4.7, const Color(0xFFAFA2FF)),
                  ],
                ),
                const SizedBox(height: 24),
                _buildRatingSection(
                  title: 'Requester Rating',
                  icon: Icons.person_search_outlined,
                  iconColor: const Color(0xFF00CFFC),
                  ratings: [
                    _RatingItem(
                        'Clarity of Needs', 4.9, const Color(0xFF00CFFC)),
                    _RatingItem('Gratitude', 5.0, const Color(0xFF00CFFC)),
                  ],
                ),
                const SizedBox(height: 32),
                _buildRecentReviewsSection(),
                const SizedBox(height: 32),
                _buildSettingsSection(context),
                const SizedBox(height: 40),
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
                  const CircleAvatar(
                    radius: 20,
                    backgroundColor: Color(0x33AFA2FF),
                    backgroundImage:
                        NetworkImage("https://placehold.co/100x100"),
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
            child: Container(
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
                      onTap: () {
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const HomeScreen()),
                          (Route<dynamic> route) => false,
                        );
                      }),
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
                      icon: Icons.person,
                      label: 'PROFILE',
                      isActive: true,
                      activeColor: const Color(0xFFAFA2FF)),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Column(
      children: [
        Stack(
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
                    color: Color(0x3F000000),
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
                    image: NetworkImage("https://placehold.co/112x112"),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 4,
              right: 4,
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: const BoxDecoration(
                  color: Color(0xFF00CFFC),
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
                  Icons.verified,
                  color: Color(0xFF0B0E14),
                  size: 16,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          'Alex Johnson',
          textAlign: TextAlign.center,
          style: GoogleFonts.manrope(
            color: const Color(0xFFECEDF6),
            fontSize: 30,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.75,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'University of Stanford',
          textAlign: TextAlign.center,
          style: GoogleFonts.inter(
            color: const Color(0xFFA9ABB3),
            fontSize: 16,
            fontWeight: FontWeight.w500,
            height: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildStatsCards() {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            value: '24',
            label: 'TOTAL HELPS',
            valueColor: const Color(0xFFAFA2FF),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildStatCard(
            value: '5',
            label: 'REQUESTS',
            valueColor: const Color(0xFF00CFFC),
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required String value,
    required String label,
    required Color valueColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 24),
      decoration: BoxDecoration(
        color: Colors.white
            .withValues(alpha: 0.04), // Luminous Guardian standard for glass
        borderRadius: BorderRadius.circular(32),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: GoogleFonts.manrope(
              color: valueColor,
              fontSize: 30,
              fontWeight: FontWeight.w900,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: GoogleFonts.inter(
              color: const Color(0xFFA9ABB3),
              fontSize: 12,
              fontWeight: FontWeight.w400,
              letterSpacing: 1.2,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRatingSection({
    required String title,
    required IconData icon,
    required Color iconColor,
    required List<_RatingItem> ratings,
  }) {
    // Add avg rating block if it is requester rating?
    // Oh wait, avg rating is a separate box in the layout?
    // Let's add the avg rating card on top of these if needed.
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(32),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: iconColor, size: 24),
              const SizedBox(width: 8),
              Text(
                title,
                style: GoogleFonts.manrope(
                  color: const Color(0xFFECEDF6),
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...ratings
              .map((rating) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              rating.label,
                              style: GoogleFonts.inter(
                                color: const Color(0xFFA9ABB3),
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            Text(
                              rating.value.toStringAsFixed(1),
                              style: GoogleFonts.inter(
                                color: const Color(0xFFECEDF6),
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Container(
                          width: double.infinity,
                          height: 6,
                          decoration: BoxDecoration(
                            color: const Color(0xFF22262F),
                            borderRadius: BorderRadius.circular(9999),
                          ),
                          child: FractionallySizedBox(
                            alignment: Alignment.centerLeft,
                            widthFactor: rating.value / 5.0,
                            child: Container(
                              decoration: BoxDecoration(
                                color: rating.color,
                                borderRadius: BorderRadius.circular(9999),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  )),
        ],
      ),
    );
  }

  Widget _buildRecentReviewsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // "Avg. Rating" block
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 24),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.04),
            borderRadius: BorderRadius.circular(32),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    '4.8',
                    style: GoogleFonts.manrope(
                      color: const Color(0xFFFF716C),
                      fontSize: 30,
                      fontWeight: FontWeight.w900,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Icon(Icons.star, color: Color(0xFFFF716C), size: 24),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                'AVG. RATING',
                style: GoogleFonts.inter(
                  color: const Color(0xFFA9ABB3),
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  letterSpacing: 1.2,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 32),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Recent Reviews',
              style: GoogleFonts.manrope(
                color: const Color(0xFFECEDF6),
                fontSize: 24,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.60,
              ),
            ),
            Text(
              'View All',
              style: GoogleFonts.inter(
                color: const Color(0xFFAFA2FF),
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        _buildReviewCard(
          name: 'Sarah Miller',
          time: '2 days ago',
          rating: 5,
          text:
              '"Alex was incredibly helpful with my physics tutor request. Patient and explained everything clearly. Highly recommend!"',
          avatarUrl: 'https://placehold.co/40x40',
        ),
        const SizedBox(height: 16),
        _buildReviewCard(
          name: 'James Wilson',
          time: '1 week ago',
          rating: 4,
          text:
              '"Helped me carry some heavy equipment across campus. Very reliable and quick to respond."',
          avatarUrl: 'https://placehold.co/40x40',
        ),
      ],
    );
  }

  Widget _buildReviewCard({
    required String name,
    required String time,
    required int rating,
    required String text,
    required String avatarUrl,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.04),
        border: Border.all(
          width: 1, // Changed to 1 to adhere to softer borders if needed, or 0.
          color: const Color(0x1945484F),
        ),
        borderRadius: BorderRadius.circular(32),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundImage: NetworkImage(avatarUrl),
                    radius: 20,
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: GoogleFonts.inter(
                          color: const Color(0xFFECEDF6),
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        time,
                        style: GoogleFonts.inter(
                          color: const Color(0xFFA9ABB3),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Row(
                children: List.generate(5, (index) {
                  return Icon(
                    index < rating ? Icons.star : Icons.star_border,
                    color: const Color(0xFFFF716C),
                    size: 16,
                  );
                }),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            text,
            style: GoogleFonts.inter(
              color: const Color(0xFFA9ABB3),
              fontSize: 14,
              height: 1.63,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Settings',
          style: GoogleFonts.manrope(
            color: const Color(0xFFECEDF6),
            fontSize: 24,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.60,
          ),
        ),
        const SizedBox(height: 16),
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFF10131A), // surface-container-low
            borderRadius: BorderRadius.circular(32),
            border: Border.all(color: const Color(0x1945484F)),
          ),
          child: Column(
            children: [
              _buildSettingItem(
                context: context,
                title: 'Edit Profile',
                icon: Icons.edit_outlined,
                iconColor: const Color(0xFFAFA2FF),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const EditProfile()),
                  );
                },
              ),
              const Divider(color: Color(0x0C45484F), height: 1),
              _buildSettingItem(
                context: context,
                title: 'Payment History',
                icon: Icons.payments_outlined,
                iconColor: const Color(0xFF00CFFC),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const PaymentHistory()),
                  );
                },
              ),
              const Divider(color: Color(0x0C45484F), height: 1),
              _buildSettingItem(
                context: context,
                title: 'Safety Center',
                icon: Icons.security_outlined,
                iconColor: const Color(0xFFFF716C),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const SafetyCenter()),
                  );
                },
              ),
              const Divider(color: Color(0x0C45484F), height: 1),
              _buildSettingItem(
                title: 'Log Out',
                icon: Icons.logout_outlined,
                iconColor: const Color(0xFFFF6E84),
                textColor: const Color(0xFFFF6E84),
                isLogout: true,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSettingItem({
    BuildContext? context,
    required String title,
    required IconData icon,
    required Color iconColor,
    Color? textColor,
    bool isLogout = false,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: iconColor.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: iconColor, size: 20),
              ),
              const SizedBox(width: 16),
              Text(
                title,
                style: GoogleFonts.inter(
                  color: textColor ?? const Color(0xFFECEDF6),
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          if (!isLogout)
            const Icon(Icons.chevron_right, color: Color(0xFFA9ABB3)),
        ],
      ),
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
                color: activeColor.withValues(alpha: 0.1),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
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

class _RatingItem {
  final String label;
  final double value;
  final Color color;

  _RatingItem(this.label, this.value, this.color);
}
