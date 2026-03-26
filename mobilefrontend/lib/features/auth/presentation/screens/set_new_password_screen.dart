import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/features/shared/sliver_bar_imply.dart';
import 'package:vaps_erp/core/utils/validation/length_validator.dart';
import 'package:vaps_erp/core/utils/validation/match_validator.dart';
import 'package:vaps_erp/core/utils/validation/password_validator.dart';
import 'package:vaps_erp/core/utils/validation/value_validator.dart';
import 'package:vaps_erp/generated/l10n.dart';

@RoutePage()
class SetNewPasswordScreen extends StatelessWidget {
  const SetNewPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Unfocus(
      child: Scaffold(
        body: SafeArea(
          child: Center(
            child: WindowsConstrainedLayout(
              child: _ContentLayout(),
            ),
          ),
        ),
      ),
    );
  }
}

class _ContentLayout extends StatefulWidget {
  const _ContentLayout();

  @override
  State<_ContentLayout> createState() => _ContentLayoutState();
}

class _ContentLayoutState extends State<_ContentLayout> {
  final _passwordController = TextEditingController();
  final _repeatPasswordController = TextEditingController();
  final _obscurePassword = ValueNotifier<bool>(true);
  final formKey = GlobalKey<FormState>();

  @override
  dispose() {
    _passwordController.dispose();
    _repeatPasswordController.dispose();
    _obscurePassword.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return CustomScrollView(
      slivers: [
        const SliverBarImply(
          title: 'Set a new password',
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 16),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Your new password must be different from your previous passwords.',
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      color: theme.colorScheme.onSurface.withValues(
                        alpha: 0.6,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Form(
                  key: formKey,
                  child: ValueListenableBuilder(
                    valueListenable: _obscurePassword,
                    builder: (context, value, child) {
                      return LabeledField(
                        label: S.of(context).password,
                        child: AutoTextField(
                          controller: _passwordController,
                          obscureText: _obscurePassword.value,
                          // inputFormatters: inputFormatters,
                          textInputAction: TextInputAction.next,
                          decoration: InputDecoration(
                            prefixIcon: const Icon(Icons.lock_outline),
                            hintText: S.of(context).yourPassword,
                            suffixIcon: IconButton(
                              icon: Icon(
                                _obscurePassword.value
                                    ? Icons.visibility
                                    : Icons.visibility_off,
                              ),
                              onPressed: () {
                                _obscurePassword.value =
                                    !_obscurePassword.value;
                              },
                            ),
                          ),
                          validator: ValueValidator.combine([
                            MinLengthValidator.localized(context, 8),
                            PasswordValidator.localized(context),
                          ]),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 16),
                ValueListenableBuilder(
                  valueListenable: _obscurePassword,
                  builder: (context, value, child) {
                    return LabeledField(
                      label: S.of(context).repeatPassword,
                      child: AutoTextField(
                        controller: _repeatPasswordController,
                        obscureText: _obscurePassword.value,
                        // inputFormatters: inputFormatters,
                        textInputAction: TextInputAction.done,
                        decoration: InputDecoration(
                          prefixIcon: const Icon(Icons.lock_outline),
                          hintText: S.of(context).yourPassword,
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscurePassword.value
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                            ),
                            onPressed: () {
                              _obscurePassword.value = !_obscurePassword.value;
                            },
                          ),
                        ),
                        validator: ValueValidator.combine([
                          MinLengthValidator.localized(context, 8),
                          PasswordValidator.localized(context),
                          MatchValidator(
                            valueToMatch: () => _passwordController.text,
                            message: S.of(context).passwordsDoNotMatch,
                          ),
                        ]),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
        SliverFillRemaining(
          hasScrollBody: false,
          child: Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: FilledButton(
                onPressed: () {
                  if (formKey.currentState?.validate() ?? false) {
                    // context.pushRoute(
                    //   VerifyEmailCodeRoute(
                    //     email: _emailController.text,
                    //   ),
                    // );
                  }
                },
                child: Text(S.of(context).resetPassword),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
