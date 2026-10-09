import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/medical_models.dart';
import '../providers/medical_provider.dart';

class AddMedicalVisitScreen extends StatefulWidget {
  const AddMedicalVisitScreen({super.key});

  @override
  State<AddMedicalVisitScreen> createState() => _AddMedicalVisitScreenState();
}

class _AddMedicalVisitScreenState extends State<AddMedicalVisitScreen> {
  final _formKey = GlobalKey<FormState>();
  final _doctorController = TextEditingController();
  final _hospitalController = TextEditingController();
  final _conditionController = TextEditingController();
  final _notesController = TextEditingController();
  final _medicineController = TextEditingController();
  final _dosageController = TextEditingController();

  DateTime _selectedDate = DateTime.now();
  bool _isFollowUp = false;

  @override
  void dispose() {
    _doctorController.dispose();
    _hospitalController.dispose();
    _conditionController.dispose();
    _notesController.dispose();
    _medicineController.dispose();
    _dosageController.dispose();
    super.dispose();
  }

  void _saveVisit() {
    if (_formKey.currentState!.validate()) {
      final newVisit = MedicalVisit(
        id: 'visit_${DateTime.now().millisecondsSinceEpoch}',
        doctorName: _doctorController.text.trim(),
        hospital: _hospitalController.text.trim(),
        condition: _conditionController.text.trim(),
        date: _selectedDate,
        notes: _notesController.text.trim(),
        prescriptions: _medicineController.text.isNotEmpty
            ? [
                MedicineItem(
                  id: 'med_${DateTime.now().millisecondsSinceEpoch}',
                  name: _medicineController.text.trim(),
                  dosage: _dosageController.text.isEmpty ? '1 tablet' : _dosageController.text.trim(),
                  frequency: 'As prescribed',
                  duration: '30 days',
                  startDate: DateTime.now(),
                )
              ]
            : [],
        reports: [],
        isFollowUp: _isFollowUp,
        followUpDate: _isFollowUp ? DateTime.now().add(const Duration(days: 7)) : null,
      );

      Provider.of<MedicalProvider>(context, listen: false).addVisit(newVisit);
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Medical visit added successfully!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FF),
      appBar: AppBar(
        title: const Text('Add Medical Visit', style: TextStyle(color: Color(0xFF0B1C30), fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF0B1C30)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Encounter Details', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF0B1C30))),
              const SizedBox(height: 16),
              TextFormField(
                controller: _doctorController,
                decoration: InputDecoration(
                  labelText: 'Doctor Name',
                  hintText: 'e.g., Dr. Ahmed Khan',
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
                validator: (val) => val == null || val.isEmpty ? 'Please enter doctor name' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _hospitalController,
                decoration: InputDecoration(
                  labelText: 'Hospital / Clinic',
                  hintText: 'e.g., City Medical Hospital',
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
                validator: (val) => val == null || val.isEmpty ? 'Please enter hospital name' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _conditionController,
                decoration: InputDecoration(
                  labelText: 'Condition / Diagnosis',
                  hintText: 'e.g., Hypertension Consultation',
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
                validator: (val) => val == null || val.isEmpty ? 'Please enter condition' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _notesController,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: 'Clinical Notes',
                  hintText: 'Enter symptoms, doctor recommendations...',
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
              const SizedBox(height: 24),
              const Text('Prescription (Optional)', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF0B1C30))),
              const SizedBox(height: 16),
              TextFormField(
                controller: _medicineController,
                decoration: InputDecoration(
                  labelText: 'Medicine Name',
                  hintText: 'e.g., Atorvastatin 20mg',
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _dosageController,
                decoration: InputDecoration(
                  labelText: 'Dosage / Frequency',
                  hintText: 'e.g., 1 tablet once daily',
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
              const SizedBox(height: 24),
              SwitchListTile(
                title: const Text('Schedule Follow-up', style: TextStyle(fontWeight: FontWeight.bold)),
                value: _isFollowUp,
                onChanged: (val) => setState(() => _isFollowUp = val),
                activeColor: const Color(0xFF1E40AF),
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _saveVisit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1E40AF),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text('Save Medical Visit', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
