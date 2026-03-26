import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_library/ui_library.dart';
import 'package:vaps_erp/app/router/app_router.gr.dart';
import 'package:vaps_erp/core/extensions/widget_ref_extension.dart';
import 'package:vaps_erp/features/auth/data/dtos/sign_in_with_email_request.dart';
import 'package:vaps_erp/features/auth/presentation/providers/sign_in_providers.dart';
import 'package:vaps_erp/features/shared/vaps_logo.dart';
import 'package:vaps_erp/features/auth/presentation/components/language_picker_sheet.dart';
import 'package:vaps_erp/features/auth/presentation/components/sign_in_with_domain_view.dart';
import 'package:vaps_erp/features/auth/presentation/components/sign_in_with_email_view.dart';
import 'package:vaps_erp/features/auth/presentation/components/terms_polisy_component.dart';
import 'package:vaps_erp/features/auth/presentation/models/sign_in_method.dart';
import 'package:vaps_erp/generated/l10n.dart';

const _pageDuration = Durations.medium2;
const _pageSegmentCurve = Curves.ease;

@RoutePage()
class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Unfocus(
      child: Scaffold(
        backgroundColor: theme.colorScheme.surfaceBright,
        body: const SafeArea(
          child: Center(
            child: WindowsConstrainedLayout(
              child: _ContentLayout(),
            ),
          ),
        ),
      ),
    );
  }
}

class _ContentLayout extends ConsumerStatefulWidget {
  const _ContentLayout();

  @override
  ConsumerState<_ContentLayout> createState() => _ContentLayoutState();
}

