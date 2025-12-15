
import '../model/response_model.dart';

sealed class AuthState {}

final class AuthInitial extends AuthState {}
final class LoadingAuth extends AuthState{}
final class AuthSuccess extends AuthState{
  final ResponseModel model;


  AuthSuccess({required this.model});}
final class UpdatePhoto extends AuthState{}
final class LoginSucess extends AuthState{
  final ResponseModel model;


  LoginSucess({required this.model});}



