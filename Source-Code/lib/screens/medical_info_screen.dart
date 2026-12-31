import 'package:material_ui/material_ui.dart';

class _MedicalDocument {
  _MedicalDocument({
    required this.name,
    required this.category,
    required this.addedDate,
  });

  final String name;
  final String category;
  final String addedDate;
}

class _MedicalHistoryEntry {
  _MedicalHistoryEntry({
    required this.title,
    required this.date,
    required this.notes,
  });

  final String title;
  final String date;
  final String notes;
}

class MedicalInfoScreen extends StatefulWidget {
  const MedicalInfoScreen({super.key});

  @override
  State<MedicalInfoScreen> createState() => _MedicalInfoScreenState();
}

class _MedicalInfoScreenState extends State<MedicalInfoScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _isEditing = false;

  final _searchController = TextEditingController();
  String _searchQuery = '';

  final _bloodTypeController = TextEditingController(text: 'O+');
  final _allergiesController = TextEditingController(text: 'Penicillin, Peanuts');
  final _conditionsController = TextEditingController(text: 'Mild Asthma');
  final _medicationsController = TextEditingController(text: 'Vitamin D3, Omega-3');
  final _physicianController = TextEditingController(text: 'Dr. Sarah Jenkins');
  String _doctorSpecialty = 'Internal Medicine';
  String _doctorPhone = '+1 (555) 234-5678';
  String _doctorClinic = 'MedReady Health Clinic, Suite 204';

  void _editDoctorContact() {
    final specialtyController = TextEditingController(text: _doctorSpecialty);
    final phoneController = TextEditingController(text: _doctorPhone);
    final clinicController = TextEditingController(text: _doctorClinic);
    final formKey = GlobalKey<FormState>();

    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Doctor Contact Information'),
        content: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: specialtyController,
                decoration: const InputDecoration(
                  labelText: 'Specialty',
                  border: OutlineInputBorder(),
                ),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: 'Phone Number',
                  border: OutlineInputBorder(),
                ),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: clinicController,
                decoration: const InputDecoration(
                  labelText: 'Clinic / Hospital',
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
                  _doctorSpecialty = specialtyController.text.trim();
                  _doctorPhone = phoneController.text.trim();
                  _doctorClinic = clinicController.text.trim();
                });
                Navigator.of(dialogContext).pop();
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    ).then((_) {
      specialtyController.dispose();
      phoneController.dispose();
      clinicController.dispose();
    });
  }

  final List<_MedicalHistoryEntry> _history = [
    _MedicalHistoryEntry(
      title: 'Annual Health Checkup',
      date: 'Oct 2026',
      notes: 'Normal blood pressure and lab results.',
    ),
    _MedicalHistoryEntry(
      title: 'Appendectomy',
      date: 'Mar 2021',
      notes: 'Routine procedure, full recovery.',
    ),
  ];

  final List<_MedicalDocument> _documents = [
    _MedicalDocument(name: 'Health Insurance Card.pdf', category: 'Insurance', addedDate: 'Oct 2026'),
    _MedicalDocument(name: 'Blood Panel Lab Report.pdf', category: 'Lab Report', addedDate: 'Sep 2026'),
    _MedicalDocument(name: 'Vaccination Record.pdf', category: 'Immunization', addedDate: 'Jan 2026'),
  ];

  void _showAddDocumentDialog({String initialCategory = 'Lab Report', String dialogTitle = 'Add Medical Document'}) {
    final nameController = TextEditingController();
    final formKey = GlobalKey<FormState>();
    String selectedCategory = initialCategory;

    showDialog<void>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setDialogState) => AlertDialog(
          title: Text(dialogTitle),
          content: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: 'Document Name (e.g. Prescription.pdf)',
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: selectedCategory,
                  decoration: const InputDecoration(
                    labelText: 'Category',
                    border: OutlineInputBorder(),
                  ),
                  items: const ['Lab Report', 'Prescription', 'Insurance', 'Immunization', 'Other']
                      .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setDialogState(() => selectedCategory = v);
                  },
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
                    _documents.insert(
                      0,
                      _MedicalDocument(
                        name: nameController.text.trim(),
                        category: selectedCategory,
                        addedDate: 'Just now',
                      ),
                    );
                  });
                  Navigator.of(dialogContext).pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('$selectedCategory "${nameController.text.trim()}" uploaded')),
                  );
                }
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    ).then((_) => nameController.dispose());
  }

  void _showAddHistoryDialog() {
    final titleController = TextEditingController();
    final dateController = TextEditingController();
    final notesController = TextEditingController();
    final formKey = GlobalKey<FormState>();

    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Add Medical History'),
        content: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: titleController,
                decoration: const InputDecoration(
                  labelText: 'Event / Procedure',
                  border: OutlineInputBorder(),
                ),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: dateController,
                decoration: const InputDecoration(
                  labelText: 'Date (e.g. Oct 2026)',
                  border: OutlineInputBorder(),
                ),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: notesController,
                decoration: const InputDecoration(
                  labelText: 'Notes',
                  border: OutlineInputBorder(),
                ),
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
                  _history.insert(
                    0,
                    _MedicalHistoryEntry(
                      title: titleController.text.trim(),
                      date: dateController.text.trim(),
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
    ).then((_) {
      titleController.dispose();
      dateController.dispose();
      notesController.dispose();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _bloodTypeController.dispose();
    _allergiesController.dispose();
    _conditionsController.dispose();
    _medicationsController.dispose();
    _physicianController.dispose();
    super.dispose();
  }

  void _toggleEdit() {
    if (_isEditing) {
      if (_formKey.currentState?.validate() ?? false) {
        setState(() => _isEditing = false);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Medical information updated')),
        );
      }
    } else {
      setState(() => _isEditing = true);
    }
  }

  Map<String, String> _bloodGroupInfo(String bloodType) {
    final normalized = bloodType.trim().toUpperCase();
    const compatibility = <String, Map<String, String>>{
      'O-': {'donate': 'All blood types', 'receive': 'O-'},
      'O+': {'donate': 'O+, A+, B+, AB+', 'receive': 'O+, O-'},
      'A-': {'donate': 'A-, A+, AB-, AB+', 'receive': 'A-, O-'},
      'A+': {'donate': 'A+, AB+', 'receive': 'A+, A-, O+, O-'},
      'B-': {'donate': 'B-, B+, AB-, AB+', 'receive': 'B-, O-'},
      'B+': {'donate': 'B+, AB+', 'receive': 'B+, B-, O+, O-'},
      'AB-': {'donate': 'AB-, AB+', 'receive': 'AB-, A-, B-, O-'},
      'AB+': {'donate': 'AB+', 'receive': 'All blood types'},
    };
    final info = compatibility[normalized];
    final rh = normalized.endsWith('+')
        ? 'Positive (+)'
        : normalized.endsWith('-')
            ? 'Negative (-)'
            : 'Unknown';
    return {
      'rh': rh,
      'donate': info?['donate'] ?? 'Consult physician',
      'receive': info?['receive'] ?? 'Consult physician',
    };
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final bloodInfo = _bloodGroupInfo(_bloodTypeController.text);

    return SafeArea(
      child: Form(
        key: _formKey,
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
                      'Medical Info',
                      style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
                    ),
                    Text(
                      'Personal health profile',
                      style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
                    ),
                  ],
                ),
                FilledButton.tonalIcon(
                  onPressed: _toggleEdit,
                  icon: Icon(_isEditing ? Icons.check_rounded : Icons.edit_outlined),
                  label: Text(_isEditing ? 'Save' : 'Edit'),
                ),
              ],
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _searchController,
              onChanged: (value) => setState(() => _searchQuery = value.trim().toLowerCase()),
              decoration: InputDecoration(
                hintText: 'Search medical info, history, or documents...',
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear_rounded),
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _searchQuery = '');
                        },
                      )
                    : null,
                border: const OutlineInputBorder(),
                isDense: true,
              ),
            ),
            const SizedBox(height: 16),
            _MedicalFieldCard(
              icon: Icons.bloodtype_outlined,
              label: 'Blood Type',
              controller: _bloodTypeController,
              isEditing: _isEditing,
              iconColor: colors.error,
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.water_drop_outlined, color: colors.error, size: 20),
                        const SizedBox(width: 8),
                        Text(
                          'Blood Group Information',
                          style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _InfoRow(label: 'Rh Factor', value: bloodInfo['rh']!),
                    const SizedBox(height: 6),
                    _InfoRow(label: 'Can Donate To', value: bloodInfo['donate']!),
                    const SizedBox(height: 6),
                    _InfoRow(label: 'Can Receive From', value: bloodInfo['receive']!),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            _MedicalFieldCard(
              icon: Icons.warning_amber_rounded,
              label: 'Allergies',
              controller: _allergiesController,
              isEditing: _isEditing,
              iconColor: colors.tertiary,
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.medication_liquid_outlined, color: colors.error, size: 20),
                        const SizedBox(width: 8),
                        Text(
                          'Medicine Allergy Information',
                          style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: _allergiesController.text
                          .split(',')
                          .map((e) => e.trim())
                          .where((e) => e.isNotEmpty)
                          .map(
                            (allergy) => Chip(
                              avatar: Icon(Icons.block_rounded, size: 16, color: colors.error),
                              label: Text(allergy),
                              backgroundColor: colors.errorContainer.withValues(alpha: 0.45),
                              side: BorderSide.none,
                            ),
                          )
                          .toList(),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Alert: Avoid medications containing these substances. Inform your healthcare provider before any treatment.',
                      style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            _MedicalFieldCard(
              icon: Icons.medical_information_outlined,
              label: 'Medical Conditions',
              controller: _conditionsController,
              isEditing: _isEditing,
              iconColor: colors.primary,
            ),
            const SizedBox(height: 12),
            _MedicalFieldCard(
              icon: Icons.medication_outlined,
              label: 'Current Medications',
              controller: _medicationsController,
              isEditing: _isEditing,
              iconColor: colors.secondary,
            ),
            const SizedBox(height: 12),
            _MedicalFieldCard(
              icon: Icons.local_hospital_outlined,
              label: 'Primary Physician',
              controller: _physicianController,
              isEditing: _isEditing,
              iconColor: colors.primary,
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.contact_phone_outlined, color: colors.primary, size: 20),
                            const SizedBox(width: 8),
                            Text(
                              'Doctor Contact Information',
                              style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit_outlined, size: 20),
                              tooltip: 'Edit Doctor Contact',
                              onPressed: _editDoctorContact,
                            ),
                            IconButton(
                              icon: Icon(Icons.call_outlined, color: colors.primary, size: 20),
                              tooltip: 'Call Doctor',
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('Calling ${_physicianController.text} ($_doctorPhone)...')),
                                );
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    _InfoRow(label: 'Specialty', value: _doctorSpecialty),
                    const SizedBox(height: 6),
                    _InfoRow(label: 'Phone', value: _doctorPhone),
                    const SizedBox(height: 6),
                    _InfoRow(label: 'Clinic', value: _doctorClinic),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Medical History',
                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                ),
                TextButton.icon(
                  onPressed: _showAddHistoryDialog,
                  icon: const Icon(Icons.add_rounded, size: 18),
                  label: const Text('Add'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ..._history
                .where(
                  (entry) =>
                      _searchQuery.isEmpty ||
                      entry.title.toLowerCase().contains(_searchQuery) ||
                      entry.notes.toLowerCase().contains(_searchQuery) ||
                      entry.date.toLowerCase().contains(_searchQuery),
                )
                .map(
              (entry) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: colors.secondaryContainer,
                      child: Icon(Icons.history_edu_outlined, color: colors.onSecondaryContainer),
                    ),
                    title: Text(entry.title, style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Text(entry.notes.isNotEmpty ? '${entry.date} • ${entry.notes}' : entry.date),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Medical Documents',
                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                ),
                TextButton.icon(
                  onPressed: () => _showAddDocumentDialog(
                    initialCategory: 'Prescription',
                    dialogTitle: 'Upload Prescription',
                  ),
                  icon: const Icon(Icons.upload_file_outlined, size: 18),
                  label: const Text('Upload Rx'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ...List.generate(_documents.length, (index) {
              final doc = _documents[index];
              if (_searchQuery.isNotEmpty &&
                  !doc.name.toLowerCase().contains(_searchQuery) &&
                  !doc.category.toLowerCase().contains(_searchQuery)) {
                return const SizedBox.shrink();
              }
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: colors.primaryContainer,
                      child: Icon(Icons.description_outlined, color: colors.onPrimaryContainer),
                    ),
                    title: Text(doc.name, style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Text('${doc.category} • ${doc.addedDate}'),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline),
                      tooltip: 'Remove Document',
                      onPressed: () => setState(() => _documents.removeAt(index)),
                    ),
                  ),
                ),
              );
            }),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: _toggleEdit,
              icon: Icon(_isEditing ? Icons.save_outlined : Icons.edit_outlined),
              label: Text(_isEditing ? 'Save Medical Information' : 'Update Medical Information'),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
        ),
        Text(
          value,
          style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}

