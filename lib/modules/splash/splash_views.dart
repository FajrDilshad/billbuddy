import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/theme/app_theme.dart';
import '../../core/routes/app_routes.dart';
import '../../core/widgets/rounded_card.dart';

class SplashBase extends StatelessWidget {
  final String title;
  final String subtitle;
  final String routeTo;
  const SplashBase({required this.title, required this.subtitle, required this.routeTo, Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.purple,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal:18.0, vertical:30),
          child: Column(
            children: [
              Align(alignment: Alignment.topLeft, child: Icon(Icons.menu, color: AppTheme.peach)),
              const SizedBox(height: 40),
              RoundedCard(
                child: Column(
                  children: [
                    Icon(Icons.account_balance_wallet, size: 80, color: AppTheme.lightPurple),
                    const SizedBox(height: 12),
                    Text(title, style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: AppTheme.purple)),
                    const SizedBox(height: 8),
                    Text(subtitle, style: TextStyle(color: AppTheme.purple)),
                  ],
                ),
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: () => Get.toNamed(routeTo),
                child: const Text("Next"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.peach,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical:14, horizontal:28),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class Splash1 extends StatelessWidget { const Splash1({Key? key}) : super(key: key);
@override Widget build(BuildContext context) => SplashBase(
  title: "BillBuddy",
  subtitle: "Smart, simple bill splitting",
  routeTo: Routes.SPLASH2,
);
}

class Splash2 extends StatelessWidget { const Splash2({Key? key}) : super(key: key);
@override Widget build(BuildContext context) => SplashBase(
  title: "Track expenses together",
  subtitle: "Invite friends and split smoothly",
  routeTo: Routes.SPLASH3,
);
}

class Splash3 extends StatelessWidget { const Splash3({Key? key}) : super(key: key);
@override Widget build(BuildContext context) => SplashBase(
  title: "Automatic splitting",
  subtitle: "Split by items or equal share",
  routeTo: Routes.SPLASH4,
);
}

class Splash4 extends StatelessWidget { const Splash4({Key? key}) : super(key: key);
@override Widget build(BuildContext context) => SplashBase(
  title: "Safe & fast",
  subtitle: "Secure data and quick setup",
  routeTo: Routes.SPLASH5,
);
}

class Splash5 extends StatelessWidget { const Splash5({Key? key}) : super(key: key);
@override Widget build(BuildContext context) => SplashBase(
  title: "Ready to start",
  subtitle: "Let's setup your BillBuddy",
  routeTo: Routes.ONBOARDING,
);
}