class _ContentLayoutState extends ConsumerState<_ContentLayout>
    with TickerProviderStateMixin {
  late final PageController _pageController;
  final _selectedMethod = SignInMethod.email;
  final _rememberMeNotifier = ValueNotifier(false);
  final _emailFormKey = GlobalKey<FormState>();
  final _domainFormKey = GlobalKey<FormState>();

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  late ScrollController _scrollController;
  late AnimationController _animationControllerHeader;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _selectedMethod.index);
    _animationControllerHeader = AnimationController(vsync: this, value: 1);
    _scrollController = ScrollController();
    _scrollController.addListener(_scrollListener);
  }

  _scrollListener() {
    final percent = _scrollController.offset / (200);
    if (percent <= 1) {
      double offset = _scrollController.offset;
      if (percent >= 1) offset = 0;
      _animationControllerHeader.value = 1 - offset / (200);
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    _rememberMeNotifier.dispose();
    _animationControllerHeader.dispose();
    _scrollController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onSegmentChanged(SignInMethod method) {
    HapticFeedback.mediumImpact();
    FocusManager.instance.primaryFocus?.unfocus();
    _pageController.animateToPage(
      method.index,
      duration: _pageDuration,
      curve: _pageSegmentCurve,
    );
  }

  void _onSignIn() async {
    if (SignInMethod.email == _selectedMethod) {
      if (_emailFormKey.currentState?.validate() ?? false) {
        ref
            .read(signInControllerProvider.notifier)
            .signIn(
              SignInWithEmailRequest.trim(
                _emailController.text,
                _passwordController.text,
              ),
            );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    ref.easyListen<void>(
      signInControllerProvider,
      whenData: (data) {
        context.replaceRoute(const AppearanceRoute());
      },
    );

    return CustomScrollView(
      controller: _scrollController,
      slivers: [
        SliverToBoxAdapter(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Align(
                alignment: Alignment.centerRight,
                child: _LanguageSwitherButton(),
              ),
              _animatedLogo(),
              const SizedBox(height: 40),
              _segmentedControl(),
              const SizedBox(height: 24),
              _expandedPageView(),
            ],
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                _rememberMeBox(theme),
                _forgotPassButton(),
              ],
            ),
          ),
        ),
        SliverFillRemaining(
          hasScrollBody: false,
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  const SizedBox(height: 30),
                  _primaryActionButton(),
                  const SizedBox(height: 20),
                  const TermsPolicyComponent(),
                  const SizedBox(height: 20),
                  TextLinkButton(
                    prefixText: '${S.of(context).dontHaveAnAccount} ',
                    actionText: S.of(context).signUp,
                    onTap: () => context.pushRoute(const SignUpRoute()),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  FilledButton _primaryActionButton() => FilledButton(
    style: FilledButton.styleFrom(
      splashFactory: NoSplash.splashFactory,
    ),
    onPressed: _onSignIn,
    child: Text(S.of(context).logIn),
  );

  Expanded _rememberMeBox(ThemeData theme) => Expanded(
    child: ValueListenableBuilder(
      valueListenable: _rememberMeNotifier,
      builder: (context, value, child) {
        return Theme(
          data: theme.copyWith(
            highlightColor: Colors.transparent,
          ),
          child: ListTileTheme(
            horizontalTitleGap: 0.0,
            child: CheckboxListTile(
              dense: true,
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              title: Text(
                S.of(context).rememberMe,
                style: TextStyle(
                  fontSize: 14,
                  color: theme.colorScheme.onSurface.withValues(
                    alpha: 0.8,
                  ),
                ),
              ),
              value: value,
              onChanged: (value) {
                _rememberMeNotifier.value = value ?? false;
              },
            ),
          ),
        );
      },
    ),
  );

  Expanded _forgotPassButton() => Expanded(
    child: Align(
      alignment: Alignment.centerRight,
      child: TextButton(
        onPressed: () => context.pushRoute(const EmailEntryRoute()),
        child: Text(
          textAlign: TextAlign.end,
          S.of(context).forgotPassword,
          style: const TextStyle(
            fontSize: 14,
          ),
        ),
      ),
    ),
  );

  Padding _segmentedControl() => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16),
    child: SlidingSegmentedControl<SignInMethod>(
      initialValue: _selectedMethod,
      children: {
        SignInMethod.email: Text(
          S.of(context).email,
          style: const TextStyle(fontWeight: FontWeight.w500),
        ),
        SignInMethod.domain: Text(
          S.of(context).domain,
          style: const TextStyle(fontWeight: FontWeight.w500),
        ),
      },
      isStretch: true,
      innerPadding: const EdgeInsets.all(4),
      duration: _pageDuration,
      onValueChanged: _onSegmentChanged,
    ),
  );

  AnimatedBuilder _animatedLogo() => AnimatedBuilder(
    animation: _animationControllerHeader,
    builder: (context, child) {
      return Transform.scale(
        alignment: AlignmentDirectional.center,
        scale: _animationControllerHeader.value < 0.5
            ? 0.5 * 0.4 + 0.6
            : (_animationControllerHeader.value) * 0.4 + 0.6,
        child: const VapsLogo(),
      );
    },
  );

  ExpandablePageView _expandedPageView() => ExpandablePageView(
    controller: _pageController,
    physics: const NeverScrollableScrollPhysics(),
    animationCurve: _pageSegmentCurve,
    animationDuration: _pageDuration,
    children: [
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: SignInWithEmailView(
          formKey: _emailFormKey,
          emailController: _emailController,
          passwordController: _passwordController,
        ),
      ),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: SignInWithDomainView(
          formKey: _domainFormKey,
        ),
      ),
    ],
  );
}

class _LanguageSwitherButton extends StatelessWidget {
  const _LanguageSwitherButton();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).languageCode.toUpperCase();

    final isLight = theme.brightness == Brightness.light;

    return Padding(
      padding: const EdgeInsets.only(right: 16, top: 8),
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: theme.colorScheme.shadow.withValues(
                alpha: isLight ? .1 : 1,
              ),
              blurRadius: 6,
            ),
          ],
        ),
        child: TextButton.icon(
          icon: const Icon(Icons.translate),
          label: Text(locale),
          onPressed: () => _createLanguageBottomSheet(context),
          style: TextButton.styleFrom(
            backgroundColor: theme.colorScheme.surface,
            foregroundColor: theme.colorScheme.onSurface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            minimumSize: const Size(0, 40),
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
        ),
      ),
    );
  }

  Future<dynamic> _createLanguageBottomSheet(BuildContext context) =>
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        builder: (context) {
          return const LanguagePickerSheet();
        },
      );
}
