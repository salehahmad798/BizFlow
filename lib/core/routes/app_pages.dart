import 'package:bizflow/modules/inventory/add_product_controller.dart';
import 'package:bizflow/modules/inventory/add_product_view.dart';
import 'package:get/get.dart';
import 'app_routes.dart';
import 'auth_middleware.dart';

// Splash Screen imports
import '../../modules/splash/splash_binding.dart';
import '../../modules/splash/splash_view.dart';

// Onboarding imports
import '../../modules/onboarding/onboarding_binding.dart';
import '../../modules/onboarding/onboarding_one_view.dart';
import '../../modules/onboarding/onboarding_two_view.dart';
import '../../modules/onboarding/onboarding_three_view.dart';

// Auth Screen imports
import '../../modules/auth/get_started/get_started_binding.dart';
import '../../modules/auth/get_started/get_started_view.dart';
import '../../modules/auth/login/login_binding.dart';
import '../../modules/auth/login/login_view.dart';
import '../../modules/auth/register/register_binding.dart';
import '../../modules/auth/register/register_view.dart';
import '../../modules/auth/verify_email/verify_email_binding.dart';
import '../../modules/auth/verify_email/verify_email_view.dart';
import '../../modules/auth/otp/otp_binding.dart';
import '../../modules/auth/otp/otp_view.dart';
import '../../modules/auth/forgot_password/forgot_password_binding.dart';
import '../../modules/auth/forgot_password/forgot_password_view.dart';
import '../../modules/auth/reset_password/reset_password_binding.dart';
import '../../modules/auth/reset_password/reset_password_view.dart';
import '../../modules/auth/success/success_binding.dart';
import '../../modules/auth/success/success_view.dart';

// Business Setup imports
import '../../modules/business_setup/registration/business_registration_binding.dart';
import '../../modules/business_setup/registration/business_registration_view.dart';
import '../../modules/business_setup/category/business_category_binding.dart';
import '../../modules/business_setup/category/business_category_view.dart';
import '../../modules/business_setup/subscription/subscription_binding.dart';
import '../../modules/business_setup/subscription/subscription_view.dart';
import '../../modules/business_setup/setup_complete/setup_complete_binding.dart';
import '../../modules/business_setup/setup_complete/setup_complete_view.dart';

// Main App imports
import '../../modules/main/main_binding.dart';
import '../../modules/main/main_view.dart';
import '../../modules/dashboard/dashboard_binding.dart';
import '../../modules/inventory/inventory_binding.dart';
import '../../modules/sales/sales_binding.dart';
import '../../modules/reports/reports_binding.dart';
import '../../modules/more/more_binding.dart';

class AppPages {
  static const initial = AppRoutes.splash;

  static final routes = [
    // Splash
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),
    
    // Onboarding
    GetPage(
      name: AppRoutes.onboardingOne,
      page: () => const OnboardingOneView(),
      binding: OnboardingBinding(),
    ),
    GetPage(
      name: AppRoutes.onboardingTwo,
      page: () => const OnboardingTwoView(),
      binding: OnboardingBinding(),
    ),
    GetPage(
      name: AppRoutes.onboardingThree,
      page: () => const OnboardingThreeView(),
      binding: OnboardingBinding(),
    ),
    
    // Auth Flow
    GetPage(
      name: AppRoutes.getStarted,
      page: () => const GetStartedView(),
      binding: GetStartedBinding(),
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginView(),
      binding: LoginBinding(),
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: AppRoutes.register,
      page: () => const RegisterView(),
      binding: RegisterBinding(),
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: AppRoutes.verifyEmail,
      page: () => const VerifyEmailView(),
      binding: VerifyEmailBinding(),
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: AppRoutes.otp,
      page: () => const OtpView(),
      binding: OtpBinding(),
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: AppRoutes.forgotPassword,
      page: () => const ForgotPasswordView(),
      binding: ForgotPasswordBinding(),
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: AppRoutes.resetPassword,
      page: () => const ResetPasswordView(),
      binding: ResetPasswordBinding(),
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: AppRoutes.success,
      page: () => const SuccessView(),
      binding: SuccessBinding(),
      middlewares: [AuthMiddleware()],
    ),
    
    // Business Setup Flow
    GetPage(
      name: AppRoutes.businessRegistration,
      page: () => const BusinessRegistrationView(),
      binding: BusinessRegistrationBinding(),
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: AppRoutes.businessCategory,
      page: () => const BusinessCategoryView(),
      binding: BusinessCategoryBinding(),
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: AppRoutes.subscription,
      page: () => const SubscriptionView(),
      binding: SubscriptionBinding(),
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: AppRoutes.setupComplete,
      page: () => const SetupCompleteView(),
      binding: SetupCompleteBinding(),
      middlewares: [AuthMiddleware()],
    ),
    
    
    GetPage(
     name: AppRoutes.addProduct,
  page: () => const AddProductView(),
  binding: BindingsBuilder(() {
    Get.lazyPut(() => AddProductController());
  }),
      middlewares: [AuthMiddleware()],
    ),
    // GetPage(
    //   name: AppRoutes.editProduct,
    //   page: () => const EditProductView(),
    //   binding: EditProductBinding(),
    //   middlewares: [AuthMiddleware()],S
    // ),
    // Main App Screen
    GetPage(
      name: AppRoutes.main,
      page: () => const MainView(),
      binding: MainBinding(),
      bindings: [
        DashboardBinding(),
        InventoryBinding(),
        SalesBinding(),
        ReportsBinding(),
        MoreBinding(),
      ],
      middlewares: [AuthMiddleware()],
    ),
  ];
}
