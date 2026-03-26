// ignore_for_file: depend_on_referenced_packages, implementation_imports
import 'package:riverpod/riverpod.dart' as notifier;

// ignore: invalid_use_of_internal_member
mixin NotifierUpdate<T> on notifier.AnyNotifier<T, T> {
  void update(T Function(T state) cb) => state = cb(state);
}
