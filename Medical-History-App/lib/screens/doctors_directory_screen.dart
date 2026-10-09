import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/medical_provider.dart';
import 'doctor_profile_screen.dart';

class DoctorsDirectoryScreen extends StatelessWidget {
  const DoctorsDirectoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<MedicalProvider>(context);
    final doctors = provider.doctors;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FF),
      appBar: AppBar(
        title: const Text('Doctors Directory', style: TextStyle(color: Color(0xFF0B1C30), fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF0B1C30)),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: doctors.length,
        itemBuilder: (context, index) {
          final doctor = doctors[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: CircleAvatar(
                radius: 28,
                backgroundImage: NetworkImage(doctor.imageUrl),
              ),
              title: Text(doctor.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  Text(doctor.specialty, style: const TextStyle(color: Color(0xFF1E40AF), fontWeight: FontWeight.w500)),
                  const SizedBox(height: 2),
                  Text(doctor.hospital, style: const TextStyle(color: Color(0xFF757684), fontSize: 13)),
                ],
              ),
              trailing: const Icon(Icons.chevron_right, color: Color(0xFF757684)),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => DoctorProfileScreen(doctor: doctor)),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
