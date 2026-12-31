import 'package:material_ui/material_ui.dart';

class _HospitalItem {
  _HospitalItem({
    required this.name,
    required this.services,
    required this.address,
    required this.phone,
    this.isEmergency24x7 = true,
  });

  final String name;
  final String services;
  final String address;
  final String phone;
  final bool isEmergency24x7;
}

class HospitalInfoScreen extends StatefulWidget {
  const HospitalInfoScreen({super.key});

  @override
  State<HospitalInfoScreen> createState() => _HospitalInfoScreenState();
}

class _HospitalInfoScreenState extends State<HospitalInfoScreen> {
  final List<_HospitalItem> _hospitals = [
    _HospitalItem(
      name: 'City General Hospital',
      services: '24/7 Emergency & Trauma • ICU',
      address: '1200 Medical Center Blvd (1.4 km)',
      phone: '+1 (555) 911-4000',
    ),
    _HospitalItem(
      name: 'St. Jude Medical Center',
      services: 'Cardiology • Pediatrics • Urgent Care',
      address: '450 Oakwood Ave (3.2 km)',
      phone: '+1 (555) 340-8800',
    ),
    _HospitalItem(
      name: 'MedReady Community Clinic',
      services: 'Primary Care • Pharmacy • Lab',
      address: '88 Maple Street (0.8 km)',
      phone: '+1 (555) 234-5678',
      isEmergency24x7: false,
    ),
  ];

  void _showAddHospitalDialog() {
    final nameController = TextEditingController();
    final servicesController = TextEditingController();
    final addressController = TextEditingController();
    final phoneController = TextEditingController();
    final formKey = GlobalKey<FormState>();

    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Add Hospital / Clinic'),
        content: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: 'Hospital Name',
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: servicesController,
                  decoration: const InputDecoration(
                    labelText: 'Services / Departments',
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: addressController,
                  decoration: const InputDecoration(
                    labelText: 'Address',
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
                  _hospitals.add(
                    _HospitalItem(
                      name: nameController.text.trim(),
                      services: servicesController.text.trim(),
                      address: addressController.text.trim(),
                      phone: phoneController.text.trim(),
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
      servicesController.dispose();
      addressController.dispose();
      phoneController.dispose();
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
                    'Hospitals',
                    style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
                  ),
                  Text(
                    'Nearby & preferred care centers',
                    style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
                  ),
                ],
              ),
              FilledButton.tonalIcon(
                onPressed: _showAddHospitalDialog,
                icon: const Icon(Icons.add_rounded),
                label: const Text('Add'),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Text(
            'Emergency Helpline Numbers',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 10),
          const _HelplineTile(
            title: 'Emergency Services',
            subtitle: 'Police • Fire • Ambulance',
            number: '911',
          ),
          const SizedBox(height: 8),
          const _HelplineTile(
            title: 'Poison Control',
            subtitle: '24/7 Toxicology Helpline',
            number: '1-800-222-1222',
          ),
          const SizedBox(height: 8),
          const _HelplineTile(
            title: 'Crisis & Mental Health',
            subtitle: '24/7 Support & Counseling',
            number: '988',
          ),
          const SizedBox(height: 20),
          Text(
            'Care Centers',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 10),
          ..._hospitals.map(
            (hospital) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: hospital.isEmergency24x7
                                ? colors.errorContainer
                                : colors.primaryContainer,
                            child: Icon(
                              Icons.local_hospital_outlined,
                              color: hospital.isEmergency24x7
                                  ? colors.onErrorContainer
                                  : colors.onPrimaryContainer,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  hospital.name,
                                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                                ),
                                Text(
                                  hospital.services,
                                  style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(hospital.address, style: theme.textTheme.bodyMedium),
                      const SizedBox(height: 4),
                      Text(
                        hospital.phone,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('Opening directions to ${hospital.name}...')),
                                );
                              },
                              icon: const Icon(Icons.directions_outlined, size: 18),
                              label: const Text('Directions'),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: FilledButton.icon(
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('Calling ${hospital.name} (${hospital.phone})...')),
                                );
                              },
                              icon: const Icon(Icons.call_outlined, size: 18),
                              label: const Text('Call'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HelplineTile extends StatelessWidget {
  const _HelplineTile({
    required this.title,
    required this.subtitle,
    required this.number,
  });

  final String title;
  final String subtitle;
  final String number;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: colors.errorContainer,
          child: Icon(Icons.phone_in_talk_outlined, color: colors.onErrorContainer),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text('$subtitle • $number'),
        trailing: FilledButton.tonal(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Dialing $title ($number)...')),
            );
          },
          child: const Text('Call'),
        ),
      ),
    );
  }
}
