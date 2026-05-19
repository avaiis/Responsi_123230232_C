// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_game_model.dart';

class CartGameModelAdapter extends TypeAdapter<CartGameModel> {
  @override
  final int typeId = 0;

  @override
  CartGameModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return CartGameModel(
      username: fields[0] as String,
      gameId: fields[1] as String,     
      gameName: fields[2] as String,
      gameImage: fields[3] as String,
      gameReleased: fields[4] as String,
      gameRating: fields[5] as double,
      quantity: fields[6] as int,
    );
  }

  @override
  void write(BinaryWriter writer, CartGameModel obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.username)
      ..writeByte(1)
      ..write(obj.gameId)
      ..writeByte(2)
      ..write(obj.gameName)
      ..writeByte(3)
      ..write(obj.gameImage)
      ..writeByte(4)
      ..write(obj.gameReleased)
      ..writeByte(5)
      ..write(obj.gameRating)
      ..writeByte(6)
      ..write(obj.quantity);
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CartGameModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;

  @override
  int get hashCode => typeId.hashCode;
}