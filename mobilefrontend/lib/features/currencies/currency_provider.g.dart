// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'currency_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CurrentCurrencyNotifier)
const currentCurrencyProvider = CurrentCurrencyNotifierProvider._();

final class CurrentCurrencyNotifierProvider
    extends $NotifierProvider<CurrentCurrencyNotifier, Currency> {
  const CurrentCurrencyNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'currentCurrencyProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$currentCurrencyNotifierHash();

  @$internal
  @override
  CurrentCurrencyNotifier create() => CurrentCurrencyNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Currency value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Currency>(value),
    );
  }
}

String _$currentCurrencyNotifierHash() =>
    r'a9c6668ae11dd1c3bcbf187aefa8273ed1809a0e';

abstract class _$CurrentCurrencyNotifier extends $Notifier<Currency> {
  Currency build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<Currency, Currency>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Currency, Currency>,
              Currency,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
