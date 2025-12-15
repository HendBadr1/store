import '../model/profile_model.dart';

abstract class ProfileState {}

final class ProfileInitial extends ProfileState {}
final class ProfileLoading extends ProfileState {}
final class ProfileSuccess extends ProfileState {
  final UserProfileModel userProfileModel;

  ProfileSuccess({required this.userProfileModel});

}
final class ProfileEdit extends ProfileState {}
final class ProfileDelete extends ProfileState {}
