import 'package:flutter/material.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/core/utils/validation/email_validator.dart';
import 'package:vaps_erp/core/utils/validation/length_validator.dart';
import 'package:vaps_erp/core/utils/validation/required_validator.dart';
import 'package:vaps_erp/core/utils/validation/value_validator.dart';
import 'package:vaps_erp/generated/l10n.dart';

class SignInWithDomainView extends StatefulWidget {
  const SignInWithDomainView({super.key, required this.formKey});

  final GlobalKey<FormState> formKey;

  @override
  State<SignInWithDomainView> createState() => _SignInWithDomainViewState();
}

class _SignInWithDomainViewState extends State<SignInWithDomainView> {
  final _loginController = TextEditingController();
  final _passwordController = TextEditingController();
  final _domainController = TextEditingController();
  final _obscurePassword = ValueNotifier<bool>(true);

  @override
  void dispose() {
    _loginController.dispose();
    _passwordController.dispose();
    _domainController.dispose();
    _obscurePassword.dispose();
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
            S.of(context).domainOrIp,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          AutoTextField(
            useClearAction: true,
            controller: _domainController,
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.language),
              hintText: '1.1.1.1',
            ),
            validator: ValueValidator.combine([
              RequiredValidator.localized(context),
            ]),
          ),
          const SizedBox(height: 16),
          Text(
            S.of(context).email,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          AutoTextField(
            useClearAction: true,
            controller: _loginController,
            textInputAction: TextInputAction.next,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.email_outlined),
              hintText: 'example@gmail.com',
            ),
            validator: ValueValidator.combine([
              RequiredValidator.localized(context),
              EmailValidator.localized(context),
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
          ValueListenableBuilder(
            valueListenable: _obscurePassword,
            builder: (context, value, child) {
              return AutoTextField(
                controller: _passwordController,
                obscureText: _obscurePassword.value,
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
                  RequiredValidator.localized(context),
                ]),
              );
            },
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}
