import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_app/core/localization/app_localizations.dart';
import '../../domain/entities/medication.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../core/di/injection.dart';
import '../blocs/history/history_cubit.dart';

@RoutePage()
class MedicationFormScreen extends StatefulWidget {
  final Medication? medication;

  const MedicationFormScreen({super.key, this.medication});

  @override
  State<MedicationFormScreen> createState() => _MedicationFormScreenState();
}

class _MedicationFormScreenState extends State<MedicationFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _dosageController;
  late TextEditingController _freqController;
  late TextEditingController _instrController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.medication?.name);
    _dosageController = TextEditingController(text: widget.medication?.dosage);
    _freqController = TextEditingController(text: widget.medication?.frequency);
    _instrController = TextEditingController(text: widget.medication?.instructions);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _dosageController.dispose();
    _freqController.dispose();
    _instrController.dispose();
    super.dispose();
  }

  void _saveForm() {
    if (_formKey.currentState!.validate()) {
      final user = sl<AuthRepository>().getCurrentUserSync();
      final userId = user?.id ?? 'guest';

      final updated = (widget.medication ?? Medication(
        userId: userId,
        name: '',
        dosage: '',
        frequency: '',
        scannedDate: DateTime.now(),
      )).copyWith(
        name: _nameController.text,
        dosage: _dosageController.text,
        frequency: _freqController.text,
        instructions: _instrController.text,
      );

      context.read<HistoryCubit>().addOrUpdateMedication(updated);
      context.read<HistoryCubit>().loadMedications(); // Refresh
      context.router.maybePop();
      
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Medication updated successfully')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.medication == null 
            ? l.translate('save_medication') 
            : l.translate('edit_details')),
        actions: [
          IconButton(onPressed: _saveForm, icon: const Icon(Icons.check_rounded)),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _buildField(context, 'Medication Name', _nameController, Icons.medication_rounded, true),
              const SizedBox(height: 20),
              _buildField(context, 'Dosage (e.g. 500mg)', _dosageController, Icons.scale_rounded, true),
              const SizedBox(height: 20),
              _buildField(context, 'Frequency (e.g. 2 times daily)', _freqController, Icons.access_time_rounded, true),
              const SizedBox(height: 20),
              _buildField(context, 'Instructions', _instrController, Icons.description_outlined, false, maxLines: 4),
              const SizedBox(height: 48),
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: _saveForm,
                  child: Text(widget.medication == null 
                      ? l.translate('save_medication') 
                      : l.translate('update_medication')),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildField(BuildContext context, String label, TextEditingController controller, IconData icon, bool required, {int maxLines = 1}) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, size: 20),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      validator: (value) {
        if (required && (value == null || value.trim().isEmpty)) {
          return 'This field is required';
        }
        return null;
      },
    );
  }
}
