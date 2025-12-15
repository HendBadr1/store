import '../../home/profile/model/profile_model.dart';

class ResponseModel {
  final String message;
  final String statues;
  final UserProfileModel? profilemodel;
  final String? token;
  final String? nationalId;

  ResponseModel({
    required this.message,
    required this.statues,
    required this.profilemodel,
    required this.token,
    required this.nationalId,
  });

  factory ResponseModel.fromjson(Map<String, dynamic> json) {
    final user = json['data']?['user'];
    return ResponseModel(
      nationalId: user?['nationalId'],
      token: json['data']?['token'],
      profilemodel:
          user != null ? UserProfileModel.fromJson(user) : null,
      message: json["message"],
      statues: json["status"],
    );
  }
}
