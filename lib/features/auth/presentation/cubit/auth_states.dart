import 'package:example_auth_clean_udemy/features/auth/domain/entity/login_response_entity.dart';

abstract class AuthState {}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthSuccess extends AuthState {
  final LoginResponseEntity loginEntity;

  AuthSuccess(this.loginEntity);
}

class AuthFailure extends AuthState {
  final String message;

  AuthFailure(this.message);
}
