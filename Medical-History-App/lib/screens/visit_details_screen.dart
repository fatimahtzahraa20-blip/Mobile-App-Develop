import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/medical_models.dart';
import '../providers/medical_provider.dart';

class VisitDetailsScreen extends StatelessWidget {
  final MedicalVisit visit;
  const VisitDetailsScreen({super.key, required this.visit});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FF),
      appBar: AppBar(
        title: const Text('Visit Details', style: TextStyle(color: Color(0xFF0B1C30), fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF0B1C30)),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline, color: Colors.red),
            onPressed: () {
              Provider.of<MedicalProvider>(context, listen: false).deleteVisit(visit.id);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Visit deleted successfully')),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFF86F2E4).withOpacity(0.4),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          visit.condition,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF006F66),
                          ),
                        ),
                      ),
                      Text(
                        '${visit.date.day}/${visit.date.month}/${visit.date.year}',
                        style: const TextStyle(fontSize: 14, color: Color(0xFF757684)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    visit.doctorName,
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF0B1C30)),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.domain, size: 16, color: Color(0xFF1E40AF)),
                      const SizedBox(width: 6),
                      Text(
                        visit.hospital,
                        style: const TextStyle(fontSize: 15, color: Color(0xFF444653)),
                      ),
                    ],
                  ),
                  const Divider(height: 24),
                  const Text('Clinical Notes', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF0B1C30))),
                  const SizedBox(height: 8),
                  Text(
                    visit.notes,
                    style: const TextStyle(fontSize: 14, color: Color(0xFF444653), height: 1.5),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text('Prescribed Medicines', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF0B1C30))),
            const SizedBox(height: 12),
            if (visit.prescriptions.isEmpty)
              const Text('No medicines prescribed for this visit.', style: TextStyle(color: Color(0xFF757684)))
            else
              ...visit.prescriptions.map((med) => Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.medication, color: Color(0xFF006F66)),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(med.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                            Text('${med.dosage} · ${med.frequency}', style: const TextStyle(color: Color(0xFF444653), fontSize: 13)),
                          ],
                        ),
                      ],
                    ),
                  )),
            const SizedBox(height: 20),
            const Text('Attached Reports', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF0B1C30))),
            const SizedBox(height: 12),
            if (visit.reports.isEmpty)
              const Text('No reports attached for this visit.', style: TextStyle(color: Color(0xFF757684)))
            else
              ...visit.reports.map((rep) => Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.description, color: Color(0xFF1E40AF)),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(rep.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                              Text('${rep.type} · ${rep.size}', style: const TextStyle(color: Color(0xFF444653), fontSize: 13)),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.download, color: Color(0xFF1E40AF)),
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Downloading ${rep.title}...')),
                            );
                          },
                        ),
                      ],
                    ),
                  )),
          ],
        ),
      ),
    );
  }
}
