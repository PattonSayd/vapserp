import 'package:flutter/material.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/generated/l10n.dart';

class TermsPolicyComponent extends StatelessWidget {
  const TermsPolicyComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return HighlightedText(
      textAlign: TextAlign.center,
      text: S.of(context).termsPolicy,
      highlights: [
        S.of(context).termsAndConditions,
        S.of(context).privacyPolicy,
      ],
      onTapWord: (word) {
        if (word == S.of(context).termsAndConditions) {
        } else if (word == S.of(context).privacyPolicy) {}
      },
    );
  }
}
