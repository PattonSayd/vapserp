// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service_item_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ServiceItemNotifier)
const serviceItemProvider = ServiceItemNotifierFamily._();

final class ServiceItemNotifierProvider
    extends
        $AsyncNotifierProvider<
          ServiceItemNotifier,
          PaginatedData<ServiceItemVm>
        > {
  const ServiceItemNotifierProvider._({
    required ServiceItemNotifierFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'serviceItemProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$serviceItemNotifierHash();

  @override
  String toString() {
    return r'serviceItemProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ServiceItemNotifier create() => ServiceItemNotifier();

  @override
  bool operator ==(Object other) {
    return other is ServiceItemNotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$serviceItemNotifierHash() =>
    r'b454de498208cbdf9004b895f30dd728f98a9b47';

final class ServiceItemNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          ServiceItemNotifier,
          AsyncValue<PaginatedData<ServiceItemVm>>,
          PaginatedData<ServiceItemVm>,
          FutureOr<PaginatedData<ServiceItemVm>>,
          String
        > {
  const ServiceItemNotifierFamily._()
    : super(
        retry: null,
        name: r'serviceItemProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ServiceItemNotifierProvider call(String query) =>
      ServiceItemNotifierProvider._(argument: query, from: this);

  @override
  String toString() => r'serviceItemProvider';
}

abstract class _$ServiceItemNotifier
    extends $AsyncNotifier<PaginatedData<ServiceItemVm>> {
  late final _$args = ref.$arg as String;
  String get query => _$args;

  FutureOr<PaginatedData<ServiceItemVm>> build(String query);
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(_$args);
    final ref =
        this.ref
            as $Ref<
              AsyncValue<PaginatedData<ServiceItemVm>>,
              PaginatedData<ServiceItemVm>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<PaginatedData<ServiceItemVm>>,
                PaginatedData<ServiceItemVm>
              >,
              AsyncValue<PaginatedData<ServiceItemVm>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
