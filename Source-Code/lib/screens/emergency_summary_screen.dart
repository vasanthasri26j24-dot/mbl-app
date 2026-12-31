import 'package:material_ui/material_ui.dart';

class EmergencySummaryScreen extends StatelessWidget {
  const EmergencySummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Emergency Medical Summary')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: colors.errorContainer,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: colors.error,
                    child: Text(
                      'O+',
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: colors.onError,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Alex Morgan',
                          style: theme.textTheme.titleLarge?.copyWith(
                            color: colors.onErrorContainer,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(
                          'Blood Type: O+ • DOB: 1994-05-14',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colors.onErrorContainer,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            _SummarySection(
              icon: Icons.warning_amber_rounded,
              title: 'Critical Allergies',
              content: 'Penicillin, Peanuts',
              accentColor: colors.error,
            ),
            const SizedBox(height: 10),
            _SummarySection(
              icon: Icons.medical_information_outlined,
              title: 'Medical Conditions',
              content: 'Mild Asthma',
              accentColor: colors.primary,
            ),
            const SizedBox(height: 10),
            _SummarySection(
              icon: Icons.medication_outlined,
              title: 'Current Medications',
              content: 'Vitamin D3 (1000 IU), Omega-3 (500 mg), Magnesium Glycinate (200 mg)',
              accentColor: colors.tertiary,
            ),
            const SizedBox(height: 16),
            Text(
              'Key Contacts',
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 10),
            Card(
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: colors.errorContainer,
                  child: Icon(Icons.emergency_outlined, color: colors.onErrorContainer),
                ),
                title: const Text('Emergency Contact', style: TextStyle(fontWeight: FontWeight.w600)),
                subtitle: const Text('Dr. Sarah Jenkins • Primary Physician\n+1 (555) 234-5678'),
                isThreeLine: true,
                trailing: IconButton(
                  icon: Icon(Icons.call_outlined, color: colors.error),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Calling Dr. Sarah Jenkins (+1 (555) 234-5678)...')),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SummarySection extends StatelessWidget {
  const _SummarySection({
    required this.icon,
    required this.title,
    required this.content,
    required this.accentColor,
  });

  final IconData icon;
  final String title;
  final String content;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: accentColor),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    content,
                    style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
