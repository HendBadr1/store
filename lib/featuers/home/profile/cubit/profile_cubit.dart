import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:untitled2/featuers/home/profile/cubit/profile_state.dart';

import '../data/profile_data.dart';
import '../model/profile_model.dart';


class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit() : super(ProfileInitial());

  static ProfileCubit get(context) => BlocProvider.of(context);

  final ProfileData profileData = ProfileData();

  UserProfileModel? userProfile;
  bool isEdited=true;
  Future<void> getProfileCubit() async {
    emit(ProfileLoading());


    var model = await profileData.getProfile();
    userProfile = model;
    emit(ProfileSuccess(userProfileModel: model));

  }

  edit(){
    isEdited=false;
    emit(ProfileEdit());
  }

  Future<void> updateProfileCubit({
    required String email,
    required String phone,
    required String nationalid,
    required String name,
    required String password
  }) async {
    emit(ProfileLoading());

    await profileData.updateProfile(
      email: email,
      phone: phone,
      nationalid: nationalid,
      name: name, password: password,
    );

    final updatedProfile = await profileData.getProfile();
    userProfile = updatedProfile;
    emit(ProfileSuccess(userProfileModel: updatedProfile));
  }



  deleteProfileCubit()async{

    emit(ProfileLoading());
    await profileData.deleteProfile();
    emit(ProfileDelete());
  }



}