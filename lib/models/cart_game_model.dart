import 'package:hive/hive.dart';

part 'cart_game_model.g.dart';

@HiveType(typeId: 0)
class CartGameModel extends HiveObject {
  @HiveField(0)
  late String username;

  @HiveField(1)
  late String gameId; 

  @HiveField(2)
  late String gameName;

  @HiveField(3)
  late String gameImage;

  @HiveField(4)
  late String gameReleased;

  @HiveField(5)
  late double gameRating;

  @HiveField(6)
  late int quantity;

  CartGameModel({
    required this.username,
    required this.gameId,
    required this.gameName,
    required this.gameImage,
    required this.gameReleased,
    required this.gameRating,
    required this.quantity,
  });
}