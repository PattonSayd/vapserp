// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CustomerNotifier)
const customerProvider = CustomerNotifierFamily._();

final class CustomerNotifierProvider
    extends $AsyncNotifierProvider<CustomerNotifier, PaginatedData<Customer>> {
  const CustomerNotifierProvider._({
    required CustomerNotifierFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'customerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$customerNotifierHash();

  @override
  String toString() {
    return r'customerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  CustomerNotifier create() => CustomerNotifier();

  @override
  bool operator ==(Object other) {
    return other is CustomerNotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$customerNotifierHash() => r'92424ee589ae99a19e25304a166c7414cfee4dd5';

final class CustomerNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          CustomerNotifier,
          AsyncValue<PaginatedData<Customer>>,
          PaginatedData<Customer>,
          FutureOr<PaginatedData<Customer>>,
          String
        > {
  const CustomerNotifierFamily._()
    : super(
        retry: null,
        name: r'customerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  CustomerNotifierProvider call(String query) =>
      CustomerNotifierProvider._(argument: query, from: this);

  @override
  String toString() => r'customerProvider';
}

abstract class _$CustomerNotifier
    extends $AsyncNotifier<PaginatedData<Customer>> {
  late final _$args = ref.$arg as String;
  String get query => _$args;

  FutureOr<PaginatedData<Customer>> build(String query);
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(_$args);
    final ref =
        this.ref
            as $Ref<
              AsyncValue<PaginatedData<Customer>>,
              PaginatedData<Customer>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PaginatedData<Customer>>,
                PaginatedData<Customer>
              >,
              AsyncValue<PaginatedData<Customer>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
