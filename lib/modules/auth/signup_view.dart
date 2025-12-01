import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/rounded_button.dart';
import '../../core/widgets/rounded_card.dart';
import '../auth/auth_controller.dart';

class SignupView extends StatelessWidget {
  const SignupView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    final AuthController c = Get.find();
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
              Align(alignment: Alignment.centerLeft, child: Text("Create account", style: TextStyle(fontSize:22, fontWeight: FontWeight.bold))),
              const SizedBox(height:20),
              RoundedCard(child: Column(
                children: [
                  TextField(controller: email, decoration: const InputDecoration(hintText: "Email")),
                  const SizedBox(height:12),
                  TextField(controller: pass, obscureText: true, decoration: const InputDecoration(hintText: "Password")),
                  const SizedBox(height:12),
                  Obx(()=>c.isLoading.value ? CircularProgressIndicator() : RoundedButton(text: "Sign up", onTap: ()=>c.signup(email: email.text.trim(), password: pass.text.trim()))),
                ],
              )),
            ],
          ),
        ),
      ),
    );
  }
}
