import 'package:get/get.dart';
import 'package:hive/hive.dart';
import '../models/cart_game_model.dart';
import '../models/game_model.dart';

class CartController extends GetxController {
  late Box<CartGameModel> _cartBox;
  var cartItems = <CartGameModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    _cartBox = Hive.box<CartGameModel>('cart');
  }

  void loadCartForUser(String username) {
    final filtered = _cartBox.values
        .where((item) => item.username == username)
        .toList();
    cartItems.assignAll(filtered);
  }

  int getTotalQuantity() {
    return cartItems.fold(0, (sum, item) => sum + item.quantity);
  }

  Future<void> addToCart({
    required String username,
    required GameModel game,
    required int quantity,
  }) async {
    final matches = _cartBox.values
        .where((item) => item.username == username && item.gameId == game.id)
        .toList();

    if (matches.isNotEmpty) {
      matches.first.quantity += quantity;
      await matches.first.save();
    } else {
      await _cartBox.add(CartGameModel(
        username: username,
        gameId: game.id,
        gameName: game.name,
        gameImage: game.backgroundImage,
        gameReleased: game.released,
        gameRating: game.rating,
        quantity: quantity,
      ));
    }
    loadCartForUser(username);
  }

  Future<void> incrementQty(CartGameModel item, String username) async {
    item.quantity += 1;
    await item.save();
    loadCartForUser(username);
  }

  Future<void> decrementQty(CartGameModel item, String username) async {
    if (item.quantity > 1) {
      item.quantity -= 1;
      await item.save();
      loadCartForUser(username);
    } else {
      await item.delete();
      loadCartForUser(username);
    }
  }

  Future<void> removeFromCart(CartGameModel item, String username) async {
    await item.delete();
    loadCartForUser(username);
  }
}