import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:uuid/uuid.dart';

import '../../core/l10n_ext.dart';
import '../../core/providers.dart';
import '../../domain/profile.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../widgets/safety_notice.dart';
import '../profile/profile_labels.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  static const _steps = 5;
  int _step = 0;
  String _locale = 'en';
  GlucoseUnit _unit = GlucoseUnit.mmolL;
  DiabetesMode _mode = DiabetesMode.type1;
  final _name = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    final name = _name.text.trim();
    final profile = LocalProfile(
      id: const Uuid().v4(),
      displayName: name.isEmpty ? null : name,
      mode: _mode,
      glucoseUnit: _unit,
      localeCode: _locale,
      theme: ThemeChoice.system,
    );
    await ref.read(profileControllerProvider.notifier).save(profile);
  }

  void _next() {
    if (_step == _steps - 1) {
      _finish();
      return;
    }
    setState(() => _step += 1);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.stepProgress(_step + 1, _steps),
                style: text.labelLarge,
              ),
              const SizedBox(height: 8),
              LinearProgressIndicator(value: (_step + 1) / _steps),
              const SizedBox(height: 24),
              Expanded(child: _body(l10n, text)),
              if (_step > 0)
                TextButton(
                  onPressed: () => setState(() => _step -= 1),
                  child: Text(l10n.backAction),
                ),
              PrimaryButton(
                label: _step == _steps - 1
                    ? l10n.guestModeNote
                    : l10n.continueAction,
                onPressed: _next,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _body(AppLocalizations l10n, TextTheme text) {
    return switch (_step) {
      0 => ListView(
        children: [
          Text(l10n.onboardingWelcomeTitle, style: text.headlineMedium),
          const SizedBox(height: 12),
          Text(l10n.onboardingWelcomeBody),
          const SizedBox(height: 20),
          const SafetyNotice(),
        ],
      ),
      1 => _choiceList(
        title: l10n.languageTitle,
        body: l10n.languageBody,
        text: text,
        children: [
          for (final code in supportedLocaleCodes)
            _ChoiceTile(
              title: localeLabel(l10n, code),
              selected: _locale == code,
              onTap: () {
                setState(() => _locale = code);
                ref.read(draftLocaleProvider.notifier).select(code);
              },
            ),
        ],
      ),
      2 => _choiceList(
        title: l10n.unitTitle,
        body: l10n.unitBody,
        text: text,
        children: [
          _ChoiceTile(
            title: l10n.unitMmol,
            selected: _unit == GlucoseUnit.mmolL,
            onTap: () => setState(() => _unit = GlucoseUnit.mmolL),
          ),
          _ChoiceTile(
            title: l10n.unitMgdl,
            selected: _unit == GlucoseUnit.mgDl,
            onTap: () => setState(() => _unit = GlucoseUnit.mgDl),
          ),
        ],
      ),
      3 => _choiceList(
        title: l10n.modeTitle,
        body: l10n.modeBody,
        text: text,
        children: [
          for (final mode in DiabetesMode.values)
            _ChoiceTile(
              title: modeLabel(l10n, mode),
              selected: _mode == mode,
              onTap: () => setState(() => _mode = mode),
            ),
          if (_mode == DiabetesMode.gestational) ...[
            const SizedBox(height: 12),
            Text(l10n.modeGestationalNote),
          ],
        ],
      ),
      _ => ListView(
        children: [
          Text(l10n.nameTitle, style: text.headlineMedium),
          const SizedBox(height: 12),
          Text(l10n.nameBody),
          const SizedBox(height: 20),
          TextField(
            controller: _name,
            textCapitalization: TextCapitalization.words,
            decoration: InputDecoration(labelText: l10n.nameHint),
          ),
          const SizedBox(height: 20),
          Text(l10n.finishTitle, style: text.titleLarge),
          const SizedBox(height: 8),
          Text(l10n.finishBody),
        ],
      ),
    };
  }

  Widget _choiceList({
    required String title,
    required String body,
    required TextTheme text,
    required List<Widget> children,
  }) {
    return ListView(
      children: [
        Text(title, style: text.headlineMedium),
        const SizedBox(height: 12),
        Text(body),
        const SizedBox(height: 20),
        ...children,
      ],
    );
  }
}

class _ChoiceTile extends StatelessWidget {
  const _ChoiceTile({
    required this.title,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: scheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(
            color: selected ? scheme.primary : scheme.outlineVariant,
            width: selected ? 2 : 1,
          ),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 56),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  Icon(
                    selected ? Icons.check_circle : Icons.circle_outlined,
                    color: selected ? scheme.primary : scheme.outline,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
