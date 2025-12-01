import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/rounded_card.dart';
import '../auth/auth_controller.dart';

class ChangePasswordView extends StatelessWidget {
  const ChangePasswordView({Key? key}) : super(key: key);
  @override Widget build(BuildContext context) {
    final AuthController c = Get.find();
    final current = TextEditingController();
    final fresh = TextEditingController();
    return Scaffold(
      backgroundColor: AppTheme.purple,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            children: [
              const SizedBox(height:30),
              Align(alignment: Alignment.centerLeft, child: Text("Change Password", style: TextStyle(fontSize:22, fontWeight: FontWeight.bold))),
              const SizedBox(height:12),
              RoundedCard(child: Column(
                children: [
                  TextField(controller: current, obscureText: true, decoration: const InputDecoration(hintText: "Current password")),
                  const SizedBox(height:12),
                  TextField(controller: fresh, obscureText: true, decoration: const InputDecoration(hintText: "New password")),
                  const SizedBox(height:12),
                  ElevatedButton(onPressed: ()=>c.changePassword(current.text, fresh.text), child: const Text("Change")),
                ],
              )),
            ],
          ),
        ),
      ),
    );
  }
}
