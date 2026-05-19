import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controllers/auth_controller.dart';
import '../controllers/cart_controller.dart';
import '../models/game_model.dart';

class DetailPage extends StatefulWidget {
  final GameModel game;
  const DetailPage({super.key, required this.game});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  // Counter qty, gaboleh < 1
  int _quantity = 1;
  final _authController = Get.find<AuthController>();
  final _cartController = Get.find<CartController>();

  void _increment() => setState(() => _quantity++);
  void _decrement() {
    if (_quantity > 1) setState(() => _quantity--);
  }

  @override
  Widget build(BuildContext context) {
    final game = widget.game;

    return Scaffold(
      backgroundColor: const Color(0xFFFDFCFE),
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundColor: Colors.white.withOpacity(0.9),
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.black87),
              onPressed: () => Get.back(),
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                game.backgroundImage.isNotEmpty
                    ? Image.network(
                        game.backgroundImage,
                        width: double.infinity,
                        height: 320,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          height: 320,
                          color: const Color(0xFFE0C3FC).withOpacity(0.3),
                          child: const Icon(Icons.sports_esports,
                              size: 80, color: Colors.white54),
                        ),
                      )
                    : Container(
                        height: 320,
                        color: const Color(0xFFE0C3FC).withOpacity(0.3),
                        child: const Icon(Icons.sports_esports,
                            size: 80, color: Colors.white54),
                      ),
                Container(
                  height: 320,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        const Color(0xFFFDFCFE).withOpacity(0.8),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Id badge
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE0C3FC).withOpacity(0.4),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text('ID: ${game.id}',
                        style: GoogleFonts.poppins(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF8E44AD))),
                  ),
                  const SizedBox(height: 10),

                  // Nama game
                  Text(game.name,
                      style: GoogleFonts.poppins(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87)),
                  const SizedBox(height: 16),

                  // grid
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                          color: const Color(0xFFE0C3FC).withOpacity(0.4)),
                    ),
                    child: Column(
                      children: [
                        _infoRow(Icons.calendar_today_outlined,
                            'Released', game.released),
                        const Divider(height: 16),
                        _infoRow(Icons.star_outline_rounded,
                            'Rating', '${game.rating}'),
                        const Divider(height: 16),
                        _infoRow(Icons.people_outline_rounded,
                            'Ratings Count', '${game.ratingsCount}'),
                        const Divider(height: 16),
                        _infoRow(Icons.rate_review_outlined,
                            'Reviews Count', '${game.reviewsCount}'),
                        const Divider(height: 16),
                        _infoRow(Icons.update_rounded,
                            'Updated At', game.updatedAt),
                      ],
                    ),
                  ),
                  const SizedBox(height: 120),
                ],
              ),
            ),
          ],
        ),
      ),

      // Bottom bar: qty counter + add to cart
      bottomSheet: Container(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 20,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: Row(
          children: [
            // Counter qty, gbaoleh < 1
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFFF5F5F5),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  IconButton(
                    onPressed: _decrement,
                    icon: Icon(
                      _quantity == 1
                          ? Icons.remove
                          : Icons.remove,
                      size: 18,
                      color: _quantity == 1
                          ? Colors.black26
                          : Colors.black87,
                    ),
                  ),
                  Text('$_quantity',
                      style: GoogleFonts.poppins(
                          fontWeight: FontWeight.bold, fontSize: 16)),
                  IconButton(
                    onPressed: _increment,
                    icon: const Icon(Icons.add, size: 18),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),

            // Tombol add to cart
            Expanded(
              child: SizedBox(
                height: 54,
                child: ElevatedButton(
                  onPressed: () async {
                    await _cartController.addToCart(
                      username: _authController.username.value,
                      game: game,
                      quantity: _quantity,
                    );
                    Get.back();
                    Get.snackbar(
                      '🛒 Ditambahkan!',
                      '${game.name} masuk ke cart',
                      snackPosition: SnackPosition.TOP,
                      backgroundColor:
                          const Color(0xFFE0C3FC).withOpacity(0.95),
                      colorText: Colors.black87,
                      duration: const Duration(seconds: 2),
                      margin: const EdgeInsets.all(12),
                      borderRadius: 16,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFC39BD3),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.add_shopping_cart_rounded, size: 18),
                      const SizedBox(width: 8),
                      Text('Add to Cart',
                          style: GoogleFonts.poppins(
                              fontSize: 15, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 16, color: const Color(0xFFC39BD3)),
        const SizedBox(width: 10),
        Text('$label: ',
            style: GoogleFonts.poppins(fontSize: 13, color: Colors.black45)),
        Expanded(
          child: Text(value,
              style: GoogleFonts.poppins(
                  fontSize: 13, fontWeight: FontWeight.w600,
                  color: Colors.black87),
              overflow: TextOverflow.ellipsis),
        ),
      ],
    );
  }
}