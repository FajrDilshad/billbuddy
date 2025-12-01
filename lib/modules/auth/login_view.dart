import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/rounded_button.dart';
import '../../core/widgets/rounded_card.dart';
import '../auth/auth_controller.dart';
import '../../core/routes/app_routes.dart';

class LoginView extends StatelessWidget {
  const LoginView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final AuthController c = Get.put(AuthController());
    final email = TextEditingController();
    final pass = TextEditingController();

    return Scaffold(
      backgroundColor: AppTheme.purple,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal:18.0),
          child: Column(
            children: [
              const SizedBox(height:30),
              Align(alignment: Alignment.centerLeft, child: Text("BillBuddy", style: TextStyle(fontSize:28, fontWeight: FontWeight.bold))),
              const SizedBox(height:20),
              RoundedCard(
                child: Column(
                  children: [
                    TextField(controller: email, decoration: const InputDecoration(hintText: "Email")),
                    const SizedBox(height:12),
                    TextField(controller: pass, obscureText: true, decoration: const InputDecoration(hintText: "Password")),
                    const SizedBox(height:12),
                    Align(alignment: Alignment.centerRight, child: TextButton(onPressed: ()=>Get.toNamed(Routes.FORGOT), child: const Text("Forgot?"))),
                    const SizedBox(height:6),
                    Obx(()=>c.isLoading.value ? CircularProgressIndicator() : RoundedButton(text: "Login", onTap: ()=>c.login(email: email.text.trim(), password: pass.text.trim()))),
                    const SizedBox(height:8),
                    OutlinedButton(
                      onPressed: ()=>Get.toNamed(Routes.SIGNUP),
                      child: const Text("Create account", style: TextStyle(color: Colors.white)),
                      style: OutlinedButton.styleFrom(side: BorderSide(color: Colors.white12), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
