import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PaymentHistory extends StatelessWidget {
  const PaymentHistory({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0E14),
      body: Stack(
        children: [
          // Background Glow
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment(0.0, 0.0),
                  radius: 1.5,
                  colors: [
                    Color(0x26AFA2FF),
                    Color(0x00AFA2FF),
                  ],
                ),
              ),
            ),
          ),

          // Main Scrollable Content
          Positioned.fill(
            child: ListView(
              padding: EdgeInsets.only(
                top: MediaQuery.of(context).padding.top + 96,
                bottom: 48,
                left: 24,
                right: 24,
              ),
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Recent Transactions',
                      style: GoogleFonts.manrope(
                        color: const Color(0xFFECEDF6),
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      'Filter',
                      style: GoogleFonts.inter(
                        color: const Color(0xFF00CFFC),
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                _buildTransactionCard(
                  title: 'Medical Supplies\nDelivery',
                  date: 'Oct 24, 2023 • 14:30',
                  amount: '-\$120.00',
                  status: 'COMPLETED',
                  iconData: Icons.medical_services_outlined,
                  iconColor: const Color(0xFFFF6E84),
                  amountColor: const Color(0xFFFF716C),
                  statusColor: const Color(0xFFA9ABB3),
                ),
                const SizedBox(height: 16),
                _buildTransactionCard(
                  title: 'Community Kitchen\nFund',
                  date: 'Oct 22, 2023 • 09:15',
                  amount: '+\$450.00',
                  status: 'PROCESSING',
                  iconData: Icons.volunteer_activism_outlined,
                  iconColor: const Color(0xFF00CFFC),
                  amountColor: const Color(0xFFAFA2FF),
                  statusColor: const Color(0xFF00CFFC),
                ),
                const SizedBox(height: 16),
                _buildTransactionCard(
                  title: 'Education Grant\nPayment',
                  date: 'Oct 20, 2023 • 11:45',
                  amount: '-\$85.00',
                  status: 'COMPLETED',
                  iconData: Icons.school_outlined,
                  iconColor: const Color(0xFFAFA2FF),
                  amountColor: const Color(0xFFFF716C),
                  statusColor: const Color(0xFFA9ABB3),
                ),
                const SizedBox(height: 16),
                _buildTransactionCard(
                  title: 'Emergency\nTransport',
                  date: 'Oct 18, 2023 • 23:10',
                  amount: '-\$300.00',
                  status: 'PENDING',
                  iconData: Icons.emergency_outlined,
                  iconColor: const Color(0xFFFF6E84),
                  amountColor: const Color(0xFFFF716C),
                  statusColor: const Color(0xFFFF6E84),
                ),
                const SizedBox(height: 48),
                _buildFullStatementCard(),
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
                  left: 16,
                  right: 24,
                  bottom: 16),
              decoration: const BoxDecoration(
                color: Color(0x990B0E14),
                boxShadow: [
                  BoxShadow(
                    color: Color(0x66000000),
                    blurRadius: 48,
                    offset: Offset(0, 24),
                  )
                ],
              ),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Color(0xFFAFA2FF)),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Payment History',
                    style: GoogleFonts.manrope(
                      color: const Color(0xFFAFA2FF),
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionCard({
    required String title,
    required String date,
    required String amount,
    required String status,
    required IconData iconData,
    required Color iconColor,
    required Color amountColor,
    required Color statusColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.04), // Luminous Guardian class card
        border: Border.all(
          width: 1,
          color: Colors.white.withValues(alpha: 0.05),
        ),
        borderRadius: BorderRadius.circular(32),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0C000000),
            blurRadius: 2,
            offset: Offset(0, 1),
          )
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: iconColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(iconData, color: iconColor),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: GoogleFonts.inter(
                          color: const Color(0xFFECEDF6),
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          height: 1.25,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        date,
                        style: GoogleFonts.inter(
                          color: const Color(0xFFA9ABB3),
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                amount,
                style: GoogleFonts.manrope(
                  color: amountColor,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                status,
                style: GoogleFonts.inter(
                  color: statusColor,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFullStatementCard() {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        border: Border.all(
          width: 1,
          color: const Color(0x4C45484F),
        ),
        borderRadius: BorderRadius.circular(32),
      ),
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: const BoxDecoration(
              color: Color(0xFF1C2028),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.receipt_long_outlined,
              color: Color(0xFFA9ABB3),
              size: 28,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Need a full statement?',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              color: const Color(0xFFECEDF6),
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Generate a PDF report of all your\ntransactions for the last 12 months.',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              color: const Color(0xFFA9ABB3),
              fontSize: 14,
              height: 1.43,
            ),
          ),
          const SizedBox(height: 24),
          InkWell(
            onTap: () {},
            borderRadius: BorderRadius.circular(9999),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFFAFA2FF), Color(0xFF7459F7)],
                ),
                borderRadius: BorderRadius.circular(9999),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x66AFA2FF),
                    blurRadius: 15,
                    offset: Offset(0, 0),
                  )
                ], // Luminous glow
              ),
              child: Center(
                child: Text(
                  'Download Report',
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
