import 'package:aemart/core/usecases/usecase.dart';

import 'package:aemart/domain/auth/repository/auth_repository.dart';
import 'package:aemart/service_locator.dart';

class IsLoggedInUseCase implements UseCase<bool, dynamic> {
  @override
  Future<bool> call({params}) async {
    return await sl<AuthRepository>().isLoggedIn();
  }
}
