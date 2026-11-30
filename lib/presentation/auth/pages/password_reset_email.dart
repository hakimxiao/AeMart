import 'package:aemart/common/helper/navigator/app_navigator.dart';
import 'package:aemart/common/widgets/button/basic_app_button.dart';
import 'package:aemart/core/configs/assets/app_vectors.dart';
import 'package:aemart/presentation/auth/pages/sign_in.dart';
import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';

class PasswordResetEmailPage extends StatelessWidget {
  const PasswordResetEmailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _emailSending(),
          const SizedBox(height: 30),
          _sentEmail(),
          const SizedBox(height: 30),
          _returnToLoginButton(context),
        ],
      ),
    );
  }
}

Widget _emailSending() {
  return Center(child: SvgPicture.asset(AppVectors.emailSending));
}

Widget _sentEmail() {
  return const Center(
    child: Text('We sent you an Email to reset your password.'),
  );
}

Widget _returnToLoginButton(BuildContext context) {
  return BasicAppButton(
    onPressed: () {
      AppNavigator.pushReplacement(context, SignInPage());
    },
    width: 200,
    title: 'Return to Login',
  );
}
