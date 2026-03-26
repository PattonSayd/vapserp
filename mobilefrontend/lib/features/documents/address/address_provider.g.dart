// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'address_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(AddressNotifier)
const addressProvider = AddressNotifierFamily._();

final class AddressNotifierProvider
    extends $AsyncNotifierProvider<AddressNotifier, PaginatedData<AddressVm>> {
  const AddressNotifierProvider._({
    required AddressNotifierFamily super.from,
    required (String, String?) super.argument,
  }) : super(
         retry: null,
         name: r'addressProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$addressNotifierHash();

  @override
  String toString() {
    return r'addressProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  AddressNotifier create() => AddressNotifier();

  @override
  bool operator ==(Object other) {
    return other is AddressNotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$addressNotifierHash() => r'02e938e2a8c1a6c0dcd4817c5d8a101491e9f4f0';

final class AddressNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          AddressNotifier,
          AsyncValue<PaginatedData<AddressVm>>,
          PaginatedData<AddressVm>,
          FutureOr<PaginatedData<AddressVm>>,
          (String, String?)
        > {
  const AddressNotifierFamily._()
    : super(
        retry: null,
        name: r'addressProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  AddressNotifierProvider call(String query, String? byCustomerId) =>
      AddressNotifierProvider._(argument: (query, byCustomerId), from: this);

  @override
  String toString() => r'addressProvider';
}

abstract class _$AddressNotifier
    extends $AsyncNotifier<PaginatedData<AddressVm>> {
  late final _$args = ref.$arg as (String, String?);
  String get query => _$args.$1;
  String? get byCustomerId => _$args.$2;

  FutureOr<PaginatedData<AddressVm>> build(String query, String? byCustomerId);
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(_$args.$1, _$args.$2);
    final ref =
        this.ref
            as $Ref<
              AsyncValue<PaginatedData<AddressVm>>,
              PaginatedData<AddressVm>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PaginatedData<AddressVm>>,
                PaginatedData<AddressVm>
              >,
              AsyncValue<PaginatedData<AddressVm>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
