import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../Login/custom_widgets/login_bottom_sheet_widget.dart';
import 'CustomWidgets/SignUp_bottomsheet.dart';

@RoutePage()
class SignupMainScreen extends StatefulWidget {
  const SignupMainScreen({super.key});

  @override
  State<SignupMainScreen> createState() => _SignupMainScreenState();
}

class _SignupMainScreenState extends State<SignupMainScreen> {
   @override
  void initState() {
    super.initState();

    // Delay to let background render before showing bottom sheet
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(const Duration(milliseconds: 100), () {
        if (mounted) {
          SignUpBottomSheetWidget.show(context);
        }
      });
    });
  }
  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarIconBrightness: Brightness.light,
            systemNavigationBarColor: Colors.transparent,
            systemNavigationBarIconBrightness: Brightness.light),
        child: Scaffold(
          backgroundColor: Colors.white,
          resizeToAvoidBottomInset: false,
          body: Stack(
            fit: StackFit.expand,
            children: [
              _AnimatedBackgroundImage(),
            ],
          ),
        ));
  }
}

class _AnimatedBackgroundImage extends StatelessWidget {
  const _AnimatedBackgroundImage();

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/bg/signup_bg.png',
      fit: BoxFit.cover,
    );
  }
}
