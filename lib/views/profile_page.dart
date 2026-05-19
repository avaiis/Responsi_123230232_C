import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controllers/auth_controller.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();

    return Scaffold(
      backgroundColor: const Color(0xFFFDFCFE),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header banner
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFFE0C3FC), Color(0xFFFBC2EB)],
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(36),
                  bottomRight: Radius.circular(36),
                ),
              ),
              child: SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 16, 24, 36),
                  child: Column(
                    children: [
                      // Avatar
                      Container(
                        width: 90, height: 90,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFFC39BD3).withOpacity(0.3),
                              blurRadius: 20,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: const Icon(Icons.person_rounded,
                            size: 52, color: Color(0xFFC39BD3)),
                      ),
                      const SizedBox(height: 14),

                      // Username
                      Obx(() => Text(
                            authController.username.value,
                            style: GoogleFonts.poppins(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          )),
                      const SizedBox(height: 4),
                      Text('Gamer Sejati 🎮',
                          style: GoogleFonts.poppins(
                              fontSize: 13, color: Colors.black54)),
                    ],
                  ),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
              child: Column(
                children: [
                  // Kesan, pesan, kritik
                  _sectionCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFBC2EB).withOpacity(0.4),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Icon(Icons.favorite_rounded,
                                  color: Colors.redAccent, size: 18),
                            ),
                            const SizedBox(width: 10),
                            Text('Kesan & Pesan',
                                style: GoogleFonts.poppins(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black87)),
                          ],
                        ),
                        const SizedBox(height: 14),
                        Text(
                          'Praktikum mobile sangat aduh gatau pusing. Menantang tapi ngeselin.',
                          style: GoogleFonts.poppins(
                              fontSize: 13,
                              color: Colors.black54,
                              height: 1.6),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: const Color(0xFFE0C3FC).withOpacity(0.4),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Icon(Icons.lightbulb_outline_rounded,
                                  color: Color(0xFF8E44AD), size: 18),
                            ),
                            const SizedBox(width: 10),
                            Text('Kritik & Saran',
                                style: GoogleFonts.poppins(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black87)),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Semoga TPM maju mundur lah aku agak sebel sm TPM',
                          style: GoogleFonts.poppins(
                              fontSize: 13,
                              color: Colors.black54,
                              height: 1.6),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 28),

                  // Logout
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Get.defaultDialog(
                          title: 'Logout',
                          middleText: 'Yakin ingin logout?',
                          textConfirm: 'Logout',
                          textCancel: 'Batal',
                          confirmTextColor: Colors.white,
                          buttonColor: Colors.redAccent,
                          onConfirm: () => authController.logout(),
                        );
                      },
                      icon: const Icon(Icons.logout_rounded,
                          color: Colors.redAccent, size: 20),
                      label: Text('Logout',
                          style: GoogleFonts.poppins(
                              color: Colors.redAccent,
                              fontSize: 15,
                              fontWeight: FontWeight.w600)),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(
                            color: Colors.redAccent, width: 1.5),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _sectionCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFC39BD3).withOpacity(0.08),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }
}