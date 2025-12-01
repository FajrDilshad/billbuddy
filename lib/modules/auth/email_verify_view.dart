import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/rounded_card.dart';
import '../auth/auth_controller.dart';
import '../../core/routes/app_routes.dart';

class EmailVerifyView extends StatelessWidget {
  const EmailVerifyView({Key? key}) : super(key: key);

  @override Widget build(BuildContext context) {
    final AuthController c = Get.find();
    return Scaffold(
      backgroundColor: AppTheme.purple,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            children: [
              const SizedBox(height:30),
              Align(alignment: Alignment.centerLeft, child: Text("Verify Email", style: TextStyle(fontSize:22, fontWeight: FontWeight.bold))),
              const SizedBox(height:12),
              RoundedCard(child: Column(
                children: [
                  Text("We sent a verification link to your email. Open it and tap verify.", style: TextStyle(color: AppTheme.purple)),
                  const SizedBox(height:12),
                  ElevatedButton(onPressed: ()=>Get.offAllNamed(Routes.HOME), child: const Text("I verified")),
                  TextButton(onPressed: ()=>Get.offAllNamed(Routes.LOGIN), child: const Text("Skip for now")),
                ],
              )),
            ],
          ),
        ),
      ),
    );
  }
}
