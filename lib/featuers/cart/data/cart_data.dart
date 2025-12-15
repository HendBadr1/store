import 'package:dio/dio.dart';
import '../model/cart_model.dart';

class CartData {
  final Dio dio = Dio();

  Future<bool> addCart({
    required String productId,
    required String nationalId,
  }) async {
    try {
      final response = await dio.post(
        "https://elwekala.onrender.com/cart/add",
        data: {
          "nationalId": nationalId,
          "productId": productId,
          "quantity": "1",
        },
      );
      print("✅ Add cart response: ${response.data}");
      if (response.statusCode == 200 || response.statusCode == 201) {
        // Assuming a successful response has a specific key, e.g., 'message' or the cart object
        if (response.data is Map && !response.data.containsKey('error')) {
          return true;
        }
      }
      return false;
    } catch (e) {
      print("❌ Error in addCart: $e");
      return false;
    }
  }

  Future<List<CartModel>?> getCart({required String nationalId}) async {
    try {
      print("🟢 Fetching cart for: $nationalId");

      final response = await dio.get(
        "https://elwekala.onrender.com/cart/allProducts",
        queryParameters: {
          "nationalId": nationalId,
        },
      );

      print("🟢 Raw cart response: ${response.data}");

      if (response.data is! Map) {
        print("⚠️ Response is not a Map, assuming cart is empty.");
        return [];
      }

      final productsData = response.data['products'];
      if (productsData == null) {
        print("⚠️ No 'products' key found. Assuming cart is empty.");
        return [];
      }

      if (productsData is! List) {
        print("❌ 'products' data is not a list. Backend returned unexpected format.");
        return null;
      }

      List<CartModel> carts = productsData.map((e) => CartModel.fromJson(e)).toList();

      print("✅ Loaded ${carts.length} items in cart");
      return carts;
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        print("ℹ️ Cart not found (404), assuming empty.");
        return [];
      }
      print("❌ Dio error in getCart: $e");
      return null;
    } catch (e) {
      print("❌ Unexpected error in getCart: $e");
      return null;
    }
  }
}
