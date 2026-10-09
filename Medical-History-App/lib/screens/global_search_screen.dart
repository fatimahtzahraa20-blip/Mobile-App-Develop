import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/medical_provider.dart';
import 'visit_details_screen.dart';

class GlobalSearchScreen extends StatefulWidget {
  const GlobalSearchScreen({super.key});

  @override
  State<GlobalSearchScreen> createState() => _GlobalSearchScreenState();
}

class _GlobalSearchScreenState extends State<GlobalSearchScreen> {
  String query = '';

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<MedicalProvider>(context);
    final results = provider.search(query);

    final visits = results['visits'] as List;
    final doctors = results['doctors'] as List;
    final medicines = results['medicines'] as List;
    final reports = results['reports'] as List;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FF),
      appBar: AppBar(
        title: TextField(
          autofocus: true,
          onChanged: (val) => setState(() => query = val),
          decoration: const InputDecoration(
            hintText: 'Search visits, doctors, medicines...',
            border: InputBorder.none,
            hintStyle: TextStyle(color: Colors.grey),
          ),
          style: const TextStyle(fontSize: 16),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF0B1C30)),
      ),
      body: query.isEmpty
          ? const Center(
              child: Text('Type something to search across your medical history',
                  style: TextStyle(color: Color(0xFF757684))))
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                if (visits.isNotEmpty) ...[
                  const Text('Visits', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF1E40AF))),
                  const SizedBox(height: 8),
                  ...visits.map((v) => ListTile(
                        title: Text(v.doctorName),
                        subtitle: Text('${v.condition} · ${v.hospital}'),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => VisitDetailsScreen(visit: v)),
                          );
                        },
                      )),
                  const SizedBox(height: 16),
                ],
                if (doctors.isNotEmpty) ...[
                  const Text('Doctors', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF1E40AF))),
                  const SizedBox(height: 8),
                  ...doctors.map((d) => ListTile(
                        title: Text(d.name),
                        subtitle: Text('${d.specialty} · ${d.hospital}'),
                      )),
                  const SizedBox(height: 16),
                ],
                if (medicines.isNotEmpty) ...[
                  const Text('Medicines', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF1E40AF))),
                  const SizedBox(height: 8),
                  ...medicines.map((m) => ListTile(
                        title: Text(m.name),
                        subtitle: Text('${m.dosage} · ${m.frequency}'),
                      )),
                  const SizedBox(height: 16),
                ],
                if (reports.isNotEmpty) ...[
                  const Text('Reports', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF1E40AF))),
                  const SizedBox(height: 8),
                  ...reports.map((r) => ListTile(
                        title: Text(r.title),
                        subtitle: Text('${r.type} · ${r.size}'),
                      )),
                ],
                if (visits.isEmpty && doctors.isEmpty && medicines.isEmpty && reports.isEmpty)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.only(top: 40),
                      child: Text('No results found', style: TextStyle(color: Color(0xFF757684))),
                    ),
                  ),
              ],
            ),
    );
  }
}
