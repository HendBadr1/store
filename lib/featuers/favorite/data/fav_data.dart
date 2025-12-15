import 'package:dio/dio.dart';

import '../../../core/helper/cash_helper.dart';
import '../../home/models/lap_model.dart';

class FavRepo {
  final Dio dio = Dio();

  Future<bool> addToFav(
      {required String productId, required String nationalId}) async {
    try {
      final response = await dio.post(
        "https://elwekala.onrender.com/favorite",
        data: {
          "nationalId": nationalId,
          "productId": productId,
        },
      );
      print("✅ addToFav response: ${response.data}");
      if (response.statusCode == 200 || response.statusCode == 201) {
        // Assuming a successful response has a specific key, e.g., 'message' or the favorite object
        if (response.data is Map && !response.data.containsKey('error')) {
          return true;
        }
      }
      return false;
    } catch (e) {
      print("❌ Error in addToFav: $e");
      return false;
    }
  }

  Future<List<LapModel>?> getFav({required String nationalId}) async {
    try {
      var response = await dio.get(
        "https://elwekala.onrender.com/favorite",
        queryParameters: {
          "nationalId": nationalId,
        },
      );
      print("🟢 getFav response: ${response.data}");

      if (response.data is! Map || response.data['favoriteProducts'] == null) {
        print("ℹ️ Assuming empty list due to unexpected format.");
        return [];
      }

      List data = response.data["favoriteProducts"];
      List<LapModel> list = data.map((e) => LapModel.fromJson(e)).toList();
      return list;
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        print("ℹ️ Favorites not found (404), returning empty list.");
        return [];
      }
      print("❌ Dio error in getFav: $e");
      return null;
    } catch (e) {
      print("❌ Unexpected error in getFav: $e");
      return null;
    }
  }
}
