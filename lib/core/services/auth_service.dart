import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../data/models/user_model.dart';
import '../../data/models/business_model.dart';
import '../../data/repositories/auth_repository.dart';
import '../../data/repositories/business_repository.dart';
import '../routes/app_routes.dart';
import '../utils/constants.dart';

class AuthService extends GetxService {
  static AuthService get to => Get.find();

  final AuthRepository _authRepository = AuthRepository();
  final BusinessRepository _businessRepository = BusinessRepository();
  final GetStorage _storage = GetStorage();
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();

  final Rxn<UserModel> currentUser = Rxn<UserModel>();
  final Rxn<BusinessModel> currentBusiness = Rxn<BusinessModel>();
  final RxBool isLoggedIn = false.obs;

  @override
  void onInit() {
    super.onInit();
    _authRepository.authStateChanges.listen((user) async {
      if (user != null) {
        isLoggedIn.value = true;
        await refreshUserData(user.uid);
      } else {
        isLoggedIn.value = false;
        currentUser.value = null;
        currentBusiness.value = null;
      }
    });
  }

  Future<String?> getAuthToken() async {
    return _authRepository.getIdToken();
  }

Future<void> refreshUserData(String uid) async {

  print("Refreshing User...");

  final user =
      await _authRepository.getUserById(uid);

  if (user == null) return;

  currentUser.value = user;

  print("Business Id : ${user.businessId}");

  if (user.businessId != null &&
      user.businessId!.isNotEmpty) {

    final business =
        await _businessRepository.getBusinessById(
            user.businessId!);

    currentBusiness.value = business;

    print("Business Loaded");
    print(business?.id);
  }
}
  // Future<void> refreshUserData(String uid) async {
  //   final user = await _authRepository.getUserById(uid);
  //   if (user != null) {
  //     currentUser.value = user;
  //     if (user.businessId != null) {
  //       currentBusiness.value =
  //           await _businessRepository.getBusinessById(user.businessId!);
  //     }
  //   }
  // }

  Future<void> refreshCurrentSession() async {
  final user = currentUser.value;

  if (user == null) return;

  await refreshUserData(user.uid);
}


  Future<void> register({
    required String email,
    required String password,
    required String fullName,
    required String phoneNumber,
  }) async {
    final user = await _authRepository.registerWithEmailAndPassword(
      email: email,
      password: password,
      fullName: fullName,
      phoneNumber: phoneNumber,
    );
    currentUser.value = user;
    isLoggedIn.value = true;
    _storage.write(Constants.keySavedEmail, email);
  }

  Future<void> login({
    required String email,
    required String password,
    required bool rememberMe,
  }) async {
    final user = await _authRepository.loginWithEmailAndPassword(
      email: email,
      password: password,
    );
    currentUser.value = user;
    isLoggedIn.value = true;

    _storage.write(Constants.keyRememberMe, rememberMe);
    if (rememberMe) {
      _storage.write(Constants.keySavedEmail, email);
      await _secureStorage.write(key: Constants.keySavedPassword, value: password);
    } else {
      _storage.remove(Constants.keySavedEmail);
      await _secureStorage.delete(key: Constants.keySavedPassword);
    }

    if (user.businessId != null) {
      currentBusiness.value =
          await _businessRepository.getBusinessById(user.businessId!);
    }
  }

  Future<UserModel> signInWithGoogle() async {
    final user = await _authRepository.signInWithGoogle();
    currentUser.value = user;
    isLoggedIn.value = true;
    if (user.businessId != null) {
      currentBusiness.value =
          await _businessRepository.getBusinessById(user.businessId!);
    }
    return user;
  }
  Future<void> registerBusiness({
  required String name,
  required String legalType,
  required String industry,
  required String country,
  required String subscriptionPlan,
  required String billingCycle,
}) async {

  final uid = currentUser.value!.uid;

  final business =
      await _businessRepository.registerBusiness(
    name: name,
    legalType: legalType,
    industry: industry,
    country: country,
    subscriptionPlan: subscriptionPlan,
    billingCycle: billingCycle,
    ownerId: uid,
  );

  await _authRepository.updateUserBusinessId(
    uid,
    business.id,
  );

  await refreshUserData(uid);

  print("---------------------");
  print("Business Registered");
  print(currentBusiness.value?.id);
  print("---------------------");
}

  // Future<void> registerBusiness({
  //   required String name,
  //   required String legalType,
  //   required String industry,
  //   required String country,
  //   required String subscriptionPlan,
  //   required String billingCycle,
  // }) async {
  //   final uid = currentUser.value!.uid;
  //   final biz = await _businessRepository.registerBusiness(
  //     name: name,
  //     legalType: legalType,
  //     industry: industry,
  //     country: country,
  //     subscriptionPlan: subscriptionPlan,
  //     billingCycle: billingCycle,
  //     ownerId: uid,
  //   );
  //   currentBusiness.value = biz;
  //   currentUser.value = currentUser.value!.copyWith(businessId: biz.id);
  // }

  Future<void> sendPasswordReset(String email) async {
    await _authRepository.sendPasswordResetEmail(email);
  }

  Future<bool> checkEmailVerification() async {
    return _authRepository.isEmailVerified();
  }

  Future<bool> verifyOTP(String code) async {
    return _authRepository.verifyOTP(code);
  }

  Future<void> logout() async {
    await _authRepository.logout();
    currentUser.value = null;
    currentBusiness.value = null;
    isLoggedIn.value = false;
    Get.offAllNamed(AppRoutes.getStarted);
  }

  Future<String> getSavedEmail() async {
    return _storage.read(Constants.keySavedEmail) ?? '';
  }

  Future<String> getSavedPassword() async {
    return await _secureStorage.read(key: Constants.keySavedPassword) ?? '';
  }

  bool getRememberMe() => _storage.read(Constants.keyRememberMe) ?? false;
}
