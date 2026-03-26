// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expense_base_form_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ExpenseBaseFormController)
const expenseBaseFormControllerProvider = ExpenseBaseFormControllerProvider._();

final class ExpenseBaseFormControllerProvider
    extends $NotifierProvider<ExpenseBaseFormController, ExpenseBaseFormState> {
  const ExpenseBaseFormControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'expenseBaseFormControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$expenseBaseFormControllerHash();

  @$internal
  @override
  ExpenseBaseFormController create() => ExpenseBaseFormController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ExpenseBaseFormState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ExpenseBaseFormState>(value),
    );
  }
}

String _$expenseBaseFormControllerHash() =>
    r'3292d44988ed219f613a1b1f53453b8e0acc3a47';

abstract class _$ExpenseBaseFormController
    extends $Notifier<ExpenseBaseFormState> {
  ExpenseBaseFormState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<ExpenseBaseFormState, ExpenseBaseFormState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ExpenseBaseFormState, ExpenseBaseFormState>,
              ExpenseBaseFormState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
