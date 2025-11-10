import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;

class ImageService {
  static final ImagePicker _picker = ImagePicker();

  /// Show image source selection dialog and return selected image
  static Future<String?> pickImage({
    required bool allowCamera,
    required bool allowGallery,
  }) async {
    try {
      ImageSource? source;

      if (allowCamera && allowGallery) {
        // Both options available - would need to show dialog in UI
        // For now, default to gallery for web compatibility
        source = kIsWeb ? ImageSource.gallery : ImageSource.camera;
      } else if (allowCamera) {
        source = ImageSource.camera;
      } else if (allowGallery) {
        source = ImageSource.gallery;
      }

      if (source == null) return null;

      final XFile? image = await _picker.pickImage(
        source: source,
        maxWidth: 1024,
        maxHeight: 1024,
        imageQuality: 85,
      );

      if (image == null) return null;

      // Save image to local storage
      return await _saveImageLocally(image);
    } catch (e) {
      debugPrint('Error picking image: $e');
      return null;
    }
  }

  /// Pick image from camera
  static Future<String?> pickImageFromCamera() async {
    return await pickImage(allowCamera: true, allowGallery: false);
  }

  /// Pick image from gallery
  static Future<String?> pickImageFromGallery() async {
    return await pickImage(allowCamera: false, allowGallery: true);
  }

  /// Save image to local app directory
  static Future<String> _saveImageLocally(XFile image) async {
    try {
      if (kIsWeb) {
        // For web, return the image path directly
        return image.path;
      }

      // For mobile platforms, save to app directory
      final Directory appDir = await getApplicationDocumentsDirectory();
      final String imagesDir = path.join(appDir.path, 'field_images');

      // Create images directory if it doesn't exist
      final Directory imagesDirObj = Directory(imagesDir);
      if (!await imagesDirObj.exists()) {
        await imagesDirObj.create(recursive: true);
      }

      // Generate unique filename
      final String fileName =
          '${DateTime.now().millisecondsSinceEpoch}_${path.basename(image.path)}';
      final String localPath = path.join(imagesDir, fileName);

      // Copy image to local directory
      final File localFile = File(localPath);
      await localFile.writeAsBytes(await image.readAsBytes());

      return localPath;
    } catch (e) {
      debugPrint('Error saving image locally: $e');
      rethrow;
    }
  }

  /// Delete image file
  static Future<bool> deleteImage(String imagePath) async {
    try {
      if (kIsWeb) {
        // For web, we can't delete files from the file system
        return true;
      }

      final File imageFile = File(imagePath);
      if (await imageFile.exists()) {
        await imageFile.delete();
        return true;
      }
      return false;
    } catch (e) {
      debugPrint('Error deleting image: $e');
      return false;
    }
  }

  /// Check if image file exists
  static Future<bool> imageExists(String imagePath) async {
    try {
      if (kIsWeb) {
        return true; // Assume web images exist
      }

      final File imageFile = File(imagePath);
      return await imageFile.exists();
    } catch (e) {
      debugPrint('Error checking image existence: $e');
      return false;
    }
  }
}
