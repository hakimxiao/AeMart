import 'package:aemart/core/usecases/usecase.dart';
import 'package:aemart/data/auth/models/user_signin_req.dart';
import 'package:aemart/domain/auth/repository/auth_repository.dart';
import 'package:aemart/service_locator.dart';
import 'package:dartz/dartz.dart';

class SignInUseCase implements UseCase<Either, UserSigninReq> {
  @override
  Future<Either> call({UserSigninReq? params}) async {
    return await sl<AuthRepository>().signIn(params!);
  }
}
