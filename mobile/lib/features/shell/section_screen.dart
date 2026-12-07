import 'package:material_ui/material_ui.dart';

import '../../core/l10n_ext.dart';
import '../../widgets/safety_notice.dart';

enum AppSection { home, glucose, insulin, insights }

class SectionScreen extends StatelessWidget {
  const SectionScreen({super.key, required this.section});

  final AppSection section;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final (title, emptyTitle, emptyBody) = switch (section) {
      AppSection.home => (
        l10n.tabHome,
        l10n.homeEmptyTitle,
        l10n.homeEmptyBody,
      ),
      AppSection.glucose => (
        l10n.tabGlucose,
        l10n.glucoseEmptyTitle,
        l10n.glucoseEmptyBody,
      ),
      AppSection.insulin => (
        l10n.tabInsulin,
        l10n.insulinEmptyTitle,
        l10n.insulinEmptyBody,
      ),
      AppSection.insights => (
        l10n.tabInsights,
        l10n.insightsEmptyTitle,
        l10n.insightsEmptyBody,
      ),
    };
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        children: [
          const SafetyNotice(),
          const SizedBox(height: 20),
          Text(emptyTitle, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          Text(emptyBody, style: Theme.of(context).textTheme.bodyLarge),
        ],
      ),
    );
  }
}
