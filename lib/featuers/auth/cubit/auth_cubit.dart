
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/helper/cash_helper.dart';
import '../data/auth_data.dart';
import '../model/response_model.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());

  AuthData authData = AuthData();

  void registercubit({
    required String name,
    required String email,
    required String nationalId,
    required String gender,
    required String password,
    required String phone,
    required String profileImageBase64,
    required String profileImage,
  }) async {
    emit(LoadingAuth());

    final ResponseModel model = await authData.register(
      name: name,
      email: email,
      nationalId: nationalId,
      gender: gender,
      password: password,
      phone: phone,
      profileImage: profileImageBase64,
    );

    // حفظ البيانات بعد النجاح
    if (model.token != null && model.nationalId != null) {
      await Cash.SaveData(key: 'token', value: model.token!);
      await Cash.SaveData(key: 'nationalId', value: model.nationalId!);
      await Cash.SaveData(key: 'email', value: email);
    }

    emit(AuthSuccess(model: model));
  }


  void logincubit({
    required String email,
    required String password,
  }) async {
    emit(LoadingAuth());

    final ResponseModel model = await authData.login(
      email: email,
      password: password,
    );


    if (model.token != null && model.nationalId != null) {
      await Cash.SaveData(key: 'token', value: model.token!);
      await Cash.SaveData(key: 'nationalId', value: model.nationalId!);
      await Cash.SaveData(key: 'email', value: email);
    }

    emit(LoginSucess(model: model));
  }
}
