import 'package:example_auth_clean_udemy/features/auth/data/data_source/login_data_source.dart';
import 'package:example_auth_clean_udemy/features/auth/domain/entity/login_response_entity.dart';
import 'package:example_auth_clean_udemy/features/auth/domain/repo/base_login_repo.dart';

class AuthRepo extends BaseLoginRepo {
  final BaseRemoteLoginDataSource remoteLoginDataSource;
  AuthRepo(this.remoteLoginDataSource);

  @override
  Future<LoginResponseEntity> login(String username, String password) async {
    return await remoteLoginDataSource.login(username, password);
  }
}
