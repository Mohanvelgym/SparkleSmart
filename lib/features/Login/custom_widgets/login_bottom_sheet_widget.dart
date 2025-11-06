import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sparkle_smart/common/Keyboard_Listener/keyboard_listener.dart'
    show keyboardVisibilityProvider;
import 'package:sparkle_smart/routes/app_router.dart';
import 'package:sparkle_smart/utils/theme.dart';
import '../../../common/Textfields/custom_textfields.dart';
import '../../../common/Toast/common_toast.dart';
import '../../../common/button/custom_common_button.dart';
import '../../../common/required_text.dart';
import 'custom_login_bottom_sheet.dart';

class LoginBottomSheetWidget extends ConsumerStatefulWidget {
  const LoginBottomSheetWidget({super.key});

  static Future<void> show(BuildContext context) async {
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true, // Required for custom height
      barrierColor: Colors.transparent,
      isDismissible: false, // Don't dismiss on tap outside
      enableDrag: false, // ❌ Disable swipe to dismiss
      useSafeArea: false, // 👈 Important to remove extra bottom space

      builder: (_) => const LoginBottomSheetWidget(),
    );
  }

  @override
  ConsumerState<LoginBottomSheetWidget> createState() =>
      _LoginBottomSheetWidgetState();
}

class _LoginBottomSheetWidgetState
    extends ConsumerState<LoginBottomSheetWidget> {
  DateTime? _lastBackPressed;
  final _formKey = GlobalKey<FormState>();
  final _mobileController = TextEditingController(text: '8248960420');
  final _passwordController = TextEditingController(text: 'ABCD@123');
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    final isKeyboardVisible = ref.watch(keyboardVisibilityProvider);

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didpop, res) async {
        if (didpop) return;
        final now = DateTime.now();
        if (_lastBackPressed == null ||
            now.difference(_lastBackPressed!) > const Duration(seconds: 2)) {
          _lastBackPressed = now;
          ToastHelper.showToast(message: 'Press again to exit',context: context,);
        } else {
          context.router.pop();
          context.router.pop();
        }
      },
      child: RefreshIndicator(
        onRefresh: () => Future(() {
          _formKey.currentState?.reset();
        }),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Container(
            height: isKeyboardVisible
                ? MediaQuery.of(context).size.height * 0.8
                : MediaQuery.of(context).size.height * 0.62,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: CustomLoginBottomSheet(
              title: 'Login',
              logo: SvgPicture.asset(
                'assets/images/logo.svg',
                height: 90,
                width: 80,
              ),
              fields: [
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      RequiredFieldLabel(
                        label: "Mobile Number",
                        style: AppTheme.bodyTitle,
                      ),
                      CustomTextFormField(
                        label: 'Mobile Number',
                        controller: _mobileController,
                        keyboardType: TextInputType.phone,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(10),
                        ],
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Mobile number is required';
                          }
                          if (!RegExp(r'^[6-9]\d{9}$').hasMatch(value)) {
                            return 'Enter a valid 10-digit Mobile no. ';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),
                      RequiredFieldLabel(
                        label: "Password",
                        style: AppTheme.bodyTitle,
                      ),
                      CustomTextFormField(
                        label: 'Password',
                        controller: _passwordController,
                        keyboardType: TextInputType.visiblePassword,
                        obscureText: true,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Password is required';
                          }
                          if (value.length < 6) {
                            return 'Password must be at least 6 characters';
                          }
                          // Add more conditions if needed
                          return null;
                        },
                      ),
                    ],
                  ),
                ),
              ],
              actionButton: SafeArea(
                child: SizedBox(
                    width: double.infinity,
                    child: CustomElevatedButton(
                      load: isLoading,
                      onPressed: () async {
                        if (_formKey.currentState!.validate() ?? false) {
                          print(_mobileController.text);
                          print(_passwordController.text);
                          setState(() {
                            isLoading = true;
                          });
                          await Future.delayed(Duration(seconds: 2));

                          if (_mobileController.text == '8248960420' &&
                              _passwordController.text == 'ABCD@123') {
                            setState(() {
                              isLoading = false;
                            });
                            ToastHelper.showToast(context: context,
                                message: 'Login Success', isSuccess: true);
                            context.pushRoute(DashBoardRoute());
                          } else {
                            setState(() {
                              isLoading = false;
                            });
                            ToastHelper.showToast(context: context,
                                message: 'Invalid Mobile no. or Password',
                                isSuccess: false);
                          }
                        }
                      },
                      label: 'Login',
                    )),
              ),
              footer: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Don't have an account? "),
                  TextButton(
                    onPressed: () {
                      // Navigate to signup
                      context.pushRoute(SignupMainRoute());
                    },
                    child: const Text("Sign Up"),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
