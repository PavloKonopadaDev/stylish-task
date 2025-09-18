import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:stylish_task/generated/assets/colors.gen.dart';
import 'package:stylish_task/presentation/logic/sign_in/sign_in_notifier.dart';
import 'package:stylish_task/presentation/router/route_path.dart';
import 'package:stylish_task/presentation/widgets/common/custom_button.dart';
import 'package:stylish_task/presentation/widgets/common/custom_text_field.dart';
import 'package:stylish_task/presentation/utils/error_utils.dart';

class SignInScreen extends ConsumerStatefulWidget {
  const SignInScreen({super.key});

  @override
  ConsumerState<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends ConsumerState<SignInScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final signInState = ref.watch(signInProvider);
    final signInNotifier = ref.read(signInProvider.notifier);

    ref.listen(signInProvider, (previous, next) {
      if (next.hasAuthError && next.errorMessage != null) {
        ErrorUtils.showErrorSnackBar(context, next.errorMessage!);
        Future.delayed(const Duration(milliseconds: 100), () {
          signInNotifier.clearAuthError();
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
                  children: [_buildWelcomeHeader()],
                ),

                const SizedBox(height: 36),

                SizedBox(
                  child: CustomTextField(
                    controller: _emailController,
                    hintText: 'Email',
                    prefixIcon: Icons.person_outline,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    onChanged: (value) => signInNotifier.email = value,
                    validator: (value) => signInState.emailError,
                    borderRadius: 10,
                  ),
                ),

                const SizedBox(height: 31),
                CustomTextField(
                  controller: _passwordController,
                  hintText: 'Password',
                  prefixIcon: Icons.lock_outline,
                  suffixIcon:
                      signInState.visiblePassword
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                  obscureText: !signInState.visiblePassword,
                  textInputAction: TextInputAction.done,
                  onChanged: (value) => signInNotifier.password = value,
                  onSuffixIconTap: () => signInNotifier.visiblePassword(),
                  validator: (value) => signInState.passwordError,
                  borderRadius: 10,
                ),

                const SizedBox(height: 31),

                CustomButton(
                  text: 'Login',
                  isLoading: signInState.hasLoading,
                  onPressed:
                      signInState.validEmptyField
                          ? () => _handleLogin(signInNotifier)
                          : null,
                ),
                const SizedBox(height: 20),
                _buildSignUpLink(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildWelcomeHeader() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Welcome',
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
          'Back!',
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

  Widget _buildSignUpLink() {
    return Center(
      child: RichText(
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
            const TextSpan(text: 'Create An Account '),
            WidgetSpan(
              child: GestureDetector(
                onTap: () => context.go(RoutePath.signUp),
                child: const Text(
                  'Sign Up',
                  style: TextStyle(
                    fontFamily: 'Montserrat',
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: ColorName.primary,
                    height: 1.12,
                    letterSpacing: 0,
                    decoration: TextDecoration.underline,
                    decorationStyle: TextDecorationStyle.solid,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _handleLogin(SignInNotifier signInNotifier) async {
    if (_formKey.currentState?.validate() ?? false) {
      await signInNotifier.signInWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );

      final signInState = ref.read(signInProvider);
      if (signInState.isAuthenticated && mounted) {
        if (signInState.userData?.additionalText == null ||
            signInState.userData!.additionalText!.isEmpty) {
          context.go(RoutePath.setupAccount);
        } else {
          context.go(RoutePath.home);
        }
      }
    }
  }
}
