import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:hive/hive.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

class HiveService {
static Future<void> saveAllImagesWithFutureWait({
    required String boxName,
    required String defaultImagePath,
    required String dataIdInBox,
    required List<LocalImage> data,
  }) async {
    try {
      // فتح الـ Hive Box
      Box<List<dynamic>> box = await Hive.openBox(boxName);

      // استرجاع البيانات المخزنة وتحويلها إلى List<Map>
      List<Map<String, String?>> storedData =
          (box.get(dataIdInBox))?.map((e) => Map<String, String?>.from(e as Map)).toList() ?? [];

      // تحويل البيانات المخزنة إلى Map لمنع التكرار
      final Map<String, Map<String, String?>> uniqueData = {
        for (var item in storedData) item['id']!: item
      };

      final directory = await getApplicationDocumentsDirectory();

      // قائمة لتحميل الصور الجديدة فقط
      List<Future<Map<String, String?>>> downloadTasks = [];

      for (var localImage in data) {
        String id = localImage.id;
        String imageUrl = localImage.imageUrl;

        // التحقق مما إذا كانت الصورة مخزنة بالفعل
        if (uniqueData.containsKey(id) && uniqueData[id]!['filePath'] != null) {
          String existingFilePath = uniqueData[id]!['filePath']!;
          if (File(existingFilePath).existsSync()) {
            log('Skipping download for $id, already exists.');
            continue; // تجاوز تحميل هذه الصورة
          }
        }

        // تحميل الصورة إذا لم تكن موجودة مسبقًا
        downloadTasks.add(_downloadImage(id, imageUrl, directory.path, defaultImagePath));
      }

      // انتظار جميع عمليات التحميل
      final results = await Future.wait(downloadTasks);

      // تحديث البيانات الفريدة فقط
      for (var result in results) {
        uniqueData[result['id']!] = result;
      }

      // حفظ البيانات الجديدة في التخزين
      storedData = uniqueData.values.toList();
      await box.put(dataIdInBox, storedData);

      log('All ${results.length} images and data saved successfully!');
    } catch (e, s) {
      log('Error fetching data from API: $e', name: 'Error fetching', stackTrace: s);
    }
  }

  // دالة لتحميل الصورة إذا لم تكن موجودة
  static Future<Map<String, String?>> _downloadImage(
      String id, String imageUrl, String directoryPath, String defaultImagePath) async {
    try {
      final extension = imageUrl.split('.').last;
      final filePath = '$directoryPath/$id.$extension';

      final imageResponse = await http.get(Uri.parse(imageUrl));
      if (imageResponse.statusCode == 200) {
        final file = File(filePath);
        await file.writeAsBytes(imageResponse.bodyBytes);
        return LocalImage(id: id, filePath: file.path, imageUrl: imageUrl).toJson();
      } else {
        log('Failed to download image for user $id');
        return LocalImage(id: id, filePath: defaultImagePath, imageUrl: imageUrl).toJson();
      }
    } catch (e, s) {
      log('Error downloading image for user $id: $e', name: 'Error downloading', stackTrace: s);
      return LocalImage(id: id, filePath: defaultImagePath, imageUrl: imageUrl).toJson();
    }
  }

  static Future<List<LocalImage?>> getSavedImages(
      {required String boxName,
      required String defaultImagePath,
      required String dataIdInBox}) async {
    Box<List<dynamic>> box = await Hive.openBox(boxName);
    // Safely retrieve stored data and cast it
    List<Map<String, String?>> storedData = (box.get(dataIdInBox))
            ?.map((e) => Map<String, String?>.from(e as Map))
            .toList() ??
        [];
    List<LocalImage?> images =
        storedData.map((item) => LocalImage.fromJson(item)).toList();
    return images;
  }
}

class LocalImage {
  final String id;
  String? filePath;
  final String imageUrl;

  LocalImage({required this.id, this.filePath, required this.imageUrl});

  factory LocalImage.fromJson(Map<String, dynamic> json) {
    final String id = json['id'] as String;
    String? filePath = json['filePath'] as String;
    final String imageUrl = json['filePath'] as String;
    return LocalImage(id: id, imageUrl: imageUrl, filePath: filePath);
  }

  Map<String, String?> toJson() {
    return {
      'id': id,
      'filePath': filePath ?? '',
      'imageUrl': imageUrl,
    };
  }
}
