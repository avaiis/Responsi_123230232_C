import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controllers/auth_controller.dart';
import '../controllers/game_controller.dart';
import '../models/game_model.dart';
import 'cart_page.dart';
import 'detail_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthController>();
    final gameController = Get.find<GameController>();

    return Scaffold(
      backgroundColor: const Color(0xFFFDFCFE),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              color: const Color(0xFFE0C3FC),
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Game Store 🎮',
                            style: GoogleFonts.poppins(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87)),
                        // Greetings
                        Obx(() => Text(
                              'Halo, ${authController.username.value}! 👋',
                              style: GoogleFonts.poppins(
                                  fontSize: 12, color: Colors.black54),
                            )),
                      ],
                    ),
                  ),
                  // Icon cart
                  GestureDetector(
                    onTap: () => Get.to(() => const CartPage()),
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.5),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(Icons.shopping_cart_outlined,
                          color: Colors.black87, size: 22),
                    ),
                  ),
                ],
              ),
            ),

            // Grid
            Expanded(
              child: Obx(() {
                if (gameController.isLoading.value) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const CircularProgressIndicator(
                            color: Color(0xFFC39BD3)),
                        const SizedBox(height: 16),
                        Text('Memuat game...',
                            style: GoogleFonts.poppins(
                                color: Colors.black45, fontSize: 13)),
                      ],
                    ),
                  );
                }

                if (gameController.errorMessage.value.isNotEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.wifi_off_outlined,
                            size: 48, color: Colors.grey),
                        const SizedBox(height: 12),
                        Text(gameController.errorMessage.value,
                            style: GoogleFonts.poppins(color: Colors.grey),
                            textAlign: TextAlign.center),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () => gameController.fetchGames(),
                          style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFE0C3FC),
                              foregroundColor: Colors.white),
                          child: Text('Coba Lagi',
                              style: GoogleFonts.poppins()),
                        ),
                      ],
                    ),
                  );
                }

                return RefreshIndicator(
                  color: const Color(0xFFE0C3FC),
                  onRefresh: () => gameController.fetchGames(),
                  child: GridView.builder(
                    padding: const EdgeInsets.all(14),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 0.72,
                    ),
                    itemCount: gameController.games.length,
                    itemBuilder: (context, index) {
                      final game = gameController.games[index];
                      return _GameCard(game: game);
                    },
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}

class _GameCard extends StatelessWidget {
  final GameModel game;
  const _GameCard({required this.game});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Get.to(() => DetailPage(game: game)),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gambar game
            Expanded(
              flex: 5,
              child: ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(20)),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    game.backgroundImage.isNotEmpty
                        ? Image.network(
                            game.backgroundImage,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              color: const Color(0xFFE0C3FC).withOpacity(0.3),
                              child: const Icon(Icons.sports_esports,
                                  color: Colors.white54, size: 40),
                            ),
                          )
                        : Container(
                            color: const Color(0xFFE0C3FC).withOpacity(0.3),
                            child: const Icon(Icons.sports_esports,
                                color: Colors.white54, size: 40),
                          ),
                    // Badge rating
                    Positioned(
                      top: 8, right: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 3),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.92),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.star,
                                size: 10, color: Colors.orangeAccent),
                            const SizedBox(width: 2),
                            Text('${game.rating}',
                                style: GoogleFonts.poppins(
                                    fontSize: 9,
                                    fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Info game: id, name, released, rating
            Expanded(
              flex: 3,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(game.name,
                        style: GoogleFonts.poppins(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                            height: 1.3),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('📅 ${game.released}',
                            style: GoogleFonts.poppins(
                                fontSize: 10, color: Colors.black45)),
                        Text('#${game.id}',
                            style: GoogleFonts.poppins(
                                fontSize: 10, color: Colors.black38)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}