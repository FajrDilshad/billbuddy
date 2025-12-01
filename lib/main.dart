import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'core/routes/app_routes.dart';
import 'core/theme/app_theme.dart';
import 'core/routes/app_pages.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // if using firebase: await Firebase.initializeApp();
  runApp(const BillBuddyApp());
}

class BillBuddyApp extends StatelessWidget {
  const BillBuddyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'BillBuddy',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      initialRoute: Routes.SPLASH1,
      getPages: AppPages.pages,
    );
  }
}
