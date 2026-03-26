import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:vaps_erp/features/auth/data/auth_repository.dart';
import 'package:vaps_erp/features/auth/domain/user.dart';
import 'package:vaps_erp/features/settings/data/remote_settings_repository.dart';
import 'package:vaps_erp/features/settings/domain/remote_settins.dart';

class CurrentUser with EquatableMixin {
  final User? user;
  final RemoteSettingsBo? settings;
  const CurrentUser({this.user, this.settings});
  @override
  List<Object?> get props => [user, settings];

  CurrentUser copyWith({
    User? user,
    RemoteSettingsBo? settings,
  }) {
    return CurrentUser(
      user: user ?? this.user,
      settings: settings ?? this.settings,
    );
  }
}

final currentUserStateProvider =
    AsyncNotifierProvider<CurrentUserNotifier, CurrentUser?>(
      CurrentUserNotifier.new,
      name: 'currentUserStateProvider',
    );

class CurrentUserNotifier extends AsyncNotifier<CurrentUser?> {
  late final _authRepo = ref.read(authRepositoryProvider);
  late final _settingsRepo = ref.read(remoteSettingsRepositoryProvider);

  @override
  FutureOr<CurrentUser?> build() async {
    final user = await _authRepo.getUserData();
    final settings = await _settingsRepo.getCacheSettings();
    return CurrentUser(user: user, settings: settings);
  }

  void authenticateUser(User user) async {
    state = AsyncValue.data(CurrentUser(user: user));
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final settings = await _settingsRepo.getSettings();
      return state.value!.copyWith(settings: settings);
    });
  }

  void unAuthenticateUser() => state = const AsyncData(null);
}
