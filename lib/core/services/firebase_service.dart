import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

class FirebaseService extends GetxService {
  static FirebaseService get to => Get.find();

  FirebaseAnalytics? analytics;
  FirebaseMessaging? messaging;

  Future<FirebaseService> init() async {
    if (Firebase.apps.isEmpty) {
      throw StateError('Firebase must be initialized before FirebaseService');
    }

    analytics = FirebaseAnalytics.instance;
    messaging = FirebaseMessaging.instance;

    await _setupCrashlytics();
    await _setupMessaging();

    return this;
  }

  Future<void> _setupCrashlytics() async {
    if (kDebugMode) return;

    FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
    PlatformDispatcher.instance.onError = (error, stack) {
      FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
      return true;
    };
  }

  Future<void> _setupMessaging() async {
    await messaging?.requestPermission();
    FirebaseMessaging.onMessage.listen((message) {
      if (message.notification != null) {
        Get.snackbar(
          message.notification!.title ?? 'Notification',
          message.notification!.body ?? '',
        );
      }
    });
  }

  Future<void> logEvent(String name, {Map<String, Object>? parameters}) async {
    await analytics?.logEvent(name: name, parameters: parameters);
  }
}
