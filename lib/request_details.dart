import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class RequestDetailsScreen extends StatelessWidget {
  const RequestDetailsScreen({super.key});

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
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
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
                          child: const Icon(Icons.arrow_back, color: Colors.white, size: 20),
                        ),
                      ),
                      Expanded(
                        child: Text(
                          'Request Details',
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
                
                // Content
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Chips
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                              decoration: ShapeDecoration(
                                color: const Color(0x19FF6E84),
                                shape: RoundedRectangleBorder(
                                  side: const BorderSide(width: 1, color: Color(0x33FF6E84)),
                                  borderRadius: BorderRadius.circular(9999),
                                ),
                              ),
                              child: Row(
                                children: [
                                  const Icon(Icons.error_outline, size: 12, color: Color(0xFFFF6E84)),
                                  const SizedBox(width: 4),
                                  Text(
                                    'HIGH URGENCY',
                                    style: GoogleFonts.inter(
                                      color: const Color(0xFFFF6E84),
                                      fontSize: 10,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 1.20,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 12),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                              decoration: ShapeDecoration(
                                color: const Color(0x19AFA2FF),
                                shape: RoundedRectangleBorder(
                                  side: const BorderSide(width: 1, color: Color(0x33AFA2FF)),
                                  borderRadius: BorderRadius.circular(9999),
                                ),
                              ),
                              child: Text(
                                'MEDICAL',
                                style: GoogleFonts.inter(
                                  color: const Color(0xFFAFA2FF),
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 1.20,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        
                        // Title
                        Text(
                          'First Aid\nAssistance',
                          style: GoogleFonts.manrope(
                            color: const Color(0xFFECEDF6),
                            fontSize: 36,
                            fontWeight: FontWeight.w800,
                            height: 1.25,
                          ),
                        ),
                        const SizedBox(height: 16),
                        
                        // Subtitle
                        Row(
                          children: [
                            const Icon(Icons.access_time, size: 16, color: Color(0xFFA9ABB3)),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                'Requested 5 minutes ago • Expected in 10-15 mins',
                                style: GoogleFonts.inter(
                                  color: const Color(0xFFA9ABB3),
                                  fontSize: 14,
                                  height: 1.5,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        
                        // Main Details Container
                        Container(
                          width: double.infinity,
                          decoration: ShapeDecoration(
                            color: Colors.white.withAlpha(10), // 0.04
                            shape: RoundedRectangleBorder(
                              side: BorderSide(color: Colors.white.withAlpha(13)), // 0.05
                              borderRadius: BorderRadius.circular(32),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // User Info Section
                              Padding(
                                padding: const EdgeInsets.all(24),
                                child: Column(
                                  children: [
                                    Stack(
                                      alignment: Alignment.bottomCenter,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(bottom: 10),
                                          child: Container(
                                            width: 80,
                                            height: 80,
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              border: Border.all(color: const Color(0x4CAFA2FF), width: 3),
                                              image: const DecorationImage(
                                                image: NetworkImage("https://placehold.co/80x80"),
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                          ),
                                        ),
                                        Positioned(
                                          bottom: 0,
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                            decoration: ShapeDecoration(
                                              color: const Color(0xFF00CFFC),
                                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(9999)),
                                            ),
                                            child: Text(
                                              'VERIFIED',
                                              style: GoogleFonts.inter(
                                                color: const Color(0xFF004050),
                                                fontSize: 10,
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 16),
                                    Text(
                                      'Sarah Jenkins',
                                      style: GoogleFonts.manrope(
                                        color: const Color(0xFFECEDF6),
                                        fontSize: 20,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        const Icon(Icons.star, color: Color(0xFF00CFFC), size: 16),
                                        const SizedBox(width: 4),
                                        Text(
                                          '4.9',
                                          style: GoogleFonts.inter(
                                            color: const Color(0xFF00CFFC),
                                            fontSize: 14,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        const SizedBox(width: 6),
                                        Text(
                                          '(128 helps)',
                                          style: GoogleFonts.inter(
                                            color: const Color(0xFFA9ABB3),
                                            fontSize: 12,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 24),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(vertical: 12),
                                            decoration: ShapeDecoration(
                                              color: const Color(0xFF22262F),
                                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(9999)),
                                            ),
                                            child: const Icon(Icons.chat_bubble_outline, color: Color(0xFFA9ABB3), size: 20),
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(vertical: 12),
                                            decoration: ShapeDecoration(
                                              color: const Color(0xFF22262F),
                                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(9999)),
                                            ),
                                            child: const Icon(Icons.phone_outlined, color: Color(0xFFA9ABB3), size: 20),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 12),
                                    Text(
                                      'Contact enabled once request is accepted',
                                      style: GoogleFonts.inter(
                                        color: const Color(0xFFA9ABB3),
                                        fontSize: 10,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              
                              // Divider
                              Divider(color: Colors.white.withAlpha(13), height: 1),
                              
                              // Description
                              Padding(
                                padding: const EdgeInsets.all(24),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'REQUEST DESCRIPTION',
                                      style: GoogleFonts.inter(
                                        color: const Color(0xFFA9ABB3),
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                        letterSpacing: 1.5,
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    Text(
                                      '"Minor injury sustained during a morning jog at the park. I have a deep scrape on my knee and feel slightly faint. I have no medical supplies with me. Requesting basic first aid, antiseptic, and perhaps a bottle of water. I am sitting near the North Fountain."',
                                      style: GoogleFonts.inter(
                                        color: const Color(0xFFECEDF6),
                                        fontSize: 16,
                                        height: 1.5,
                                      ),
                                    ),
                                    const SizedBox(height: 24),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Container(
                                            padding: const EdgeInsets.all(16),
                                            decoration: BoxDecoration(
                                              color: const Color(0xFF10131A),
                                              borderRadius: BorderRadius.circular(6),
                                            ),
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                const Icon(Icons.medical_services_outlined, color: Color(0xFFAFA2FF), size: 20),
                                                const SizedBox(height: 12),
                                                Text(
                                                  'CATEGORY',
                                                  style: GoogleFonts.inter(color: const Color(0xFFA9ABB3), fontSize: 10, fontWeight: FontWeight.bold),
                                                ),
                                                const SizedBox(height: 4),
                                                Text(
                                                  'Emergency\nFirst Aid',
                                                  style: GoogleFonts.inter(color: const Color(0xFFECEDF6), fontSize: 14, fontWeight: FontWeight.bold),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Container(
                                            padding: const EdgeInsets.all(16),
                                            decoration: BoxDecoration(
                                              color: const Color(0xFF10131A),
                                              borderRadius: BorderRadius.circular(6),
                                            ),
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                const Icon(Icons.people_outline, color: Color(0xFF00CFFC), size: 20),
                                                const SizedBox(height: 12),
                                                Text(
                                                  'RESPONDERS NEEDED',
                                                  style: GoogleFonts.inter(color: const Color(0xFFA9ABB3), fontSize: 10, fontWeight: FontWeight.bold),
                                                ),
                                                const SizedBox(height: 4),
                                                Text(
                                                  '1 Volunteer\n',
                                                  style: GoogleFonts.inter(color: const Color(0xFFECEDF6), fontSize: 14, fontWeight: FontWeight.bold),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              
                              // Location
                              Container(
                                decoration: BoxDecoration(
                                  border: Border(top: BorderSide(color: Colors.white.withAlpha(13))),
                                ),
                                child: Column(
                                  children: [
                                    Container(
                                      height: 160,
                                      decoration: const BoxDecoration(
                                        image: DecorationImage(
                                          image: NetworkImage("https://placehold.co/340x192"),
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      child: Stack(
                                        children: [
                                          Container(
                                            decoration: const BoxDecoration(
                                              gradient: LinearGradient(
                                                colors: [Color(0xCC10131A), Colors.transparent],
                                                begin: Alignment.centerLeft,
                                                end: Alignment.centerRight,
                                              ),
                                            ),
                                          ),
                                          Positioned(
                                            top: 16,
                                            left: 16,
                                            child: Container(
                                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                              decoration: ShapeDecoration(
                                                color: const Color(0xFFAFA2FF),
                                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(9999)),
                                                shadows: const [
                                                  BoxShadow(color: Color(0x40000000), blurRadius: 10, offset: Offset(0, 4)),
                                                ],
                                              ),
                                              child: Row(
                                                children: [
                                                  Container(
                                                    width: 8, height: 8,
                                                    decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                                                  ),
                                                  const SizedBox(width: 8),
                                                  Text(
                                                    'LIVE LOCATION',
                                                    style: GoogleFonts.inter(
                                                      color: const Color(0xFF2C0097),
                                                      fontSize: 10,
                                                      fontWeight: FontWeight.w800,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(24),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'LOCATION',
                                            style: GoogleFonts.inter(
                                              color: const Color(0xFFA9ABB3),
                                              fontSize: 12,
                                              fontWeight: FontWeight.w700,
                                              letterSpacing: 1.5,
                                            ),
                                          ),
                                          const SizedBox(height: 12),
                                          Text(
                                            'North Fountain, Central Park',
                                            style: GoogleFonts.inter(
                                              color: const Color(0xFFECEDF6),
                                              fontSize: 18,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            '0.4 miles away from you',
                                            style: GoogleFonts.inter(
                                              color: const Color(0xFFA9ABB3),
                                              fontSize: 14,
                                            ),
                                          ),
                                          const SizedBox(height: 16),
                                          Row(
                                            children: [
                                              const Icon(Icons.directions_outlined, color: Color(0xFF00CFFC), size: 20),
                                              const SizedBox(width: 8),
                                              Text(
                                                'Get Directions',
                                                style: GoogleFonts.inter(
                                                  color: const Color(0xFF00CFFC),
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w700,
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
                            ],
                          ),
                        ),
                        
                        const SizedBox(height: 24),
                        
                        // Safety First Box
                        Container(
                          padding: const EdgeInsets.all(24),
                          decoration: ShapeDecoration(
                            color: const Color(0x19F94D4E),
                            shape: RoundedRectangleBorder(
                              side: const BorderSide(color: Color(0x33F94D4E)),
                              borderRadius: BorderRadius.circular(24), // The design shows a rounded box
                            ),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(Icons.shield_outlined, color: Color(0xFFFF716C)),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Safety First',
                                      style: GoogleFonts.inter(
                                        color: const Color(0xFFFF716C),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      'By volunteering, you agree to follow HelpInNeed safety protocols. Always meet in visible areas and confirm your identity upon arrival.',
                                      style: GoogleFonts.inter(
                                        color: const Color(0xFFA9ABB3),
                                        fontSize: 12,
                                        height: 1.5,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        
                        const SizedBox(height: 120), // Padding for whatever bottom action might be there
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
}
