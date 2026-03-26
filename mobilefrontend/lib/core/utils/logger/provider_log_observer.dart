import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final bool _debug = !kReleaseMode && true;

final class ProviderLogObserver extends ProviderObserver {
  const ProviderLogObserver();

  @override
  void didAddProvider(ProviderObserverContext context, Object? value) {
    if (_debug) {
      debugPrint(
        '➕ ADD: ${context.providerName} -> value: $value',
      );
    }
    super.didAddProvider(context, value);
  }

  @override
  void didUpdateProvider(
    ProviderObserverContext context,
    Object? previousValue,
    Object? newValue,
  ) {
    if (_debug) {
      // debugPrint(
      //   '🔄 UPD: ${context.providerName}\n'
      //   '=> Prev: $previousValue\n'
      //   '=> Next: $newValue',
      // );
    }

    super.didUpdateProvider(context, previousValue, newValue);
  }

  @override
  void didDisposeProvider(ProviderObserverContext context) {
    if (_debug) {
      debugPrint('🗑️ DISPOSE: ${context.providerName}');
    }
    super.didDisposeProvider(context);
  }

  @override
  void providerDidFail(
    ProviderObserverContext context,
    Object error,
    StackTrace stackTrace,
  ) {
    if (_debug) {
      debugPrint(
        '❌ ERROR: ${context.providerName}\n'
        '=> Error: $error\n'
        '=> StackTrace: $stackTrace',
      );
    }
    super.providerDidFail(context, error, stackTrace);
  }
}

extension _ProviderBaseX on ProviderObserverContext {
  String get providerName =>
      ('${provider.name ?? runtimeType}${provider.isAutoDispose ? '(autoOn)' : '(autoOff)'}')
          .toString();
}
