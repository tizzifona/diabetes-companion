import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'core/providers.dart';
import 'core/routing/app_router.dart';
import 'core/theme/app_theme.dart';
import 'domain/profile.dart';
import 'l10n/generated/app_localizations.dart';

class DiabetesApp extends ConsumerWidget {
  const DiabetesApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileState = ref.watch(profileControllerProvider);
    final draftLocale = ref.watch(draftLocaleProvider);
    final router = ref.watch(routerProvider);
    final profile = profileState.value;
    final localeCode = draftLocale ?? profile?.localeCode ?? 'en';
    final theme = profile?.theme ?? ThemeChoice.system;
    if (profileState.isLoading && !profileState.hasValue) {
      return MaterialApp(
        theme: AppTheme.light(),
        darkTheme: AppTheme.dark(),
        themeMode: AppTheme.themeMode(theme),
        home: const Scaffold(body: Center(child: CircularProgressIndicator())),
      );
    }
    return MaterialApp.router(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      locale: Locale(localeCode),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: AppTheme.themeMode(theme),
      routerConfig: router,
      debugShowCheckedModeBanner: false,
    );
  }
}