class _MedicalFieldCard extends StatelessWidget {
  const _MedicalFieldCard({
    required this.icon,
    required this.label,
    required this.controller,
    required this.isEditing,
    required this.iconColor,
  });

  final IconData icon;
  final String label;
  final TextEditingController controller;
  final bool isEditing;
  final Color iconColor;

  Map<String, String> _bloodGroupInfo(String bloodType) {
    final normalized = bloodType.trim().toUpperCase();
    const compatibility = <String, Map<String, String>>{
      'O-': {'donate': 'All blood types', 'receive': 'O-'},
      'O+': {'donate': 'O+, A+, B+, AB+', 'receive': 'O+, O-'},
      'A-': {'donate': 'A-, A+, AB-, AB+', 'receive': 'A-, O-'},
      'A+': {'donate': 'A+, AB+', 'receive': 'A+, A-, O+, O-'},
      'B-': {'donate': 'B-, B+, AB-, AB+', 'receive': 'B-, O-'},
      'B+': {'donate': 'B+, AB+', 'receive': 'B+, B-, O+, O-'},
      'AB-': {'donate': 'AB-, AB+', 'receive': 'AB-, A-, B-, O-'},
      'AB+': {'donate': 'AB+', 'receive': 'All blood types'},
    };
    final info = compatibility[normalized];
    final rh = normalized.endsWith('+')
        ? 'Positive (+)'
        : normalized.endsWith('-')
            ? 'Negative (-)'
            : 'Unknown';
    return {
      'rh': rh,
      'donate': info?['donate'] ?? 'Consult physician',
      'receive': info?['receive'] ?? 'Consult physician',
    };
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final bloodInfo = _bloodGroupInfo(_bloodTypeController.text);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: iconColor.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: iconColor),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: isEditing
                  ? TextFormField(
                      controller: controller,
                      decoration: InputDecoration(
                        labelText: label,
                        border: const OutlineInputBorder(),
                        isDense: true,
                      ),
                      validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          label,
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          controller.text,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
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
