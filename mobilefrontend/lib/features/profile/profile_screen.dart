import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vaps_erp/features/auth/presentation/providers/auth_state_provider.dart';

@RoutePage()
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const Expanded(child: Center(child: Text('Profile Screen'))),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: () {
                ref
                    .read(currentUserStateProvider.notifier)
                    .unAuthenticateUser();
                // ref.read(signOutControllerProvider.notifier).signOut();
              },
              child: const Text('Logout'),
            ),
          ],
        ),
      ),
    );
  }
}
