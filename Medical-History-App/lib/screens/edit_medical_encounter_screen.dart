import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/medical_models.dart';
import '../providers/medical_provider.dart';

class EditMedicalEncounterScreen extends StatefulWidget {
  final MedicalVisit visit;
  const EditMedicalEncounterScreen({super.key, required this.visit});

  @override
  State<EditMedicalEncounterScreen> createState() => _EditMedicalEncounterScreenState();
}

class _EditMedicalEncounterScreenState extends State<EditMedicalEncounterScreen> {
  late final TextEditingController _doctorController;
  late final TextEditingController _hospitalController;
  late final TextEditingController _conditionController;
  late final TextEditingController _notesController;

  @override
  void initState() {
    super.initState();
    _doctorController = TextEditingController(text: widget.visit.doctorName);
    _hospitalController = TextEditingController(text: widget.visit.hospital);
    _conditionController = TextEditingController(text: widget.visit.condition);
    _notesController = TextEditingController(text: widget.visit.notes);
  }

  @override
  void dispose() {
    _doctorController.dispose();
    _hospitalController.dispose();
    _conditionController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _updateVisit() {
    final updated = MedicalVisit(
      id: widget.visit.id,
      doctorName: _doctorController.text.trim(),
      hospital: _hospitalController.text.trim(),
      condition: _conditionController.text.trim(),
      date: widget.visit.date,
      notes: _notesController.text.trim(),
      prescriptions: widget.visit.prescriptions,
      reports: widget.visit.reports,
      isFollowUp: widget.visit.isFollowUp,
      followUpDate: widget.visit.followUpDate,
    );

    Provider.of<MedicalProvider>(context, listen: false).updateVisit(updated);
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Medical encounter updated successfully!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FF),
      appBar: AppBar(
        title: const Text('Edit Medical Encounter', style: TextStyle(color: Color(0xFF0B1C30), fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF0B1C30)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Update Encounter Details', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF0B1C30))),
            const SizedBox(height: 16),
            TextField(
              controller: _doctorController,
              decoration: InputDecoration(
                labelText: 'Doctor Name',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _hospitalController,
              decoration: InputDecoration(
                labelText: 'Hospital / Clinic',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _conditionController,
              decoration: InputDecoration(
                labelText: 'Condition / Diagnosis',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _notesController,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: 'Clinical Notes',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _updateVisit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1E40AF),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('Update Encounter', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
