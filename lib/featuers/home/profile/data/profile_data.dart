import 'package:dio/dio.dart';

import '../../../../core/helper/cash_helper.dart';
import '../model/profile_model.dart';

class ProfileData {
  final Dio dio = Dio();
  final token = Cash.getDta(key: "token");

  getProfile() async {
    final token = await Cash.getDta(key: "token");

    var response = await dio.post(
      "https://elwekala.onrender.com/user/profile",
      data: {
        "token": token
      },


    );

    var userData = response.data["user"];
    var model = UserProfileModel.fromJson(userData);
    return model;
  }

  updateProfile({
    required String nationalid,
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    final token = await Cash.getDta(key: "token");

    var response = await dio.put(
      "https://elwekala.onrender.com/user/update",
      data: {
        "nationalId": nationalid,
        "name": name,
        "email": email,
        "phone": phone,
        "password": password,
        "token": token,
      },
    );

    return response;
  }

  deleteProfile()async{
    final token = await Cash.getDta(key: "token");
    final email = await Cash.getDta(key: "email");

    var response= await dio.delete("https://elwekala.onrender.com/user/delete",
        data: {
          "token": token,
          "email": email
        }
    );

    return response;

  }

}