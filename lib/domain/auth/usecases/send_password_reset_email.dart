import 'package:aemart/core/usecases/usecase.dart';
import 'package:aemart/domain/auth/repository/auth_repository.dart';
import 'package:aemart/service_locator.dart';
import 'package:dartz/dartz.dart';

class SendPasswordResetEmailUseCase implements UseCase<Either, String> {
  @override
  Future<Either> call({String? params}) async {
    return await sl<AuthRepository>().sendPasswordResetEmail(params!);
  }
}
