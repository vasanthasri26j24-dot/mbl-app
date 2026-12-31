import 'package:material_ui/material_ui.dart';

class _MedicationItem {
  _MedicationItem({
    required this.name,
    required this.dosage,
    required this.schedule,
    this.takenToday = false,
  });

  final String name;
  final String dosage;
  final String schedule;
  bool takenToday;
}

class MedicationListScreen extends StatefulWidget {
  const MedicationListScreen({super.key});

  @override
  State<MedicationListScreen> createState() => _MedicationListScreenState();
}

class _MedicationListScreenState extends State<MedicationListScreen> {
  final List<_MedicationItem> _medications = [
    _MedicationItem(
      name: 'Vitamin D3',
      dosage: '1000 IU',
      schedule: 'Daily • 8:30 AM (After breakfast)',
      takenToday: true,
    ),
    _MedicationItem(
      name: 'Omega-3',
      dosage: '500 mg',
      schedule: 'Daily • 1:00 PM (With lunch)',
    ),
    _MedicationItem(
      name: 'Magnesium Glycinate',
      dosage: '200 mg',
      schedule: 'Daily • 9:00 PM (Before sleep)',
    ),
  ];

  void _showAddMedicationDialog() {
    final nameController = TextEditingController();
    final dosageController = TextEditingController();
    final scheduleController = TextEditingController();
    final formKey = GlobalKey<FormState>();

    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Add Medication'),
        content: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Medication Name',
                  border: OutlineInputBorder(),
                ),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: dosageController,
                decoration: const InputDecoration(
                  labelText: 'Dosage (e.g. 500 mg)',
                  border: OutlineInputBorder(),
                ),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: scheduleController,
                decoration: const InputDecoration(
                  labelText: 'Schedule (e.g. Daily • 8:00 AM)',
                  border: OutlineInputBorder(),
                ),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              if (formKey.currentState?.validate() ?? false) {
                setState(() {
                  _medications.add(
                    _MedicationItem(
                      name: nameController.text.trim(),
                      dosage: dosageController.text.trim(),
                      schedule: scheduleController.text.trim(),
                    ),
                  );
                });
                Navigator.of(dialogContext).pop();
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    ).then((_) {
      nameController.dispose();
      dosageController.dispose();
      scheduleController.dispose();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Medications',
                    style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
                  ),
                  Text(
                    '${_medications.where((m) => m.takenToday).length} of ${_medications.length} taken today',
                    style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
                  ),
                ],
              ),
              FilledButton.tonalIcon(
                onPressed: _showAddMedicationDialog,
                icon: const Icon(Icons.add_rounded),
                label: const Text('Add'),
              ),
            ],
          ),
          const SizedBox(height: 18),
          if (_medications.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Icon(Icons.medication_outlined, size: 40, color: colors.onSurfaceVariant),
                    const SizedBox(height: 8),
                    Text(
                      'No medications added yet',
                      style: theme.textTheme.titleMedium,
                    ),
                  ],
                ),
              ),
            )
          else
            ...List.generate(_medications.length, (index) {
              final med = _medications[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  child: ListTile(
                    leading: Checkbox(
                      value: med.takenToday,
                      onChanged: (value) => setState(() => med.takenToday = value ?? false),
                    ),
                    title: Text(
                      '${med.name} • ${med.dosage}',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        decoration: med.takenToday ? TextDecoration.lineThrough : null,
                      ),
                    ),
                    subtitle: Text(med.schedule),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline),
                      tooltip: 'Remove',
                      onPressed: () => setState(() => _medications.removeAt(index)),
                    ),
                  ),
                ),
              );
            }),
        ],
      ),
    );
  }
}
