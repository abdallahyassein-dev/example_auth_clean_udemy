import 'package:example_auth_clean_udemy/features/auth/domain/entity/login_response_entity.dart';
import 'package:example_auth_clean_udemy/features/auth/domain/repo/base_login_repo.dart';

class LoginUseCase {
  BaseLoginRepo baseLoginRepo;
  LoginUseCase(this.baseLoginRepo);

  Future<LoginResponseEntity> call(String username, String password) async {
    return await baseLoginRepo.login(username, password);
  }
}
