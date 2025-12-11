import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:quiz/profile_creation/profile_binding.dart';
import 'package:quiz/profile_creation/profile_view.dart';

import 'package:quiz/home/home_view.dart';
import 'package:quiz/home/home_controller.dart';

import 'onboarding/splash_screen.dart';
import 'onboarding/onboarding_screen.dart';

import 'login/login_view.dart';
import 'login/login_binding.dart';

import 'signup/signup_view.dart';
import 'signup/signup_binding.dart';

import 'otpverification/otp_verification_view.dart';
import 'otpverification/otp_verification_binding.dart';

import 'forgotpassword/forgot_password_view.dart';
import 'forgotpassword/forgot_password_binding.dart';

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

        // ⭐ HOME ROUTE (NEW)
        GetPage(
          name: '/home',
          page: () => const HomeView(),
          binding: BindingsBuilder(() {
            Get.put(HomeController());
          }),
        ),
      ],
    );
  }
}
