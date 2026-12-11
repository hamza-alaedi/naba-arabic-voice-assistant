import 'package:naba/core/params/params.dart';

import '../repository/SignupRepo.dart';

class Signupusecase {
  final SingupRepo repo;
  Signupusecase({required this.repo});
  Future call({required SignupParams params}) {
    return repo.SignupUser(params: params);
  }
}
