import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../core/home/home_view.dart';
import '../../core/routes/app_routes.dart';

class AuthController extends GetxController {
  var isLoading = false.obs;

  // Demo in-memory user (for quick demo)
  final RxnString _userEmail = RxnString();
  String? get userEmail => _userEmail.value;

  void login({required String email, required String password}) async {
    try {
      isLoading.value = true;
      await Future.delayed(const Duration(seconds: 1));
      // TODO: replace with real auth
      if (email.contains('@')) {
        _userEmail.value = email;
        Get.back(); // close any dialog
        Get.snackbar("Success", "Logged in", backgroundColor: AppTheme.peach, colorText: Colors.black);
        Get.offAllNamed(Routes.HOME);
      } else {
        Get.snackbar("Error", "Invalid email", backgroundColor: Colors.white12, colorText: Colors.white);
      }
    } finally {
      isLoading.value = false;
    }
  }

  void signup({required String email, required String password}) async {
    try {
      isLoading.value = true;
      await Future.delayed(const Duration(seconds: 1));
      _userEmail.value = email;
      Get.snackbar("Success", "Account created", backgroundColor: AppTheme.peach, colorText: Colors.black);
      // After signup, navigate to email verification (demo)
      Get.offAllNamed(Routes.EMAIL_VERIFY);
    } finally {
      isLoading.value = false;
    }
  }

  void sendPasswordReset(String email) async {
    await Future.delayed(const Duration(seconds: 1));
    Get.snackbar("Reset Sent", "Check your email", backgroundColor: AppTheme.peach, colorText: Colors.black);
    Get.back();
  }

  void logout() {
    _userEmail.value = null;
    Get.offAllNamed(Routes.LOGIN);
    Get.snackbar("Logged out", "See you!", backgroundColor: AppTheme.peach, colorText: Colors.black);
  }

  void changePassword(String current, String newPass) async {
    await Future.delayed(const Duration(seconds: 1));
    Get.snackbar("Success", "Password changed", backgroundColor: AppTheme.peach, colorText: Colors.black);
    Get.back();
  }
}
