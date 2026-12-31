import 'package:material_ui/material_ui.dart';

class MedicalInfoScreen extends StatefulWidget {
  const MedicalInfoScreen({super.key});

  @override
  State<MedicalInfoScreen> createState() => _MedicalInfoScreenState();
}

class _MedicalInfoScreenState extends State<MedicalInfoScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _isEditing = false;

  final _bloodTypeController = TextEditingController(text: 'O+');
  final _allergiesController = TextEditingController(text: 'Penicillin, Peanuts');
  final _conditionsController = TextEditingController(text: 'Mild Asthma');
  final _medicationsController = TextEditingController(text: 'Vitamin D3, Omega-3');
  final _physicianController = TextEditingController(text: 'Dr. Sarah Jenkins');

  @override
  void dispose() {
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

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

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
            const SizedBox(height: 20),
            _MedicalFieldCard(
              icon: Icons.bloodtype_outlined,
              label: 'Blood Type',
              controller: _bloodTypeController,
              isEditing: _isEditing,
              iconColor: colors.error,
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
          ],
        ),
      ),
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

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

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
