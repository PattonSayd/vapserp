// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'count_per_warehouse_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(colorCountsPerWarehouse)
const colorCountsPerWarehouseProvider = ColorCountsPerWarehouseFamily._();

final class ColorCountsPerWarehouseProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<CountPerWarehouse>>,
          List<CountPerWarehouse>,
          FutureOr<List<CountPerWarehouse>>
        >
    with
        $FutureModifier<List<CountPerWarehouse>>,
        $FutureProvider<List<CountPerWarehouse>> {
  const ColorCountsPerWarehouseProvider._({
    required ColorCountsPerWarehouseFamily super.from,
    required CountPerWarehouseParam super.argument,
  }) : super(
         retry: null,
         name: r'colorCountsPerWarehouseProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$colorCountsPerWarehouseHash();

  @override
  String toString() {
    return r'colorCountsPerWarehouseProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<CountPerWarehouse>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<CountPerWarehouse>> create(Ref ref) {
    final argument = this.argument as CountPerWarehouseParam;
    return colorCountsPerWarehouse(ref, param: argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ColorCountsPerWarehouseProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$colorCountsPerWarehouseHash() =>
    r'4eace59622744db13ebd74bc8cc179e6ce9b1513';

final class ColorCountsPerWarehouseFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<List<CountPerWarehouse>>,
          CountPerWarehouseParam
        > {
  const ColorCountsPerWarehouseFamily._()
    : super(
        retry: null,
        name: r'colorCountsPerWarehouseProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ColorCountsPerWarehouseProvider call({
    required CountPerWarehouseParam param,
  }) => ColorCountsPerWarehouseProvider._(argument: param, from: this);

  @override
  String toString() => r'colorCountsPerWarehouseProvider';
}

@ProviderFor(sizeCountsPerWarehouse)
const sizeCountsPerWarehouseProvider = SizeCountsPerWarehouseFamily._();

final class SizeCountsPerWarehouseProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<CountPerWarehouse>>,
          List<CountPerWarehouse>,
          FutureOr<List<CountPerWarehouse>>
        >
    with
        $FutureModifier<List<CountPerWarehouse>>,
        $FutureProvider<List<CountPerWarehouse>> {
  const SizeCountsPerWarehouseProvider._({
    required SizeCountsPerWarehouseFamily super.from,
    required CountPerWarehouseParam super.argument,
  }) : super(
         retry: null,
         name: r'sizeCountsPerWarehouseProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$sizeCountsPerWarehouseHash();

  @override
  String toString() {
    return r'sizeCountsPerWarehouseProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<CountPerWarehouse>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<CountPerWarehouse>> create(Ref ref) {
    final argument = this.argument as CountPerWarehouseParam;
    return sizeCountsPerWarehouse(ref, param: argument);
  }

  @override
  bool operator ==(Object other) {
    return other is SizeCountsPerWarehouseProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$sizeCountsPerWarehouseHash() =>
    r'e331c159b2c1dd9e1f2478dce12d70b3d167b329';

final class SizeCountsPerWarehouseFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<List<CountPerWarehouse>>,
          CountPerWarehouseParam
        > {
  const SizeCountsPerWarehouseFamily._()
    : super(
        retry: null,
        name: r'sizeCountsPerWarehouseProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  SizeCountsPerWarehouseProvider call({
    required CountPerWarehouseParam param,
  }) => SizeCountsPerWarehouseProvider._(argument: param, from: this);

  @override
  String toString() => r'sizeCountsPerWarehouseProvider';
}

@ProviderFor(colorSizeCountsPerWarehouse)
const colorSizeCountsPerWarehouseProvider =
    ColorSizeCountsPerWarehouseFamily._();

final class ColorSizeCountsPerWarehouseProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<ColorSizePerWarehouse>>,
          List<ColorSizePerWarehouse>,
          FutureOr<List<ColorSizePerWarehouse>>
        >
    with
        $FutureModifier<List<ColorSizePerWarehouse>>,
        $FutureProvider<List<ColorSizePerWarehouse>> {
  const ColorSizeCountsPerWarehouseProvider._({
    required ColorSizeCountsPerWarehouseFamily super.from,
    required CountPerWarehouseParam super.argument,
  }) : super(
         retry: null,
         name: r'colorSizeCountsPerWarehouseProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$colorSizeCountsPerWarehouseHash();

  @override
  String toString() {
    return r'colorSizeCountsPerWarehouseProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<ColorSizePerWarehouse>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<ColorSizePerWarehouse>> create(Ref ref) {
    final argument = this.argument as CountPerWarehouseParam;
    return colorSizeCountsPerWarehouse(ref, param: argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ColorSizeCountsPerWarehouseProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$colorSizeCountsPerWarehouseHash() =>
    r'f03f2ada437fb629ff823a8cfce9abad21d6145c';

final class ColorSizeCountsPerWarehouseFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<List<ColorSizePerWarehouse>>,
          CountPerWarehouseParam
        > {
  const ColorSizeCountsPerWarehouseFamily._()
    : super(
        retry: null,
        name: r'colorSizeCountsPerWarehouseProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ColorSizeCountsPerWarehouseProvider call({
    required CountPerWarehouseParam param,
  }) => ColorSizeCountsPerWarehouseProvider._(argument: param, from: this);

  @override
  String toString() => r'colorSizeCountsPerWarehouseProvider';
}
