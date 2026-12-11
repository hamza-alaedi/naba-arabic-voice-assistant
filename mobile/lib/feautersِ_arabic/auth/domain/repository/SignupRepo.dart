import 'package:naba/core/params/params.dart';

abstract class SingupRepo {
  Future SignupUser({required SignupParams params});
}
