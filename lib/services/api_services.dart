import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';

class ApiService {
  static const String baseUrl = "http://127.0.0.1:8000";

  /// GET ALL ITEMS
  static Future<List<dynamic>> getItems() async {
    final response = await http.get(Uri.parse("$baseUrl/items"));

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Failed to load items");
    }
  }

  /// UPLOAD IMAGE
  static Future<String> uploadImage(dynamic imageFile) async {
    var request = http.MultipartRequest("POST", Uri.parse("$baseUrl/upload"));

    if (kIsWeb) {
      Uint8List bytes = await imageFile.readAsBytes();

      request.files.add(
        http.MultipartFile.fromBytes(
          "file",
          bytes,
          filename: imageFile.name,
          contentType: MediaType('image', 'jpeg'),
        ),
      );
    } else {
      request.files.add(
        await http.MultipartFile.fromPath("file", imageFile.path),
      );
    }

    var response = await request.send();

    if (response.statusCode == 200) {
      var responseData = await response.stream.bytesToString();
      var jsonData = jsonDecode(responseData);

      return jsonData["image_url"];
    } else {
      throw Exception("Image upload failed");
    }
  }

  static Future<void> addItem(Map<String, dynamic> item) async {
    final response = await http.post(
      Uri.parse("$baseUrl/items/multiple"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode([item]), // API expects list
    );

    if (response.statusCode != 200) {
      throw Exception("Failed to add item");
    }
  }

  /// UPDATE ITEM (PUT)
  static Future<void> updateItem(int id, Map<String, dynamic> item) async {
    final response = await http.put(
      Uri.parse("$baseUrl/items/$id"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(item),
    );

    if (response.statusCode != 200) {
      throw Exception("Failed to update item");
    }
  }

  /// DELETE ITEM
  static Future<void> deleteItem(int id) async {
    final response = await http.delete(Uri.parse("$baseUrl/items/$id"));

    if (response.statusCode != 200) {
      throw Exception("Failed to delete item");
    }
  }
}
