import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sparkle_smart/common/Keyboard_Listener/keyboard_listener.dart'
    show keyboardVisibilityProvider;
import 'package:sparkle_smart/utils/theme.dart';
import '../../../common/Textfields/custom_textfields.dart';
import '../../../common/Toast/common_toast.dart';
import '../../../common/button/custom_common_button.dart';
import '../../../common/required_text.dart';
import '../../Login/custom_widgets/custom_login_bottom_sheet.dart';

class SignUpBottomSheetWidget extends ConsumerStatefulWidget {
  const SignUpBottomSheetWidget({super.key});

  static Future<void> show(BuildContext context) async {
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true, 
      barrierColor: Colors.transparent,
      isDismissible: false, 
      enableDrag: false, 
      useSafeArea: true,
      builder: (_) => const SignUpBottomSheetWidget(),
    );
  }

  @override
  ConsumerState<SignUpBottomSheetWidget> createState() =>
      _SignUpBottomSheetWidget();
}

class _SignUpBottomSheetWidget extends ConsumerState<SignUpBottomSheetWidget> {
  DateTime? _lastBackPressed;
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _mobileController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmpasswordController = TextEditingController();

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
      child: Container(
        height: isKeyboardVisible
            ? MediaQuery.of(context).size.height * 0.8
            : MediaQuery.of(context).size.height * 0.65,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: CustomLoginBottomSheet(
          title: "Sign Up",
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
                    label: "Name",
                    style: AppTheme.bodyTitle,
                  ),
                  CustomTextFormField(
                    label: 'Full Name',
                    controller: _nameController,
                    keyboardType: TextInputType.name,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Name is required';
                      }
                      // Add more conditions if needed
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  RequiredFieldLabel(
                    label: "Mobile",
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
                    label: "Password for login",
                    style: AppTheme.bodyTitle,
                  ),
                  CustomTextFormField(
                    label: 'Password ',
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
                  const SizedBox(height: 12),
                  RequiredFieldLabel(
                    label: "Confirm Password",
                    style: AppTheme.bodyTitle,
                  ),
                  CustomTextFormField(
                    label: 'Password',
                    controller: _confirmpasswordController,
                    keyboardType: TextInputType.visiblePassword,
                    obscureText: true,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Password is required';
                      }
                      if (value.length < 6) {
                        return 'Password must be at least 6 characters';
                      }
                      if (value != _passwordController.text) {
                        return 'Password Mismatch';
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
                  onPressed: () {
                    if (_formKey.currentState?.validate() ?? false) {
                      print(_mobileController.text);
                      print(_passwordController.text);
                      print(_nameController.text);
                      print(_confirmpasswordController.text);
                    }
                  },
                  label: 'Sign Up ',
                )),
          ),
          footer: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("Sign Up here with valid Details "),
              SizedBox(
                height: 10,
              )
              // TextButton(
              //   onPressed: () {
              //     // Navigate to signup
              //     context.pushRoute(SignupMainRoute());
              //   },
              //   child: const Text("Sign Up"),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
