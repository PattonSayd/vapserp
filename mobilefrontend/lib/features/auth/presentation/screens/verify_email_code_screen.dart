import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/app/router/app_router.gr.dart';
import 'package:vaps_erp/features/shared/sliver_bar_imply.dart';
import 'package:vaps_erp/generated/l10n.dart';

@RoutePage()
class VerifyEmailCodeScreen extends StatelessWidget {
  const VerifyEmailCodeScreen({
    super.key,
    required this.email,
  });

  final String email;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: WindowsConstrainedLayout(
            child: _ContentLayout(email),
          ),
        ),
      ),
    );
  }
}

class _ContentLayout extends StatefulWidget {
  const _ContentLayout(this.email);

  final String email;

  @override
  State<_ContentLayout> createState() => _ContentLayoutState();
}

class _ContentLayoutState extends State<_ContentLayout> {
  final List<TextEditingController> _controllers = List.generate(
    6,
    (_) => TextEditingController(),
  );
  final List<FocusNode> _focusNodes = List.generate(6, (_) => FocusNode());

  @override
  void dispose() {
    for (final controller in _controllers) {
      controller.dispose();
    }
    for (final node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  void _onPinChanged(String value, int index) {
    if (value.length == 1 && index < 5) {
      _focusNodes[index + 1].requestFocus();
    } else if (value.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    }
  }

  void _submitPin(String pin) {
    debugPrint('Entered PIN: $pin');

    context.router.push(const SetNewPasswordRoute());
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return CustomScrollView(
      slivers: [
        const SliverBarImply(
          title: 'OTP Verification',
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 16),
                _sentMessage(theme),
                const SizedBox(height: 24),
                _pinputs(theme),
                const SizedBox(height: 40),
                TextLinkButton(
                  prefixText: 'Haven’t got the email yet? ',
                  actionText: 'Resend email',
                  onTap: () {},
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _pinputs(ThemeData theme) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: List.generate(6, (index) {
      return SizedBox(
        width: 48,
        child: TextField(
          controller: _controllers[index],
          focusNode: _focusNodes[index],
          keyboardType: TextInputType.number,
          textAlign: TextAlign.center,
          maxLength: 1,
          style: theme.textTheme.titleLarge,
          enableInteractiveSelection: false,
          decoration: InputDecoration(
            counterText: '',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          onChanged: (value) {
            _onPinChanged(value, index);
            if (index == 5 && value.isNotEmpty) {
              final pin = _controllers.map((c) => c.text).join();
              _submitPin(pin);
            }
          },
        ),
      );
    }),
  );

  HighlightedText _sentMessage(ThemeData theme) {
    final email = widget.email;

    return HighlightedText(
      text: S.of(context).verifyCodeWasSentToEmail(email),
      highlights: [email],
      defaultStyle: TextStyle(
        fontWeight: FontWeight.w500,
        color: theme.colorScheme.onSurface.withValues(
          alpha: 0.6,
        ),
      ),
      highlightStyle: TextStyle(
        color: theme.colorScheme.primary,
        fontWeight: FontWeight.bold,
      ),
      onTapWord: (word) {
        if (word == email) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Check your inbox!')),
          );
        }
      },
    );
  }
}
