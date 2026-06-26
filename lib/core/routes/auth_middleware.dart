import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../services/auth_service.dart';
import 'app_routes.dart';

class AuthMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    final authService = AuthService.to;

    // If not logged in, redirect to login (unless routing to splash/onboarding/auth flows)
    if (!authService.isLoggedIn.value) {
      if (route == AppRoutes.splash ||
          route == AppRoutes.onboardingOne ||
          route == AppRoutes.onboardingTwo ||
          route == AppRoutes.onboardingThree ||
          route == AppRoutes.getStarted ||
          route == AppRoutes.login ||
          route == AppRoutes.register ||
          route == AppRoutes.verifyEmail ||
          route == AppRoutes.otp ||
          route == AppRoutes.forgotPassword ||
          route == AppRoutes.resetPassword ||
          route == AppRoutes.success) {
        return null; // Let them pass
      }
      return const RouteSettings(name: AppRoutes.getStarted);
    }

    // If logged in, but has no business setup, force them to go through registration
    if (authService.currentUser.value != null && 
        authService.currentUser.value!.businessId == null) {
      if (route == AppRoutes.businessRegistration ||
          route == AppRoutes.businessCategory ||
          route == AppRoutes.subscription ||
          route == AppRoutes.setupComplete) {
        return null; // Let them complete setup
      }
      return const RouteSettings(name: AppRoutes.businessRegistration);
    }

    // If fully setup, don't let them go back to login/setup
    if (route == AppRoutes.login || 
        route == AppRoutes.register || 
        route == AppRoutes.getStarted ||
        route == AppRoutes.businessRegistration) {
      return const RouteSettings(name: AppRoutes.main);
    }

    return null;
  }
}
