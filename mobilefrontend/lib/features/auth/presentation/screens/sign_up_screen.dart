import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/app/router/app_router.gr.dart';
import 'package:vaps_erp/features/shared/sliver_bar_imply.dart';
import 'package:vaps_erp/core/utils/validation/email_validator.dart';
import 'package:vaps_erp/core/utils/validation/length_validator.dart';
import 'package:vaps_erp/core/utils/validation/match_validator.dart';
import 'package:vaps_erp/core/utils/validation/password_validator.dart';
import 'package:vaps_erp/core/utils/validation/required_validator.dart';
import 'package:vaps_erp/core/utils/validation/value_validator.dart';
import 'package:vaps_erp/features/auth/presentation/components/terms_polisy_component.dart';
import 'package:vaps_erp/generated/l10n.dart';

@RoutePage()
class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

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

class _ContentLayout extends ConsumerStatefulWidget {
  const _ContentLayout();

  @override
  ConsumerState<_ContentLayout> createState() => _ContentLayoutState();
}

class _ContentLayoutState extends ConsumerState<_ContentLayout> {
  final _emailController = TextEditingController();
  final _companyController = TextEditingController();
  final _nameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _repeatPasswordController = TextEditingController();
  final _obscurePassword = ValueNotifier<bool>(true);
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    _companyController.dispose();
    _nameController.dispose();
    _passwordController.dispose();
    _repeatPasswordController.dispose();
    _obscurePassword.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverBarImply(
          title: S.of(context).signUp,
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _companyFormComponent(),
                  const SizedBox(height: 16),
                  _taxFormComponent(),
                  const SizedBox(height: 16),
                  _emailFormComponent(),
                  const SizedBox(height: 16),
                  _phoneFormComponent(),
                  const SizedBox(height: 16),
                  _nameFormComponent(),
                  const SizedBox(height: 16),
                  _passwordFormComponent(),
                  const SizedBox(height: 16),
                  _repeatPasswordComponent(),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ),
        SliverFillRemaining(
          hasScrollBody: false,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),

                child: FilledButton(
                  onPressed: () {
                    if (_formKey.currentState?.validate() ?? false) {
                      // ref.read(responseProvider.notifier).onSaved();
                      context.pushRoute(const ParametersRoute());
                    }
                  },
                  child: Text(S.of(context).create),
                ),
              ),
              const SizedBox(height: 20),
              const TermsPolicyComponent(),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ],
    );
  }

  LabeledField _companyFormComponent() => LabeledField(
    label: S.of(context).companyName,
    child: AutoTextField(
      useClearAction: true,
      // inputFormatters: inputFormatters,
      // controller: _loginController,
      textInputAction: TextInputAction.next,
      keyboardType: TextInputType.text,
      decoration: const InputDecoration(
        prefixIcon: Icon(Icons.business),
        hintText: 'Microsoft',
      ),
      validator: ValueValidator.combine([
        RequiredValidator.localized(context),
      ]),
    ),
  );

  LabeledField _taxFormComponent() => LabeledField(
    label: 'Tax number',
    child: AutoTextField(
      useClearAction: true,
      // inputFormatters: inputFormatters,
      // controller: _loginController,
      // forceErrorText: subPosition,
      textInputAction: TextInputAction.next,
      keyboardType: TextInputType.text,
      decoration: const InputDecoration(
        prefixIcon: Icon(Icons.assignment_outlined),
        hintText: 'Your tax',
      ),
      validator: ValueValidator.combine([
        RequiredValidator.localized(context),
      ]),
    ),
  );

  LabeledField _emailFormComponent() => LabeledField(
    label: S.of(context).email,
    child: AutoTextField(
      useClearAction: true,
      // inputFormatters: inputFormatters,
      // controller: _loginController,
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
  );

  LabeledField _phoneFormComponent() => LabeledField(
    label: 'Phone number',
    child: AutoTextField(
      useClearAction: true,
      // inputFormatters: inputFormatters,
      // controller: _loginController,
      textInputAction: TextInputAction.next,
      keyboardType: TextInputType.text,
      decoration: const InputDecoration(
        prefixIcon: Icon(Icons.phone_outlined),
        hintText: '+994(50) 123 45 67',
      ),
      validator: ValueValidator.combine([
        // RequiredValidator.localized(context),
      ]),
    ),
  );

  LabeledField _nameFormComponent() => LabeledField(
    label: S.of(context).yourName,
    child: AutoTextField(
      useClearAction: true,
      // inputFormatters: inputFormatters,
      // controller: _loginController,
      textInputAction: TextInputAction.next,
      keyboardType: TextInputType.text,
      decoration: const InputDecoration(
        prefixIcon: Icon(Icons.person_outline),
        hintText: 'Ali Aliyev',
      ),
      validator: ValueValidator.combine([
        RequiredValidator.localized(context),
      ]),
    ),
  );

  ValueListenableBuilder _passwordFormComponent() => ValueListenableBuilder(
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
                _obscurePassword.value = !_obscurePassword.value;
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
  );

  ValueListenableBuilder _repeatPasswordComponent() => ValueListenableBuilder(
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
              message: S.of(context).passwordsDoNotMatch,
              valueToMatch: () => _passwordController.text,
            ),
          ]),
        ),
      );
    },
  );
}
