import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/avatar_widget.dart';
import '../../core/widgets/rounded_card.dart';
import '../../modules/auth/auth_controller.dart';
import '../../core/routes/app_routes.dart';

class HomeView extends StatelessWidget {
  const HomeView({Key? key}) : super(key: key);
  @override Widget build(BuildContext context) {
    final AuthController c = Get.find();
    return Scaffold(
      backgroundColor: AppTheme.purple,
      appBar: AppBar(
        backgroundColor: AppTheme.purple,
        elevation: 0,
        title: const Text("BillBuddy"),
        actions: [
          IconButton(onPressed: ()=>Get.toNamed(Routes.SPLIT), icon: const Icon(Icons.add_circle_outline)),
          IconButton(onPressed: ()=>c.logout(), icon: const Icon(Icons.logout)),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            RoundedCard(child: Row(
              children: const [
                AvatarCircle(name: "You", size: 60),
                SizedBox(width:12),
                Expanded(child: Text("Your previous split: ₹675.86", style: TextStyle(color: Colors.black))),
              ],
            )),
            const SizedBox(height:16),
            Expanded(child: ListView(
              children: [
                RoundedCard(child: ListTile(
                  leading: const AvatarCircle(name: "Tony"),
                  title: const Text("Team Dinner"),
                  subtitle: const Text("Split — 3 people"),
                  trailing: ElevatedButton(onPressed: ()=>Get.toNamed(Routes.SPLIT), child: const Text("Split Now")),
                )),
                const SizedBox(height:12),
                RoundedCard(child: ListTile(
                  leading: const AvatarCircle(name: "Kiya"),
                  title: const Text("Rent"),
                  subtitle: const Text("Monthly"),
                  trailing: ElevatedButton(onPressed: ()=>Get.toNamed(Routes.SPLIT), child: const Text("View")),
                )),
              ],
            )),
          ],
        ),
      ),
    );
  }
}
