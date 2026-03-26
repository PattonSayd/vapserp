// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expenses_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ExpensesNotifier)
const expensesProvider = ExpensesNotifierFamily._();

final class ExpensesNotifierProvider
    extends
        $AsyncNotifierProvider<ExpensesNotifier, PaginatedData<ExpensesVm>> {
  const ExpensesNotifierProvider._({
    required ExpensesNotifierFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'expensesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$expensesNotifierHash();

  @override
  String toString() {
    return r'expensesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ExpensesNotifier create() => ExpensesNotifier();

  @override
  bool operator ==(Object other) {
    return other is ExpensesNotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$expensesNotifierHash() => r'3de921bf576efbe44b32ee7783a3b076079ed3e3';

final class ExpensesNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          ExpensesNotifier,
          AsyncValue<PaginatedData<ExpensesVm>>,
          PaginatedData<ExpensesVm>,
          FutureOr<PaginatedData<ExpensesVm>>,
          String
        > {
  const ExpensesNotifierFamily._()
    : super(
        retry: null,
        name: r'expensesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ExpensesNotifierProvider call(String query) =>
      ExpensesNotifierProvider._(argument: query, from: this);

  @override
  String toString() => r'expensesProvider';
}

abstract class _$ExpensesNotifier
    extends $AsyncNotifier<PaginatedData<ExpensesVm>> {
  late final _$args = ref.$arg as String;
  String get query => _$args;

  FutureOr<PaginatedData<ExpensesVm>> build(String query);
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(_$args);
    final ref =
        this.ref
            as $Ref<
              AsyncValue<PaginatedData<ExpensesVm>>,
              PaginatedData<ExpensesVm>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PaginatedData<ExpensesVm>>,
                PaginatedData<ExpensesVm>
              >,
              AsyncValue<PaginatedData<ExpensesVm>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
