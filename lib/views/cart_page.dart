import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../controllers/auth_controller.dart';
import '../controllers/cart_controller.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  final _authController = Get.find<AuthController>();
  final _cartController = Get.find<CartController>();

  static const _purple = Color(0xFFC39BD3);
  static const _purpleLight = Color(0xFFE0C3FC);
  static const _bg = Color(0xFFFDFCFE);

  @override
  void initState() {
    super.initState();
    _cartController.loadCartForUser(_authController.username.value);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      appBar: AppBar(
        backgroundColor: _bg,
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: _purpleLight.withOpacity(0.3),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.arrow_back, color: Color(0xFF8E44AD)),
          ),
        ),
        title: Text('Keranjang',
            style: GoogleFonts.poppins(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: Colors.black87)),
        actions: [
          Obx(() => _cartController.cartItems.isEmpty
              ? const SizedBox()
              : Container(
                  margin: const EdgeInsets.only(right: 16),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: _purpleLight.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'Total: ${_cartController.getTotalQuantity()} item',
                    style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF8E44AD)),
                  ),
                )),
        ],
      ),
      body: Obx(() {
        if (_cartController.cartItems.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: _purpleLight.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.shopping_cart_outlined,
                      size: 48, color: _purple),
                ),
                const SizedBox(height: 20),
                Text('Keranjang masih kosong',
                    style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black54)),
                const SizedBox(height: 8),
                Text('Tambahkan game ke keranjang!',
                    style: GoogleFonts.poppins(
                        fontSize: 13, color: Colors.black38)),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () => Get.back(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _purple,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 28, vertical: 14),
                  ),
                  child: Text('Jelajahi Game',
                      style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
                ),
              ],
            ),
          );
        }

        return Column(
          children: [
            Container(
              margin: const EdgeInsets.fromLTRB(16, 12, 16, 4),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: _purpleLight.withOpacity(0.2),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Total Item di Keranjang',
                      style: GoogleFonts.poppins(
                          fontSize: 13, color: Colors.black54)),
                  Obx(() => Text(
                        '${_cartController.getTotalQuantity()} item',
                        style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF8E44AD)),
                      )),
                ],
              ),
            ),

            // List cart
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                itemCount: _cartController.cartItems.length,
                itemBuilder: (context, index) {
                  final item = _cartController.cartItems[index];
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: _purple.withOpacity(0.07),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        children: [
                          // Thumbnail
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: item.gameImage.isNotEmpty
                                ? Image.network(
                                    item.gameImage,
                                    width: 72,
                                    height: 72,
                                    fit: BoxFit.cover,
                                    errorBuilder: (_, __, ___) => Container(
                                      width: 72,
                                      height: 72,
                                      color: _purpleLight.withOpacity(0.2),
                                      child: const Icon(Icons.sports_esports,
                                          color: _purple),
                                    ),
                                  )
                                : Container(
                                    width: 72,
                                    height: 72,
                                    color: _purpleLight.withOpacity(0.2),
                                    child: const Icon(Icons.sports_esports,
                                        color: _purple),
                                  ),
                          ),
                          const SizedBox(width: 12),

                          // Info game
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(item.gameName,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.poppins(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 13,
                                        color: Colors.black87)),
                                const SizedBox(height: 4),
                                Text('📅 ${item.gameReleased}',
                                    style: GoogleFonts.poppins(
                                        fontSize: 11, color: Colors.black45)),
                                Text('⭐ ${item.gameRating}',
                                    style: GoogleFonts.poppins(
                                        fontSize: 11, color: Colors.black45)),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),

                          Row(
                            children: [
                              // Tombol kurang qty (-)
                              // Kalau qty sudah 1 dan dikurangi → icon berubah jadi trash
                              GestureDetector(
                                onTap: () => _cartController.decrementQty(
                                    item, _authController.username.value),
                                child: Container(
                                  width: 30,
                                  height: 30,
                                  decoration: BoxDecoration(
                                    color: item.quantity == 1
                                        ? Colors.red.withOpacity(0.1)
                                        : _purpleLight.withOpacity(0.4),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Icon(
                                    item.quantity == 1
                                        ? Icons.delete_outline
                                        : Icons.remove,
                                    size: 16,
                                    color: item.quantity == 1
                                        ? Colors.redAccent
                                        : const Color(0xFF8E44AD),
                                  ),
                                ),
                              ),
                              const SizedBox(
                                  width:
                                      8), // Jarak horizontal antara tombol minus dan angka

                              // Angka qty
                              Text('${item.quantity}',
                                  style: GoogleFonts.poppins(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14)),

                              const SizedBox(
                                  width:
                                      8), // Jarak horizontal antara angka dan tombol plus

                              // Tombol tambah qty (+)
                              GestureDetector(
                                onTap: () => _cartController.incrementQty(
                                    item, _authController.username.value),
                                child: Container(
                                  width: 30,
                                  height: 30,
                                  decoration: BoxDecoration(
                                    color: _purpleLight.withOpacity(0.4),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: const Icon(Icons.add,
                                      size: 16, color: Color(0xFF8E44AD)),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        );
      }),
    );
  }
}
