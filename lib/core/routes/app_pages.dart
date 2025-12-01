import 'package:get/get.dart';
import '../../modules/splash/splash_views.dart';
import '../../modules/onboarding/onboarding_view.dart';
import '../../modules/auth/login_view.dart';
import '../../modules/auth/signup_view.dart';
import '../../modules/auth/forgot_view.dart';
import '../../modules/auth/change_password_view.dart';
import '../../modules/auth/email_verify_view.dart';
import '../home/home_view.dart';
import '../../core/split/split_view.dart';

import '../home/home_view.dart';
import '../split/split_view.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(name: Routes.SPLASH1, page: () => const Splash1()),
    GetPage(name: Routes.SPLASH2, page: () => const Splash2()),
    GetPage(name: Routes.SPLASH3, page: () => const Splash3()),
    GetPage(name: Routes.SPLASH4, page: () => const Splash4()),
    GetPage(name: Routes.SPLASH5, page: () => const Splash5()),
    GetPage(name: Routes.ONBOARDING, page: () => const OnboardingView()),
    GetPage(name: Routes.LOGIN, page: () => const LoginView()),
    GetPage(name: Routes.SIGNUP, page: () => const SignupView()),
    GetPage(name: Routes.FORGOT, page: () => const ForgotView()),
    GetPage(name: Routes.CHANGE_PASSWORD, page: () => const ChangePasswordView()),
    GetPage(name: Routes.EMAIL_VERIFY, page: () => const EmailVerifyView()),
    GetPage(name: Routes.HOME, page: () => const HomeView()),
    GetPage(name: Routes.SPLIT, page: () => const SplitView()),
  ];
}
