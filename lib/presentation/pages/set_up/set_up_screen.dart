import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:stylish_task/presentation/logic/setup_account/setup_account_notifier.dart';
import 'package:stylish_task/presentation/router/route_path.dart';
import 'package:stylish_task/presentation/widgets/common/custom_button.dart';
import 'package:stylish_task/presentation/widgets/common/custom_text_field.dart';
import 'package:stylish_task/presentation/utils/error_utils.dart';

class SetUpScreen extends ConsumerStatefulWidget {
  const SetUpScreen({super.key});

  @override
  ConsumerState<SetUpScreen> createState() => _SetUpScreenState();
}

class _SetUpScreenState extends ConsumerState<SetUpScreen> {
  final _additionalTextController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _additionalTextController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final setupAccountState = ref.watch(setupAccountProvider);
    final setupAccountNotifier = ref.read(setupAccountProvider.notifier);

    ref.listen(setupAccountProvider, (previous, next) {
      if (next.hasError && next.errorMessage != null) {
        ErrorUtils.showErrorSnackBar(context, next.errorMessage!);
        Future.delayed(const Duration(milliseconds: 100), () {
          setupAccountNotifier.clearError();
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
                  children: [_buildSetUpAccountHeader()],
                ),

                const SizedBox(height: 36),

                CustomTextField(
                  controller: _additionalTextController,
                  hintText: 'Enter any text',
                  prefixIcon: Icons.person_outline,
                  textInputAction: TextInputAction.done,
                  onChanged:
                      (value) => setupAccountNotifier.additionalText = value,
                  validator: (value) => setupAccountState.additionalTextError,
                  borderRadius: 10,
                ),

                const SizedBox(height: 31),

                CustomButton(
                  text: 'Finish',
                  isLoading: setupAccountState.hasLoading,
                  onPressed:
                      setupAccountState.validEmptyField
                          ? () => _handleFinish(setupAccountNotifier)
                          : null,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSetUpAccountHeader() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Set up',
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

  Future<void> _handleFinish(SetupAccountNotifier setupAccountNotifier) async {
    if (_formKey.currentState?.validate() ?? false) {
      await setupAccountNotifier.createAccountWithText(
        additionalText: _additionalTextController.text.trim(),
      );

      if (mounted && ref.read(setupAccountProvider).isAccountCreated) {
        context.go(RoutePath.home);
      }
    }
  }
}
