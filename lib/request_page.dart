import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'request_details.dart';
import 'chat_screen.dart';
import 'profile_view.dart';

class RequestPage extends StatefulWidget {
  const RequestPage({super.key});

  @override
  State<RequestPage> createState() => _RequestPageState();
}

class _RequestPageState extends State<RequestPage> {
  String _selectedUrgency = 'Urgent';
  bool _isPaid = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0E14),
      body: Stack(
        children: [
          // Background Gradient matching Luminous Guardian depth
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
                // Custom Header
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: Colors.white.withAlpha(13), // 0.05
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.close,
                              color: Colors.white, size: 20),
                        ),
                      ),
                      Expanded(
                        child: Text(
                          'Request Help',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.manrope(
                            color: const Color(0xFFAFA2FF),
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.5,
                          ),
                        ),
                      ),
                      const SizedBox(width: 40), // Balance the close button
                    ],
                  ),
                ),

                // Scrollable Content
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      children: [
                        const SizedBox(height: 16),
                        // "See Request Details" pill
                        Center(
                          child: GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) =>
                                        const RequestDetailsScreen()),
                              );
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 24, vertical: 10),
                              decoration: ShapeDecoration(
                                color: Colors.white.withAlpha(10), // 0.04
                                shape: RoundedRectangleBorder(
                                  side: const BorderSide(
                                    width: 1,
                                    color: Color(0x26AFA2FF),
                                  ),
                                  borderRadius: BorderRadius.circular(9999),
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(Icons.info_outline,
                                      color: Color(0xFFECEDF6), size: 16),
                                  const SizedBox(width: 8),
                                  Text(
                                    'See Request Details  >',
                                    style: GoogleFonts.inter(
                                      color: const Color(0xFFECEDF6),
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 24),

                        // Main Request Form Container
                        Container(
                          padding: const EdgeInsets.all(20),
                          margin: const EdgeInsets.only(bottom: 120),
                          decoration: ShapeDecoration(
                            color: Colors.white.withAlpha(10),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(32),
                              side: const BorderSide(
                                width: 1,
                                color: Color(0x26AFA2FF),
                              ),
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
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildFieldLabel('REQUEST TITLE'),
                              _buildTextField(
                                  hint: 'What do you need help with?'),
                              const SizedBox(height: 24),
                              _buildFieldLabel('CATEGORY'),
                              _buildDropdownField('Medical Assistance'),
                              const SizedBox(height: 24),
                              _buildFieldLabel('URGENCY LEVEL'),
                              _buildUrgencyToggle(),
                              const SizedBox(height: 24),
                              _buildFieldLabel('DESCRIPTION'),
                              _buildTextField(
                                hint:
                                    'Provide more details about your\nrequest...',
                                maxLines: 4,
                              ),
                              const SizedBox(height: 24),
                              _buildFieldLabel('SCHEDULED FOR'),
                              _buildTextFieldWithIcon(
                                hint: 'mm/dd/yyyy, --:--',
                                icon: Icons.calendar_today_outlined,
                              ),
                              const SizedBox(height: 24),
                              _buildFieldLabel('LOCATION'),
                              _buildTextFieldWithIcon(
                                hint: 'Current Location',
                                icon: Icons.location_on_outlined,
                              ),
                              const SizedBox(height: 16),
                              
                              // Live Map Feed
                              Container(
                                height: 128,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(6),
                                  border: Border.all(
                                      color: Colors.white.withAlpha(13)),
                                  image: const DecorationImage(
                                    image: NetworkImage(
                                        "https://placehold.co/306x126"),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                alignment: Alignment.bottomLeft,
                                padding: const EdgeInsets.all(12),
                                child: Text(
                                  'LIVE MAP FEED',
                                  style: GoogleFonts.inter(
                                    color: const Color(0xB2ECEDF6),
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                              ),

                              const SizedBox(height: 32),
                              const Divider(
                                  color: Color(0x19FFFFFF), height: 1),
                              const SizedBox(height: 24),

                              // Payment Preference
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Payment Preference',
                                          style: GoogleFonts.inter(
                                            color: const Color(0xFFECEDF6),
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          'Choose if you want to offer\na reward',
                                          style: GoogleFonts.inter(
                                            color: const Color(0xFFA9ABB3),
                                            fontSize: 12,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  // Right Toggle
                                  Container(
                                    padding: const EdgeInsets.all(4),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF22262F),
                                      borderRadius:
                                          BorderRadius.circular(9999),
                                    ),
                                    child: Row(
                                      children: [
                                        _buildToggleBtn('Free', !_isPaid,
                                            () => setState(() => _isPaid = false)),
                                        _buildToggleBtn('Paid', _isPaid,
                                            () => setState(() => _isPaid = true)),
                                      ],
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 16),
                              
                              // Estimated Cost Box
                              Stack(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 20, vertical: 16),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(6),
                                      border: Border.all(
                                          color: const Color(0xFF6B7280)),
                                    ),
                                    child: Row(
                                      children: [
                                        Text('\$',
                                            style: GoogleFonts.inter(
                                                color: const Color(0xFFAFA2FF),
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold)),
                                        const SizedBox(width: 8),
                                        Text('0.00',
                                            style: GoogleFonts.manrope(
                                                color: const Color(0xFF6B7280),
                                                fontSize: 18,
                                                fontWeight: FontWeight.bold)),
                                        const Spacer(),
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.end,
                                          children: [
                                            Text('EST. TOTAL',
                                                style: GoogleFonts.inter(
                                                    color:
                                                        const Color(0xFFA9ABB3),
                                                    fontSize: 10)),
                                            Text('\$0.00',
                                                style: GoogleFonts.inter(
                                                    color:
                                                        const Color(0xFF00CFFC),
                                                    fontSize: 12,
                                                    fontWeight:
                                                        FontWeight.bold)),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                '* Platform takes 5% commission on paid requests to keep\nHelpInNeed running.',
                                style: GoogleFonts.inter(
                                  color: const Color(0xCCA9ABB3),
                                  fontSize: 11,
                                  fontStyle: FontStyle.italic,
                                ),
                              ),

                              const SizedBox(height: 32),
                              
                              // Bottom CTA
                              Container(
                                width: double.infinity,
                                height: 56,
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [
                                      Color(0xFFAFA2FF),
                                      Color(0xFF7459F7)
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(9999),
                                  boxShadow: const [
                                    BoxShadow(
                                      color: Color(0x33AFA2FF),
                                      blurRadius: 20,
                                      offset: Offset(0, 10),
                                    )
                                  ],
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  'Post Request',
                                  style: GoogleFonts.manrope(
                                    color: const Color(0xFF2C0097),
                                    fontSize: 18,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 16),
                              Center(
                                child: Text(
                                  'BY POSTING, YOU AGREE TO OUR SAFETY\nGUIDELINES',
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.inter(
                                    color: const Color(0xFFA9ABB3),
                                    fontSize: 11,
                                    letterSpacing: 1,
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
              ],
            ),
          ),

          // Custom Bottom Navigation Bar matching HomeScreen styling
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: _buildBottomNav(),
          ),
        ],
      ),
    );
  }

  Widget _buildFieldLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0, left: 4),
      child: Text(
        text,
        style: GoogleFonts.inter(
          color: const Color(0xFFA9ABB3),
          fontSize: 12,
          fontWeight: FontWeight.w600,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildTextField({required String hint, int maxLines = 1}) {
    bool isWhiteBg = (hint.contains('What do you need'));

    return Container(
      decoration: BoxDecoration(
        color: isWhiteBg ? Colors.white : const Color(0x1A10131A),
        borderRadius: BorderRadius.circular(6),
        border: isWhiteBg
            ? Border.all(color: const Color(0xFF6B7280))
            : Border.all(color: const Color(0x33AFA2FF)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Expanded(
            child: Text(
              hint,
              style: GoogleFonts.inter(
                color: const Color(0x9973757D),
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdownField(String text) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0x1A10131A),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: const Color(0x33AFA2FF)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(text,
              style: GoogleFonts.inter(
                  color: const Color(0xFFECEDF6), fontSize: 16)),
          const Icon(Icons.keyboard_arrow_down, color: Color(0xFFECEDF6)),
        ],
      ),
    );
  }

  Widget _buildTextFieldWithIcon(
      {required String hint, required IconData icon}) {
    bool isWhiteBg = hint.contains('mm/dd');

    return Container(
      decoration: BoxDecoration(
        color: isWhiteBg ? Colors.white : const Color(0x1A10131A),
        borderRadius: BorderRadius.circular(6),
        border: isWhiteBg
            ? Border.all(color: const Color(0xFF6B7280))
            : Border.all(color: const Color(0x33AFA2FF)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            hint,
            style: GoogleFonts.inter(
              color: isWhiteBg
                  ? const Color(0x9973757D)
                  : const Color(0xFFECEDF6),
              fontSize: 16,
            ),
          ),
          Icon(icon,
              color: isWhiteBg
                  ? const Color(0x9973757D)
                  : const Color(0xFFECEDF6)),
        ],
      ),
    );
  }

  Widget _buildUrgencyToggle() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFF10131A),
        borderRadius: BorderRadius.circular(9999),
        border: Border.all(color: Colors.white.withAlpha(13)),
      ),
      child: Row(
        children: [
          Expanded(
              child: _buildUrgencyOption('Urgent',
                  _selectedUrgency == 'Urgent', const Color(0xFFFF716C))),
          Expanded(
              child: _buildUrgencyOption('Today', _selectedUrgency == 'Today',
                  const Color(0xFFA9ABB3))),
          Expanded(
              child: _buildUrgencyOption(
                  'Flexible',
                  _selectedUrgency == 'Flexible',
                  const Color(0xFFA9ABB3))),
        ],
      ),
    );
  }

  Widget _buildUrgencyOption(String text, bool isSelected, Color color) {
    return GestureDetector(
      onTap: () => setState(() => _selectedUrgency = text),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: isSelected && text == 'Urgent'
            ? BoxDecoration(
                color: const Color(0x33F94D4E),
                borderRadius: BorderRadius.circular(9999),
              )
            : null,
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: GoogleFonts.inter(
            color: color,
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildToggleBtn(String label, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: isSelected
            ? BoxDecoration(
                color: const Color(0xFFAFA2FF),
                borderRadius: BorderRadius.circular(9999),
                boxShadow: const [
                  BoxShadow(
                      color: Color(0x33AFA2FF),
                      blurRadius: 10,
                      offset: Offset(0, 4)),
                ],
              )
            : null,
        child: Text(
          label,
          style: GoogleFonts.inter(
            color:
                isSelected ? const Color(0xFF2C0097) : const Color(0xFFA9ABB3),
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      padding: const EdgeInsets.only(top: 8, left: 16, right: 16, bottom: 24),
      decoration: const ShapeDecoration(
        color: Color(0x9910131A),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(32), topRight: Radius.circular(32)),
        ),
        shadows: [
          BoxShadow(
              color: Color(0x4C000000), blurRadius: 40, offset: Offset(0, -10))
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(
              icon: Icons.home_filled,
              label: 'HOME',
              onTap: () => Navigator.pop(context)),
          _buildNavItem(
              icon: Icons.add_circle,
              label: 'REQUEST',
              isActive: true,
              activeColor: const Color(0xFFAFA2FF)),
          _buildNavItem(
              icon: Icons.chat_bubble_outline, 
              label: 'CHATS',
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const ChatScreen()),
                );
              }),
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
                color: activeColor.withAlpha(25),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)))
            : null,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 4),
            Text(label,
                style: GoogleFonts.inter(
                    color: color,
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 1)),
          ],
        ),
      ),
    );
  }
}
