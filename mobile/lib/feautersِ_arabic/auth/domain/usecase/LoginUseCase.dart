import 'package:naba/core/params/params.dart';
import 'package:naba/feauters%D9%90_arabic/auth/domain/repository/LoginRepo.dart';

class Loginusecase {
  final Loginrepo repo;
  Loginusecase({required this.repo});
  Future call({required LoginParams params}) {
    return repo.loginUser(params: params);
  }
}
