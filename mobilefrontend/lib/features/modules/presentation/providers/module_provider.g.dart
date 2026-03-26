// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'module_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ModuleNotifier)
const moduleProvider = ModuleNotifierProvider._();

final class ModuleNotifierProvider
    extends $AsyncNotifierProvider<ModuleNotifier, List<Module>> {
  const ModuleNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'moduleProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$moduleNotifierHash();

  @$internal
  @override
  ModuleNotifier create() => ModuleNotifier();
}

String _$moduleNotifierHash() => r'8567d245848fe15fe3f471ff72973f9ca9d452b1';

abstract class _$ModuleNotifier extends $AsyncNotifier<List<Module>> {
  FutureOr<List<Module>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AsyncValue<List<Module>>, List<Module>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Module>>, List<Module>>,
              AsyncValue<List<Module>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
