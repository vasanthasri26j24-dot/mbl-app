import 'package:material_ui/material_ui.dart';

import 'emergency_action_screen.dart';

class _FirstAidGuide {
  const _FirstAidGuide({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.steps,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final List<String> steps;
}

class _ChecklistItem {
  _ChecklistItem({required this.title, this.checked = false});

  final String title;
  bool checked;
}

class FirstAidScreen extends StatefulWidget {
  const FirstAidScreen({super.key});

  @override
  State<FirstAidScreen> createState() => _FirstAidScreenState();
}

class _FirstAidScreenState extends State<FirstAidScreen> {
  final List<_ChecklistItem> _checklist = [
    _ChecklistItem(title: 'First-aid kit & bandages', checked: true),
    _ChecklistItem(title: '72-hour water & non-perishable food'),
    _ChecklistItem(title: '7-day backup of essential medications', checked: true),
    _ChecklistItem(title: 'Flashlight & spare batteries'),
    _ChecklistItem(title: 'Written emergency contact list'),
    _ChecklistItem(title: 'Copies of medical ID & insurance documents'),
  ];

  static const List<_FirstAidGuide> _guides = [
    _FirstAidGuide(
      title: 'CPR (Adult)',
      subtitle: 'Unresponsive & not breathing normally',
      icon: Icons.favorite_outline,
      steps: [
        'Call emergency services immediately and ask for an AED if available.',
        'Place the person flat on their back on a firm surface.',
        'Push hard and fast in the center of the chest (100–120 compressions/min, ~2 inches deep).',
        'Continue without interruption until help arrives or the person shows signs of life.',
      ],
    ),
    _FirstAidGuide(
      title: 'Choking',
      subtitle: 'Blocked airway, unable to speak or cough',
      icon: Icons.air_outlined,
      steps: [
        'Ask "Are you choking?" If they cannot speak or cough, act immediately.',
        'Stand behind the person and deliver 5 firm back blows between the shoulder blades.',
        'Perform 5 abdominal thrusts (Heimlich maneuver) just above the navel.',
        'Alternate 5 back blows and 5 abdominal thrusts until the object is expelled.',
      ],
    ),
    _FirstAidGuide(
      title: 'Severe Bleeding',
      subtitle: 'Deep cut or heavy blood loss',
      icon: Icons.bloodtype_outlined,
      steps: [
        'Apply firm, direct pressure on the wound using a clean cloth or sterile bandage.',
        'Do not remove the cloth if it soaks through; add another layer on top.',
        'Elevate the injured limb above heart level if possible and safe.',
        'Seek emergency medical care immediately if bleeding does not stop.',
      ],
    ),
    _FirstAidGuide(
      title: 'Burns',
      subtitle: 'Thermal or minor chemical burns',
      icon: Icons.local_fire_department_outlined,
      steps: [
        'Cool the burn under cool (not ice-cold) running water for 10–20 minutes.',
        'Remove tight items like rings or watches before swelling begins.',
        'Cover loosely with a sterile, non-stick bandage or clean cloth.',
        'Do not apply ice, butter, or ointments, and do not pop blisters.',
      ],
    ),
    _FirstAidGuide(
      title: 'Allergic Reaction (Anaphylaxis)',
      subtitle: 'Difficulty breathing, swelling, or hives',
      icon: Icons.warning_amber_rounded,
      steps: [
        'Call emergency services immediately.',
        'If the person has an epinephrine auto-injector, help them use it on the outer thigh.',
        'Have the person lie flat with legs elevated (unless breathing is difficult).',
        'Stay with them and be ready to administer a second dose if symptoms persist after 5–15 minutes.',
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        children: [
          Text(
            'First-Aid Guide',
            style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
          ),
          Text(
            'Quick emergency reference',
            style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 16),
          Card(
            color: colors.errorContainer,
            child: InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const EmergencyActionScreen()),
              ),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    Icon(Icons.emergency_outlined, color: colors.onErrorContainer),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'In a life-threatening emergency, tap here for the Emergency Action Guide.',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onErrorContainer,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Icon(Icons.arrow_forward_ios_rounded, size: 16, color: colors.onErrorContainer),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          ..._guides.map(
            (guide) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                clipBehavior: Clip.antiAlias,
                child: ExpansionTile(
                  leading: CircleAvatar(
                    backgroundColor: colors.primaryContainer,
                    child: Icon(guide.icon, color: colors.onPrimaryContainer),
                  ),
                  title: Text(guide.title, style: const TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: Text(guide.subtitle),
                  childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  children: List.generate(
                    guide.steps.length,
                    (i) => Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${i + 1}. ',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: colors.primary,
                            ),
                          ),
                          Expanded(
                            child: Text(guide.steps[i], style: theme.textTheme.bodyMedium),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Emergency Preparedness Guidelines',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 10),
          const _PreparednessTile(
            icon: Icons.medical_services_outlined,
            title: 'Keep a 72-Hour Emergency Kit',
            subtitle: 'Pack water, non-perishable food, flashlight, spare batteries, and a first-aid kit.',
          ),
          const SizedBox(height: 8),
          const _PreparednessTile(
            icon: Icons.medication_outlined,
            title: 'Backup Medications & Records',
            subtitle: 'Maintain a 7-day supply of essential prescriptions and copies of medical/ID documents.',
          ),
          const SizedBox(height: 8),
          const _PreparednessTile(
            icon: Icons.contact_phone_outlined,
            title: 'Written Emergency Contacts',
            subtitle: 'Keep a physical list of family, primary physician, and local emergency numbers.',
          ),
          const SizedBox(height: 8),
          const _PreparednessTile(
            icon: Icons.home_outlined,
            title: 'Know Home Safety Locations',
            subtitle: 'Ensure everyone knows where fire extinguishers, exits, and utility shut-offs are.',
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Emergency Checklist',
                style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
              ),
              Text(
                '${_checklist.where((c) => c.checked).length}/${_checklist.length} ready',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: colors.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Card(
            child: Column(
              children: _checklist
                  .map(
                    (item) => CheckboxListTile(
                      value: item.checked,
                      onChanged: (value) => setState(() => item.checked = value ?? false),
                      title: Text(
                        item.title,
                        style: TextStyle(
                          decoration: item.checked ? TextDecoration.lineThrough : null,
                        ),
                      ),
                      controlAffinity: ListTileControlAffinity.leading,
                    ),
                  )
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class _PreparednessTile extends StatelessWidget {
  const _PreparednessTile({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: colors.secondaryContainer,
          child: Icon(icon, color: colors.onSecondaryContainer),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(subtitle),
      ),
    );
  }
}
