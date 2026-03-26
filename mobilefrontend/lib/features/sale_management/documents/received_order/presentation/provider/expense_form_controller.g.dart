// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expense_form_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ExpenseFormController)
const expenseFormControllerProvider = ExpenseFormControllerProvider._();

final class ExpenseFormControllerProvider
    extends $NotifierProvider<ExpenseFormController, ExpenseFormState> {
  const ExpenseFormControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'expenseFormControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$expenseFormControllerHash();

  @$internal
  @override
  ExpenseFormController create() => ExpenseFormController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ExpenseFormState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ExpenseFormState>(value),
    );
  }
}

String _$expenseFormControllerHash() =>
    r'a7f18c2138f27c5b8bfa11b3002bb6c4432d5bfa';

abstract class _$ExpenseFormController extends $Notifier<ExpenseFormState> {
  ExpenseFormState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<ExpenseFormState, ExpenseFormState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ExpenseFormState, ExpenseFormState>,
              ExpenseFormState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
