import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../views/login_page.dart';
import '../views/main_page.dart';

class AuthController extends GetxController {
  static const String _validPassword = '232';
  static const String _keyIsLoggedIn = 'isLoggedIn';
  static const String _keyUsername = 'username';

  var username = ''.obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadUsername();
  }

  Future<void> loadUsername() async {
    final prefs = await SharedPreferences.getInstance();
    username.value = prefs.getString(_keyUsername) ?? '';
  }

  Future<void> login(String inputUsername, String inputPassword) async {
    if (inputUsername.trim().isEmpty) {
      Get.snackbar('Error', '',
          messageText: Text('Username tidak boleh kosong',
              style: GoogleFonts.poppins(color: Colors.black87)),
          titleText: Text('Error',
              style: GoogleFonts.poppins(
                  fontWeight: FontWeight.bold, color: Colors.black87)),
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: const Color(0xFFFFD1DC));
      return;
    }

    if (inputPassword.trim().isEmpty) {
      Get.snackbar('Error', '',
          messageText: Text('Password tidak boleh kosong',
              style: GoogleFonts.poppins(color: Colors.black87)),
          titleText: Text('Error',
              style: GoogleFonts.poppins(
                  fontWeight: FontWeight.bold, color: Colors.black87)),
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: const Color(0xFFFFD1DC));
      return;
    }

  
    if (inputUsername.trim().length < 5) {
      Get.snackbar('Error', '',
          messageText: Text('Username minimal 5 karakter',
              style: GoogleFonts.poppins(color: Colors.black87)),
          titleText: Text('Error',
              style: GoogleFonts.poppins(
                  fontWeight: FontWeight.bold, color: Colors.black87)),
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: const Color(0xFFFFD1DC));
      return;
    }


    if (inputPassword.trim() != _validPassword) {
      Get.snackbar('Login Gagal', '',
          messageText: Text('Password salah! (3 digit terakhir NIM)',
              style: GoogleFonts.poppins(color: Colors.black87)),
          titleText: Text('Login Gagal',
              style: GoogleFonts.poppins(
                  fontWeight: FontWeight.bold, color: Colors.black87)),
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: const Color(0xFFFFD1DC));
      return;
    }

    isLoading.value = true;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyIsLoggedIn, true);
    await prefs.setString(_keyUsername, inputUsername.trim());

    username.value = inputUsername.trim();
    isLoading.value = false;

    Get.offAll(() => const MainPage());
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyIsLoggedIn, false);
    await prefs.remove(_keyUsername);
    username.value = '';
    Get.offAll(() => const LoginPage());
  }

  Future<bool> checkLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyIsLoggedIn) ?? false;
  }
}