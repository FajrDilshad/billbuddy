import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/rounded_card.dart';
import '../auth/auth_controller.dart';

class ForgotView extends StatelessWidget {
  const ForgotView({Key? key}) : super(key: key);
  @override Widget build(BuildContext context) {
    final AuthController c = Get.find();
    final email = TextEditingController();
    return Scaffold(
      backgroundColor: AppTheme.purple,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            children: [
              const SizedBox(height:30),
              Align(alignment: Alignment.centerLeft, child: Text("Reset Password", style: TextStyle(fontSize:22, fontWeight: FontWeight.bold))),
              const SizedBox(height:12),
              RoundedCard(child: Column(
                children: [
                  TextField(controller: email, decoration: const InputDecoration(hintText: "Your Email")),
                  const SizedBox(height:12),
                  ElevatedButton(onPressed: ()=>c.sendPasswordReset(email.text.trim()), child: const Text("Send reset link")),
                ],
              )),
            ],
          ),
        ),
      ),
    );
  }
}
