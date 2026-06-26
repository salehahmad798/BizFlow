import 'dart:typed_data';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:get/get.dart';

class StorageService extends GetxService {
  static StorageService get to => Get.find();

  final FirebaseStorage _storage = FirebaseStorage.instance;

  Future<String> uploadFile(String path, String fileName, Uint8List bytes) async {
    try {
      final ref = _storage.ref().child(path).child(fileName);
      await ref.putData(bytes);
      return await ref.getDownloadURL();
    } catch (e) {
      Get.snackbar('Error', 'Failed to upload file: $e');
      rethrow;
    }
  }

  Future<String> getDownloadUrl(String path) async {
    try {
      final ref = _storage.ref().child(path);
      return await ref.getDownloadURL();
    } catch (e) {
      Get.snackbar('Error', 'Failed to get download URL: $e');
      rethrow;
    }
  }
}
