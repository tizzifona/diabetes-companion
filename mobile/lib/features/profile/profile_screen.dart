import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n_ext.dart';
import '../../core/providers.dart';
import '../../domain/profile.dart';
import 'profile_labels.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final profile = ref.watch(profileControllerProvider).value;
    if (profile == null) {
      return const Scaffold(body: SizedBox.shrink());
    }
    return Scaffold(
      appBar: AppBar(title: Text(l10n.profileTitle)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        children: [
          Text(
            profile.displayName?.isNotEmpty == true
                ? profile.displayName!
                : l10n.signedOutLocal,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 4),
          Text(
            l10n.signedOutLocal,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 20),
          _SettingsCard(
            title: l10n.diabetesContext,
            child: RadioGroup<DiabetesMode>(
              groupValue: profile.mode,
              onChanged: (value) {
                if (value == null) return;
                ref
                    .read(profileControllerProvider.notifier)
                    .save(profile.copyWith(mode: value));
              },
              child: Column(
                children: [
                  for (final mode in DiabetesMode.values)
                    RadioListTile<DiabetesMode>(
                      value: mode,
                      title: Text(modeLabel(l10n, mode)),
                      subtitle: mode == DiabetesMode.gestational
                          ? Text(l10n.modeGestationalNote)
                          : null,
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          _SettingsCard(
            title: l10n.glucoseUnit,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.unitBody),
                RadioGroup<GlucoseUnit>(
                  groupValue: profile.glucoseUnit,
                  onChanged: (value) {
                    if (value == null) return;
                    ref
                        .read(profileControllerProvider.notifier)
                        .save(profile.copyWith(glucoseUnit: value));
                  },
                  child: Column(
                    children: [
                      for (final unit in GlucoseUnit.values)
                        RadioListTile<GlucoseUnit>(
                          value: unit,
                          title: Text(unitLabel(l10n, unit)),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _SettingsCard(
            title: l10n.language,
            child: RadioGroup<String>(
              groupValue: profile.localeCode,
              onChanged: (value) {
                if (value == null) return;
                ref.read(draftLocaleProvider.notifier).select(value);
                ref
                    .read(profileControllerProvider.notifier)
                    .save(profile.copyWith(localeCode: value));
              },
              child: Column(
                children: [
                  for (final code in supportedLocaleCodes)
                    RadioListTile<String>(
                      value: code,
                      title: Text(localeLabel(l10n, code)),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          _SettingsCard(
            title: l10n.appearance,
            child: RadioGroup<ThemeChoice>(
              groupValue: profile.theme,
              onChanged: (value) {
                if (value == null) return;
                ref
                    .read(profileControllerProvider.notifier)
                    .save(profile.copyWith(theme: value));
              },
              child: Column(
                children: [
                  for (final theme in ThemeChoice.values)
                    RadioListTile<ThemeChoice>(
                      value: theme,
                      title: Text(themeLabel(l10n, theme)),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(l10n.openGdm),
            subtitle: Text(l10n.modeGestationalNote),
            onTap: () => context.push('/gdm'),
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(l10n.openTargets),
            subtitle: Text(l10n.targetContextHelp),
            onTap: () => context.push('/targets'),
          ),
          const SizedBox(height: 12),
          Text(
            l10n.privacyTitle,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Text(l10n.privacyBody),
          const SizedBox(height: 8),
          Text(l10n.whatStaysOnDevice),
          const SizedBox(height: 24),
          OutlinedButton(
            onPressed: () => _confirmDelete(context, ref),
            style: OutlinedButton.styleFrom(
              minimumSize: const Size(64, 52),
              foregroundColor: Theme.of(context).colorScheme.error,
            ),
            child: Text(l10n.deleteLocalData),
          ),
        ],
      ),
    );
  }

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref) async {
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(l10n.deleteLocalDataTitle),
          content: Text(l10n.deleteLocalDataBody),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text(l10n.cancelAction),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text(l10n.deleteAction),
            ),
          ],
        );
      },
    );
    if (confirmed == true) {
      await ref.read(profileControllerProvider.notifier).clear();
    }
  }
}

class _SettingsCard extends StatelessWidget {
  const _SettingsCard({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            child,
          ],
        ),
      ),
    );
  }
}
