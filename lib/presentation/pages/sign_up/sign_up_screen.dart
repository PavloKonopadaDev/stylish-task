import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:stylish_task/presentation/logic/sign_up/sign_up_notifier.dart';
import 'package:stylish_task/presentation/router/route_path.dart';
import 'package:stylish_task/presentation/widgets/common/custom_button.dart';
import 'package:stylish_task/presentation/widgets/common/custom_text_field.dart';
import 'package:stylish_task/presentation/utils/error_utils.dart';

import '../../resources/colors.dart';

class SignUpScreen extends ConsumerStatefulWidget {
  const SignUpScreen({super.key});

  @override
  ConsumerState<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends ConsumerState<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final signUpState = ref.watch(signUpProvider);
    final signUpNotifier = ref.read(signUpProvider.notifier);

    ref.listen(signUpProvider, (previous, next) {
      if (next.hasAuthError && next.errorMessage != null) {
        ErrorUtils.showErrorSnackBar(context, next.errorMessage!);
        Future.delayed(const Duration(milliseconds: 100), () {
          signUpNotifier.clearAuthError();
        });
      }
    });

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(left: 32, right: 26, top: 19),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [_buildCreateAccountHeader()],
                ),

                const SizedBox(height: 36),

                CustomTextField(
                  controller: _emailController,
                  hintText: 'Email',
                  prefixIcon: Icons.person_outline,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  onChanged: (value) => signUpNotifier.email = value,
                  validator: (value) => signUpState.emailError,
                  borderRadius: 10,
                ),
                const SizedBox(height: 31),
                CustomTextField(
                  controller: _passwordController,
                  hintText: 'Password',
                  prefixIcon: Icons.lock_outline,
                  suffixIcon:
                      signUpState.visiblePassword
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                  obscureText: !signUpState.visiblePassword,
                  textInputAction: TextInputAction.next,
                  onChanged: (value) => signUpNotifier.password = value,
                  onSuffixIconTap: () => signUpNotifier.visiblePassword(),
                  validator: (value) => signUpState.passwordError,
                  borderRadius: 10,
                ),
                const SizedBox(height: 31),
                CustomTextField(
                  controller: _confirmPasswordController,
                  hintText: 'Confirm Password',
                  prefixIcon: Icons.lock_outline,
                  suffixIcon:
                      signUpState.visibleConfirmPassword
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                  obscureText: !signUpState.visibleConfirmPassword,
                  textInputAction: TextInputAction.done,
                  onChanged: (value) => signUpNotifier.confirmPassword = value,
                  onSuffixIconTap:
                      () => signUpNotifier.visibleConfirmPassword(),
                  validator: (value) => signUpState.confirmPasswordError,
                  borderRadius: 10,
                ),

                const SizedBox(height: 31),

                CustomButton(
                  text: 'Create Account',
                  isLoading: signUpState.hasLoading,
                  onPressed:
                      signUpState.validEmptyField
                          ? () => _handleCreateAccount(signUpNotifier)
                          : null,
                ),

                const SizedBox(height: 20),
                _buildSignInLink(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCreateAccountHeader() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Create an',
          style: TextStyle(
            fontFamily: 'Montserrat',
            fontSize: 36,
            fontWeight: FontWeight.w700,
            color: Colors.black,
            height: 43 / 36,
            letterSpacing: 0,
          ),
        ),
        Text(
          'account',
          style: TextStyle(
            fontFamily: 'Montserrat',
            fontSize: 36,
            fontWeight: FontWeight.w700,
            color: Colors.black,
            height: 43 / 36,
            letterSpacing: 0,
          ),
        ),
      ],
    );
  }

  Widget _buildSignInLink() {
    return Center(
      child: RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          style: const TextStyle(
            fontFamily: 'Montserrat',
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: Colors.black,
            height: 1.0,
            letterSpacing: 0,
          ),
          children: [
            const TextSpan(text: 'I Already Have an Account '),
            WidgetSpan(
              child: GestureDetector(
                onTap: () => context.go(RoutePath.auth),
                child: const Text(
                  'Login',
                  style: TextStyle(
                    fontFamily: 'Montserrat',
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: ColorName.primary,
                    height: 1.12,
                    letterSpacing: 0,
                    decoration: TextDecoration.underline,
                    decorationStyle: TextDecorationStyle.solid,
                    decorationColor: ColorName.primary,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _handleCreateAccount(SignUpNotifier signUpNotifier) async {
    if (_formKey.currentState?.validate() ?? false) {
      await signUpNotifier.validateAndProceedToSetup(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
        confirmPassword: _confirmPasswordController.text.trim(),
      );

      if (mounted &&
          !ref.read(signUpProvider).hasAuthError &&
          ref.read(signUpProvider).validEmptyField) {
        context.go(RoutePath.setupAccount);
      }
    }
  }
}
