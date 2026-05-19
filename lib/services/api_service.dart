import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/game_model.dart';

class ApiService {
  static const String _baseUrl = 'https://jsonfakery.com/games/paginated';

  static Future<List<GameModel>> getGames() async {
    try {
      final response = await http.get(Uri.parse(_baseUrl));

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);

        List gamesJson;
        if (decoded is Map && decoded.containsKey('data')) {
          gamesJson = decoded['data'];
        } else if (decoded is List) {
          gamesJson = decoded;
        } else {
          throw Exception('Format response tidak dikenal');
        }

        return gamesJson.map((json) => GameModel.fromJson(json)).toList();
      } else {
        throw Exception('Gagal fetch games: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}