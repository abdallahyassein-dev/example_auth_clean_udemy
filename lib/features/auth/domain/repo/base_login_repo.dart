import 'package:example_auth_clean_udemy/features/auth/domain/entity/login_response_entity.dart';

abstract class BaseLoginRepo {
  Future<LoginResponseEntity> login(String username, String password);
}
