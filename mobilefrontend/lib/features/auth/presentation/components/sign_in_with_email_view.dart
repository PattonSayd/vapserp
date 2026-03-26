import 'package:flutter/material.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/core/utils/validation/required_validator.dart';
import 'package:vaps_erp/core/utils/validation/value_validator.dart';
import 'package:vaps_erp/generated/l10n.dart';

class SignInWithEmailView extends StatefulWidget {
  const SignInWithEmailView({
    super.key,
    required this.formKey,
    required this.emailController,
    required this.passwordController,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController emailController;
  final TextEditingController passwordController;

  @override
  State<SignInWithEmailView> createState() => _SignInWithEmailViewState();
}

class _SignInWithEmailViewState extends State<SignInWithEmailView> {
  final _obscurePassword = ValueNotifier<bool>(true);
  final _focusNode = FocusNode();

  @override
  void dispose() {
    widget.emailController.clear();
    widget.passwordController.clear();
    _obscurePassword.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: widget.formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            S.of(context).email,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          AutoTextField(
            focusNode: _focusNode,
            useClearAction: true,
            textInputAction: TextInputAction.next,
            keyboardType: TextInputType.emailAddress,
            controller: widget.emailController,
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.email_outlined),
              hintText: 'example@gmail.com',
            ),
            validator: ValueValidator.combine([
              RequiredValidator.localized(context),
              // EmailValidator.localized(context),
            ]),
          ),
          const SizedBox(height: 16),
          Text(
            S.of(context).password,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          ValueListenableBuilder<bool>(
            valueListenable: _obscurePassword,
            builder: (context, value, child) {
              return AutoTextField(
                controller: widget.passwordController,
                obscureText: value,
                textInputAction: TextInputAction.done,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.lock_outline),
                  hintText: S.of(context).yourPassword,
                  suffixIcon: IconButton(
                    icon: Icon(
                      value
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                    ),
                    onPressed: () {
                      _obscurePassword.value = !value;
                    },
                  ),
                ),
                // validator: ValueValidator.combine([
                //   MinLengthValidator.localized(context, 8),
                //   PasswordValidator.localized(context),
                // ]),
              );
            },
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}
