import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:vaps_erp/core/localization/app_locale.dart';
import 'package:vaps_erp/features/shared/rounded_buttons.dart';
import 'package:vaps_erp/features/settings/data/settings.dart';
import 'package:vaps_erp/generated/l10n.dart';

class LanguagePickerSheet extends StatelessWidget {
  const LanguagePickerSheet({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Wrap(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Align(
                  alignment: Alignment.centerRight,
                  child: CloseIconButton(),
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    S.of(context).chooseTheLanguage,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const _LanguagesColumn(),
                // SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LanguagesColumn extends ConsumerWidget {
  const _LanguagesColumn();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final selectedLocale = AppLocale.fromCode(
      Localizations.localeOf(context).languageCode,
    );

    return Column(
      children: AppLocale.values.map((locale) {
        return Padding(
          padding: const EdgeInsets.only(top: 12),
          child: ListTile(
            tileColor: selectedLocale == locale
                ? theme.colorScheme.primaryContainer
                : null,
            contentPadding: EdgeInsets.zero,
            leading: Padding(
              padding: const EdgeInsets.only(left: 16.0),
              child: Text(
                locale.flag,
                style: const TextStyle(fontSize: 24),
              ),
            ),
            title: Text(locale.getLanguageName(context)),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(40),
            ),
            onTap: () => ref
                .read(Settings.localeProvider.notifier)
                .set(
                  locale.code,
                ),
            trailing: Padding(
              padding: const EdgeInsets.only(right: 16),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 180),
                transitionBuilder: (child, animation) =>
                    ScaleTransition(scale: animation, child: child),
                child: Icon(
                  selectedLocale == locale
                      ? Icons.check_circle
                      : Icons.circle_outlined,
                  key: ValueKey<bool>(
                    selectedLocale == locale,
                  ), // важно для анимации
                  color: selectedLocale == locale
                      ? theme.colorScheme.primary
                      : theme.colorScheme.outline,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
