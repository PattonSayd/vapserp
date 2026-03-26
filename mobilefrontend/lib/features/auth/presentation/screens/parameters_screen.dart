import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/features/shared/sliver_bar_imply.dart';
import 'package:vaps_erp/core/utils/validation/required_validator.dart';
import 'package:vaps_erp/core/utils/validation/value_validator.dart';
import 'package:vaps_erp/generated/l10n.dart';

@RoutePage()
class ParametersScreen extends StatelessWidget {
  const ParametersScreen({super.key});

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
  final _streetController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _streetController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverBarImply(
          title: S.of(context).parameters,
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
                  _taxTypeFormComponent(),
                  const SizedBox(height: 16),
                  _currencyFormComponent(),
                  const SizedBox(height: 16),
                  _altCurrencyFormComponent(),
                  const SizedBox(height: 16),
                  _industyFormComponent(),
                  const SizedBox(height: 16),
                  _costMethodFormComponent(),
                  const SizedBox(height: 16),
                  _cityFormComponent(),
                  const SizedBox(height: 16),
                  _districtComponent(),
                  const SizedBox(height: 16),
                  _streetFormComponent(),
                  const SizedBox(height: 16),
                ],
              ),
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
                  if (_formKey.currentState?.validate() ?? false) {
                    // ref.read(responseProvider.notifier).onSaved();
                  }
                },
                child: Text(S.of(context).create),
              ),
            ),
          ),
        ),
      ],
    );
  }

  LabeledField _taxTypeFormComponent() => LabeledField(
    label: 'Tax type',
    child: DropdownTextField(
      decoration: const InputDecoration(
        hintText: 'Select tax type',
        suffixIcon: Icon(Icons.arrow_drop_down),
      ),

      options:
          // await Future.delayed(const Duration(seconds: 1));
          [
            '2%',
            '18%',
            '22%',
          ],
    ),
  );

  LabeledField _currencyFormComponent() => LabeledField(
    label: 'Main currency',
    child: DropdownTextField(
      decoration: const InputDecoration(
        hintText: 'AZN',
        suffixIcon: Icon(Icons.arrow_drop_down),
      ),
      options: [
        'AZN',
        'USD',
        'GBP',
        'EUR',
        'RUB',
        'TRY',
        'CNY',
      ],
    ),
  );

  LabeledField _altCurrencyFormComponent() => LabeledField(
    label: 'Alt currency',
    child: DropdownTextField(
      decoration: const InputDecoration(
        hintText: 'AZN',
        suffixIcon: Icon(Icons.arrow_drop_down),
      ),

      options: [
        'AZN',
        'USD',
        'GBP',
        'EUR',
        'RUB',
        'TRY',
        'CNY',
      ],
    ),
  );

  LabeledField _industyFormComponent() => LabeledField(
    label: 'Industry',
    child: DropdownTextField(
      decoration: const InputDecoration(
        hintText: 'Select industry',
        suffixIcon: Icon(Icons.arrow_drop_down),
      ),
      options: [
        'IT&Telecommunication',
        'Finance & Banking',
      ],
    ),
  );

  LabeledField _costMethodFormComponent() => LabeledField(
    label: 'Costing method',
    child: DropdownTextField(
      initialValue: 'LIFO',
      decoration: const InputDecoration(
        suffixIcon: Icon(Icons.arrow_drop_down),
      ),
      options: [
        'FIFO',
        'LIFO',
      ],
    ),
  );

  LabeledField _cityFormComponent() => LabeledField(
    label: 'City',
    child: DropdownTextField(
      initialValue: 'Baku',
      decoration: const InputDecoration(
        suffixIcon: Icon(Icons.arrow_drop_down),
      ),
      options: [
        'Baku',
        'Ganja',
        'Sumqayit',
        'Mingachevir',
        'Lankaran',
        'Sheki',
        'Nakhchivan',
        'Shamakhi',
        'Guba',
        'Gabala',
      ],
    ),
  );

  LabeledField _districtComponent() => LabeledField(
    label: 'District',
    child: DropdownTextField(
      decoration: const InputDecoration(
        hintText: 'Select district',
        suffixIcon: Icon(Icons.arrow_drop_down),
      ),
      options: [
        'Yasamal',
        'Nizami',
        'Nasimi',
        'Sabail',
        'Binagadi',
        'Khatai',
        'Surakhani',
        'Garadagh',
        'Sabunchu',
        'Qaradağ',
      ],
    ),
  );

  LabeledField _streetFormComponent() => LabeledField(
    label: 'Street',
    child: AutoTextField(
      useClearAction: true,
      controller: _streetController,
      textInputAction: TextInputAction.done,
      keyboardType: TextInputType.text,
      decoration: const InputDecoration(
        // prefixIcon: Icon(Icons.streetview),
        hintText: 'Enter street name',
        hintStyle: TextStyle(color: Colors.grey),
      ),
      validator: ValueValidator.combine([
        RequiredValidator.localized(context),
      ]),
    ),
  );
}
