import 'package:aemart/domain/auth/usecases/is_logged_in.dart';
import 'package:aemart/presentation/splash/bloc/splash_state.dart';
import 'package:aemart/service_locator.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SplashCubit extends Cubit<SplashState> {
  SplashCubit() : super(DisplaySplash());

  void appStarted() async {
    await Future.delayed(Duration(seconds: 2));

    var isLoggedIn = await sl<IsLoggedInUseCase>().call();
    if (isLoggedIn == true) {
      emit(Authenticated());
    } else {
      emit(UnAuthenticated());
    }
  }
}
