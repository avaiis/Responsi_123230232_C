import 'package:get/get.dart';
import '../models/game_model.dart';
import '../services/api_service.dart';

class GameController extends GetxController {
  var games = <GameModel>[].obs;
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchGames();
  }

  Future<void> fetchGames() async {
    isLoading.value = true;
    errorMessage.value = '';
    try {
      final result = await ApiService.getGames();
      games.assignAll(result);
    } catch (e) {
      errorMessage.value = 'Gagal memuat data: $e';
    } finally {
      isLoading.value = false;
    }
  }
}