import 'package:material_ui/material_ui.dart';

class _MedicationItem {
  _MedicationItem({
    required this.name,
    required this.dosage,
    required this.schedule,
    this.usage = '',
    this.notes = '',
    this.takenToday = false,
    this.reminderEnabled = false,
    this.reminderTime = '8:30 AM',
  });

  final String name;
  String dosage;
  String schedule;
  String usage;
  String notes;
  bool takenToday;
  bool reminderEnabled;
  String reminderTime;
}

class MedicationListScreen extends StatefulWidget {
  const MedicationListScreen({super.key});

  @override
  State<MedicationListScreen> createState() => _MedicationListScreenState();
}

class _MedicationListScreenState extends State<MedicationListScreen> {
  bool _notificationsEnabled = true;

  final List<_MedicationItem> _medications = [
    _MedicationItem(
      name: 'Vitamin D3',
      dosage: '1000 IU',
      schedule: 'Daily • 8:30 AM (After breakfast)',
      usage: 'Bone & immune health',
      takenToday: true,
    ),
    _MedicationItem(
      name: 'Omega-3',
      dosage: '500 mg',
      schedule: 'Daily • 1:00 PM (With lunch)',
      usage: 'Heart & brain support',
    ),
    _MedicationItem(
      name: 'Magnesium Glycinate',
      dosage: '200 mg',
      schedule: 'Daily • 9:00 PM (Before sleep)',
      usage: 'Sleep & muscle recovery',
    ),
  ];

  void _showAddMedicationDialog() {
    final nameController = TextEditingController();
    final dosageController = TextEditingController();
    final scheduleController = TextEditingController();
    final usageController = TextEditingController();
    final notesController = TextEditingController();
    final formKey = GlobalKey<FormState>();
    String selectedUnit = 'mg';

    showDialog<void>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setDialogState) => AlertDialog(
          title: const Text('Add Medication'),
          content: Form(
            key: formKey,
            child: SingleChildScrollView(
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
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: TextFormField(
                          controller: dosageController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Dosage',
                            border: OutlineInputBorder(),
                          ),
                          validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: selectedUnit,
                          decoration: const InputDecoration(
                            labelText: 'Unit',
                            border: OutlineInputBorder(),
                          ),
                          items: const ['mg', 'IU', 'ml', 'mcg', 'tablet']
                              .map((u) => DropdownMenuItem(value: u, child: Text(u)))
                              .toList(),
                          onChanged: (v) {
                            if (v != null) setDialogState(() => selectedUnit = v);
                          },
                        ),
                      ),
                    ],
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
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: usageController,
                    decoration: const InputDecoration(
                      labelText: 'Usage / Purpose (e.g. Pain relief)',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: notesController,
                    decoration: const InputDecoration(
                      labelText: 'Dosage Instructions (optional)',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ],
              ),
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
                        dosage: '${dosageController.text.trim()} $selectedUnit',
                        schedule: scheduleController.text.trim(),
                        usage: usageController.text.trim(),
                        notes: notesController.text.trim(),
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
      ),
    ).then((_) {
      nameController.dispose();
      dosageController.dispose();
      scheduleController.dispose();
      usageController.dispose();
      notesController.dispose();
    });
  }

  void _showEditDosageDialog(_MedicationItem med) {
    final dosageController = TextEditingController(text: med.dosage);
    final scheduleController = TextEditingController(text: med.schedule);
    final usageController = TextEditingController(text: med.usage);
    final notesController = TextEditingController(text: med.notes);
    final formKey = GlobalKey<FormState>();

    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('Dosage • ${med.name}'),
        content: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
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
                    labelText: 'Schedule',
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: usageController,
                  decoration: const InputDecoration(
                    labelText: 'Usage / Purpose',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: notesController,
                  decoration: const InputDecoration(
                    labelText: 'Dosage Instructions',
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ),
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
                  med.dosage = dosageController.text.trim();
                  med.schedule = scheduleController.text.trim();
                  med.usage = usageController.text.trim();
                  med.notes = notesController.text.trim();
                });
                Navigator.of(dialogContext).pop();
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    ).then((_) {
      dosageController.dispose();
      scheduleController.dispose();
      usageController.dispose();
      notesController.dispose();
    });
  }

  Future<void> _setReminder(_MedicationItem med) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null && mounted) {
      final formatted = picked.format(context);
      setState(() {
        med.reminderEnabled = true;
        med.reminderTime = formatted;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _notificationsEnabled
                ? 'Notification scheduled for ${med.name} at $formatted'
                : 'Reminder saved for ${med.name} at $formatted (notifications muted)',
          ),
          action: SnackBarAction(
            label: 'Test',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Medicine Reminder: Time to take ${med.name} (${med.dosage})'),
                ),
              );
            },
          ),
        ),
      );
    }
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
          const SizedBox(height: 14),
          Card(
            child: SwitchListTile(
              secondary: Icon(
                _notificationsEnabled ? Icons.notifications_active_outlined : Icons.notifications_off_outlined,
                color: _notificationsEnabled ? colors.primary : colors.onSurfaceVariant,
              ),
              title: const Text('Reminder Notifications', style: TextStyle(fontWeight: FontWeight.w600)),
              subtitle: Text(_notificationsEnabled ? 'Alerts enabled for scheduled doses' : 'Notifications muted'),
              value: _notificationsEnabled,
              onChanged: (value) => setState(() => _notificationsEnabled = value),
            ),
          ),
          const SizedBox(height: 14),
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
                    subtitle: Text(
                      [
                        if (med.usage.isNotEmpty) 'Usage: ${med.usage}',
                        med.schedule,
                        if (med.reminderEnabled) 'Reminder: ${med.reminderTime}',
                        if (med.notes.isNotEmpty) med.notes,
                      ].join('\n'),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: Icon(
                            med.reminderEnabled ? Icons.alarm_on_rounded : Icons.alarm_add_outlined,
                            color: med.reminderEnabled ? colors.primary : null,
                          ),
                          tooltip: 'Set Reminder',
                          onPressed: () => _setReminder(med),
                        ),
                        IconButton(
                          icon: const Icon(Icons.edit_outlined),
                          tooltip: 'Edit Dosage',
                          onPressed: () => _showEditDosageDialog(med),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete_outline),
                          tooltip: 'Remove',
                          onPressed: () => setState(() => _medications.removeAt(index)),
                        ),
                      ],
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
