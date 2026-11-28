import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:synentry_app/features/assessment/presentation/assessment_report_screen.dart';
import 'package:synentry_app/features/assessment/presentation/initial_assessment_screen.dart';
import 'package:synentry_app/features/community/presentation/community_screen.dart';
import 'package:synentry_app/features/community/presentation/story_view_screen.dart';

import 'package:synentry_app/features/home/presentation/home_screen.dart';
import 'package:synentry_app/features/journey/presentation/journey_screen.dart';
import 'package:synentry_app/features/profile/presentation/edit_profile_screen.dart';
import 'package:synentry_app/features/profile/presentation/profile_screen.dart';
import 'package:synentry_app/features/sessions/presentation/live_sessions_screen.dart';
import 'package:synentry_app/features/splash/presentation/onboarding_screen.dart';
import 'package:synentry_app/features/splash/presentation/otp_verification_screen.dart';
import 'package:synentry_app/features/splash/presentation/phone_login_screen.dart';
import 'package:synentry_app/features/splash/presentation/registration_screen.dart';
import 'package:synentry_app/features/pathway/pathway_screen.dart';
import 'package:synentry_app/features/pathway/payment_screen.dart';
import 'package:synentry_app/features/splash/presentation/splash_screen.dart';
import 'package:synentry_app/features/splash/presentation/welcome_screen.dart';
import 'package:synentry_app/features/toolkit/presentation/career_toolkit_screen.dart';

class AppRouter {
  AppRouter._();

  static const String splash = '/';
  static const String welcome = '/welcome';
  static const String phoneLogin = '/phone-login';
  static const String otpVerification = '/otp-verification';
  static const String registration = '/registration';
  static const String onboarding = '/onboarding';
  static const String home = '/home';
  static const String community = '/community';
  static const String profile = '/profile';
  static const String editProfile = '/edit-profile';
  static const String storyView = '/story-view';
  static const String liveSessions = '/live-sessions';
  static const String pathway = '/pathway';
  static const String confirmPay = '/payment';
  static const String journey = '/journey';
  static const String assessment = '/assessment';
  static const String assessmentReport = '/assessment-report';
  static const String careerToolkit = '/career-toolkit';

  static final GoRouter router = GoRouter(
    initialLocation: splash,
    routes: [
      GoRoute(
        path: splash,
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: welcome,
        name: 'welcome',
        pageBuilder: (context, state) {
          return CustomTransitionPage(
            key: state.pageKey,
            child: const WelcomeScreen(),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
                  return FadeTransition(opacity: animation, child: child);
                },
            transitionDuration: const Duration(milliseconds: 600),
          );
        },
      ),
      GoRoute(
        path: phoneLogin,
        name: 'phoneLogin',
        builder: (context, state) => const PhoneLoginScreen(),
      ),
      GoRoute(
        path: otpVerification,
        name: 'otpVerification',
        builder: (context, state) {
          final phoneNumber = state.extra as String?;
          return OtpVerificationScreen(phoneNumber: phoneNumber);
        },
      ),
      GoRoute(
        path: registration,
        name: 'registration',
        builder: (context, state) => const RegistrationScreen(),
      ),
      GoRoute(
        path: onboarding,
        name: 'onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: home,
        name: 'home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: community,
        name: 'community',
        builder: (context, state) => const CommunityScreen(),
      ),
      GoRoute(
        path: storyView,
        name: 'storyView',
        builder: (context, state) {
          final index = state.extra as int?;
          return StoryViewScreen(initialIndex: index ?? 0);
        },
      ),
      GoRoute(
        path: profile,
        name: 'profile',
        builder: (context, state) => const ProfileScreen(),
      ),
      GoRoute(
        path: editProfile,
        name: 'editProfile',
        builder: (context, state) => const EditProfileScreen(),
      ),
      GoRoute(
        path: liveSessions,
        name: 'liveSessions',
        builder: (context, state) => const LiveSessionsScreen(),
      ),
      GoRoute(
        path: pathway,
        name: 'pathway',
        builder: (context, state) => const ChoosePathwayScreen(),
      ),
      GoRoute(
        path: confirmPay,
        name: 'payment',
        builder: (context, state) => const MembershipPaymentScreen(),
      ),
      GoRoute(
        path: journey,
        name: 'journey',
        builder: (context, state) {
          final category = state.extra as String?;
          return JourneyScreen(
            categoryTitle: category ?? 'Career & Employment',
          );
        },
      ),
      GoRoute(
        path: assessment,
        name: 'assessment',
        builder: (context, state) => const InitialAssessmentScreen(),
      ),
      GoRoute(
        path: assessmentReport,
        name: 'assessmentReport',
        builder: (context, state) => const AssessmentReportScreen(),
      ),
      GoRoute(
        path: careerToolkit,
        name: 'careerToolkit',
        builder: (context, state) => const CareerToolkitScreen(),
      ),
    ],
  );
}
