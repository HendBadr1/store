import 'package:dio/dio.dart';


import '../model/response_model.dart';

class AuthData {
  final Dio dio = Dio();

  register({
    required String name,
    required String email,
    required String nationalId,
    required String gender,
    required String password,
    required String profileImage,
    required String phone,
  }) async {
    try {
      var response = await dio.post("https://elwekala.onrender.com/user/register", data: {
        "name": name,
        "email": email,
        "phone": phone,
        "nationalId": nationalId,
        "gender": gender,
        "password": password,
        "profileImage": profileImage,
      });

      print(response.data);
      print(response.statusCode);

      var data = response.data;
      var model = ResponseModel.fromjson(data);
      return model;
    } on DioException catch (e) {
      if (e.response != null) {
        var error = e.response!.data;
        var errormodel = ResponseModel.fromjson(error);
        return errormodel;
      }
    }
  }

  login({
    required String email,
    required String password,
  }) async {
    try {
      var response = await dio.post("https://elwekala.onrender.com/user/login", data: {
        "email": email,
        "password": password,
      });

      print(response.data);
      print("Response Data: ${response.data}");

      var data = response.data;
      var model = ResponseModel.fromjson(data);
      return model;
    } on DioException catch (e) {
      if (e.response != null) {
        var error = e.response!.data;
        var errormodel = ResponseModel.fromjson(error);
        return errormodel;
      }
    }
  }
}
