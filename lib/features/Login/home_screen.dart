import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sparkle_smart/common/Keyboard_Listener/keyboard_listener.dart'
    show KeyboardVisibilityListener;

import 'custom_widgets/login_bottom_sheet_widget.dart';

@RoutePage()
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<LoginScreen> {
  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: Colors.transparent,
      systemNavigationBarIconBrightness: Brightness.light,
      systemNavigationBarDividerColor: Colors.transparent, 
    ));

    // Delay to let background render before showing bottom sheet
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(const Duration(milliseconds: 100), () {
        if (mounted) {
          LoginBottomSheetWidget.show(context);
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
      child: KeyboardVisibilityListener(
        child: Scaffold(
          extendBody: true, // <-- this is critical
          resizeToAvoidBottomInset: false,
          body: MediaQuery.removePadding(
            context: context,
            removeBottom: true,
            child: Stack(
              children: const [
                Positioned.fill(child: _AnimatedBackgroundImage()),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Padding(
                    padding: EdgeInsets.only(bottom: 40),
                    child: CircularProgressIndicator(color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AnimatedBackgroundImage extends StatelessWidget {
  const _AnimatedBackgroundImage();

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/bg/login_bgi.png',
      fit: BoxFit.cover,
    );
  }
}
