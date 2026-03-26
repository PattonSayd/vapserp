import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/app/router/app_router.gr.dart';
import 'package:vaps_erp/features/shared/sliver_bar_imply.dart';
import 'package:vaps_erp/core/utils/validation/email_validator.dart';
import 'package:vaps_erp/core/utils/validation/required_validator.dart';
import 'package:vaps_erp/core/utils/validation/value_validator.dart';
import 'package:vaps_erp/generated/l10n.dart';

@RoutePage()
class EmailEntryScreen extends StatelessWidget {
  const EmailEntryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Unfocus(
      child: Scaffold(
        body: SafeArea(
          child: Center(
            child: _ContentLayout(),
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
  final _emailController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  late final FormFieldValidator<String> _validators;

  @override
  dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _validators = ValueValidator.combine([
      RequiredValidator.localized(context),
      EmailValidator.localized(context),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return CustomScrollView(
      slivers: [
        SliverBarImply(
          title: S.of(context).forgotPassword,
        ),
        SliverToBoxAdapter(
          child: Center(
            child: WindowsConstrainedLayout(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(height: 16),
                    Text(
                      'Enter your email address and we’ll send you a code to reset your password.',
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        color: theme.colorScheme.onSurface.withValues(
                          alpha: 0.6,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        S.of(context).email,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Form(
                      key: formKey,
                      child: AutoTextField(
                        inputFormatters: [
                          LengthLimitingTextInputFormatter(60),
                        ],
                        useClearAction: true,
                        textInputAction: TextInputAction.done,
                        keyboardType: TextInputType.emailAddress,
                        controller: _emailController,
                        decoration: const InputDecoration(
                          prefixIcon: Icon(Icons.email_outlined),
                          hintText: 'example@gmail.com',
                          hintStyle: TextStyle(color: Colors.grey),
                        ),
                        validator: _validators,
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
          ),
        ),
        SliverFillRemaining(
          hasScrollBody: false,
          child: Align(
            alignment: Alignment.bottomCenter,
            child: WindowsConstrainedLayout(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: FilledButton(
                  onPressed: () {
                    if (formKey.currentState?.validate() ?? false) {
                      context.pushRoute(
                        VerifyEmailCodeRoute(
                          email: _emailController.text.trim(),
                        ),
                      );
                    }
                  },
                  child: Text(S.of(context).resetPassword),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
