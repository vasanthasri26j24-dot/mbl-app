import 'package:material_ui/material_ui.dart';

import 'emergency_summary_screen.dart';

class EmergencyActionScreen extends StatelessWidget {
  const EmergencyActionScreen({super.key});

  static const List<Map<String, String>> _steps = [
    {
      'title': '1. Assess the Scene',
      'detail': 'Ensure the area is safe for you and the person before approaching.',
    },
    {
      'title': '2. Check Responsiveness',
      'detail': 'Tap the shoulder and shout "Are you okay?" Check for normal breathing.',
    },
    {
      'title': '3. Call Emergency Services',
      'detail': 'Dial 911 (or local emergency number) immediately and put it on speaker.',
    },
    {
      'title': '4. Provide Immediate Care',
      'detail': 'Start CPR, control bleeding, or use an epinephrine auto-injector if trained.',
    },
    {
      'title': '5. Share Medical Info',
      'detail': 'Show the responders the MedReady Medical Info & Allergy profile.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Emergency Action Guide')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          children: [
            FilledButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Dialing Emergency Services (911)...')),
                );
              },
              style: FilledButton.styleFrom(
                backgroundColor: colors.error,
                foregroundColor: colors.onError,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              icon: const Icon(Icons.call_rounded),
              label: const Text('Call Emergency (911)', style: TextStyle(fontWeight: FontWeight.w700)),
            ),
            const SizedBox(height: 20),
            Text(
              '5-Step Action Plan',
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 10),
            ..._steps.map(
              (step) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: colors.errorContainer,
                      child: Icon(Icons.priority_high_rounded, color: colors.onErrorContainer),
                    ),
                    title: Text(step['title']!, style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Text(step['detail']!),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            FilledButton.tonalIcon(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const EmergencySummaryScreen()),
              ),
              icon: const Icon(Icons.medical_information_outlined),
              label: const Text('View Emergency Medical Summary'),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
