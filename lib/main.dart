import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:quiz/modules/profile_creation/bindings/profile_binding.dart';
import 'package:quiz/modules/profile_creation/views/profile_view.dart';
import 'package:quiz/modules/quiz_feature/views/quiz_view.dart';
import 'package:quiz/modules/home/views/home_view.dart';
import 'package:quiz/modules/home/controllers/home_controller.dart';
import 'modules/onboarding/views/splash_screen.dart';
import 'modules/onboarding/views/onboarding_screen.dart';
import 'modules/login/views/login_view.dart';
import 'modules/login/bindings/login_binding.dart';
import 'modules/signup/views/signup_view.dart';
import 'modules/signup/bindings/signup_binding.dart';
import 'package:quiz/modules/account/views/account_view.dart';

// Import Navigation Controller
import 'package:quiz/modules/navigationbar/controllers/controllers/navigation_controller.dart';

import 'package:quiz/modules/live_quiz/views/quiz_detail_view.dart';
import 'modules/otpverification/views/otp_verification_view.dart';
import 'modules/otpverification/bindings/otp_verification_binding.dart';
import 'modules/forgotpassword/views/forgot_password_view.dart';
import 'modules/forgotpassword/bindings/forgot_password_binding.dart';
import 'package:quiz/modules/upcoming_quiz/views/upcoming_quiz_view.dart';
import 'package:quiz/modules/quiz_report/views/quiz_report_view.dart';
import 'package:quiz/modules/rewards/views/rewards_view.dart';

// --- ADDED MY QUIZZES IMPORTS ---
import 'package:quiz/modules/my_quizzes/views/my_quizzes_view.dart';
import 'package:quiz/modules/my_quizzes/controllers/my_quizzes_controller.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      initialRoute: '/splash',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      // --- GLOBAL BINDING ---
      initialBinding: BindingsBuilder(() {
        Get.put(NavigationController(), permanent: true);
      }),
      // ----------------------
      getPages: [
        GetPage(name: '/splash', page: () => SplashScreen()),
        GetPage(name: '/onboarding', page: () => OnboardingScreen()),

        // LOGIN
        GetPage(
          name: '/login',
          page: () => const LoginView(),
          binding: LoginBinding(),
        ),

        // SIGNUP
        GetPage(
          name: '/signup',
          page: () => const SignUpView(),
          binding: SignUpBinding(),
        ),

        // OTP
        GetPage(
          name: '/otp',
          page: () => const OtpVerificationView(),
          binding: OtpVerificationBinding(),
        ),

        // FORGOT
        GetPage(
          name: '/forgot',
          page: () => const ForgotPasswordView(),
          binding: ForgotPasswordBinding(),
        ),

        // PROFILE
        GetPage(
          name: '/profile',
          page: () => const ProfileView(),
          binding: ProfileBinding(),
        ),

        // QUIZ VIEW
        GetPage(
          name: '/quizview',
          page: () => const QuizView(),
        ),

        // HOME
        GetPage(
          name: '/home',
          page: () => const HomeView(),
          binding: BindingsBuilder(() {
            Get.put(HomeController());
          }),
        ),

        GetPage(
          name: '/quizdetail',
          page: () => const QuizDetailView(),
        ),

        GetPage(
          name: '/upcomingquiz',
          page: () => const UpcomingQuizView(),
        ),

        // QUIZ REPORT
        GetPage(
          name: '/quizreport',
          page: () => const QuizReportView(),
        ),

        // REWARDS
        GetPage(
          name: '/rewards',
          page: () => const RewardsView(),
        ),

        // ACCOUNT
        GetPage(
          name: '/account',
          page: () => const AccountView(),
        ),

        // --- ADDED MY QUIZZES ROUTE ---
        GetPage(
          name: '/myquizzes',
          page: () => const MyQuizzesView(),
          binding: BindingsBuilder(() {
            Get.lazyPut(() => MyQuizzesController());
          }),
        ),
      ],
    );
  }
}
