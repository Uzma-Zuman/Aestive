import 'package:aestive/services/api_services.dart';

class PostFunctions {
  static Future<void> createPost({
    required String caption,
    String? imageUrl, // 👈 NEW
  }) async {
    final item = {
      "id": DateTime.now().millisecondsSinceEpoch,
      "name": caption,
      "description": caption,
      "price": 0,
      "is_available": true,
      "image": imageUrl ?? "", // 👈 NEW FIELD
    };

    await ApiService.addItem(item);
  }

  /// LOAD POSTS
  static Future<List<dynamic>> loadPosts() async {
    return await ApiService.getItems();
  }

  /// DELETE POST
  static Future<void> deletePost(int id) async {
    await ApiService.deleteItem(id);
  }

  /// UPDATE POST
  static Future<void> updatePost(int id, String caption, String image) async {
    final item = {
      "id": id,
      "name": caption,
      "description": caption,
      "price": 0,
      "is_available": true,
      "image": image, // 👈 IMPORTANT
    };

    await ApiService.updateItem(id, item);
  }
}
