import 'dart:convert';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/medical_models.dart';

class MedicalRepository {
  final List<MedicalVisit> _visits = [];
  final List<Doctor> _doctors = [];
  final List<MedicineItem> _medicines = [];
  final List<ReportItem> _reports = [];
  AppSettings _settings = AppSettings(
    darkMode: false,
    googleDriveSyncEnabled: true,
    lastSyncedTime: DateTime.now().subtract(const Duration(minutes: 10)),
    notificationsEnabled: true,
  );

  bool _isSupabaseConnected = false;

  Future<void> initData() async {
    try {
      final client = Supabase.instance.client;
      // Test fetching doctors from Supabase
      final docRes = await client.from('doctors').select();
      if (docRes != null) {
        _isSupabaseConnected = true;
        _doctors.clear();
        _doctors.addAll((docRes as List).map((json) => Doctor(
          id: json['id'],
          name: json['name'],
          specialty: json['specialty'],
          hospital: json['hospital'],
          phone: json['phone'] ?? '',
          imageUrl: json['image_url'] ?? '',
          rating: (json['rating'] as num?)?.toDouble() ?? 5.0,
          consultationCount: json['consultation_count'] ?? 0,
        )));

        // Fetch visits
        final visitRes = await client.from('medical_visits').select('''
          *,
          visit_medicines(medicines(*)),
          visit_reports(reports(*))
        ''').order('date', ascending: false);

        _visits.clear();
        _visits.addAll((visitRes as List).map((json) {
          final meds = (json['visit_medicines'] as List?)
              ?.map((vm) => MedicineItem.fromJson(vm['medicines']))
              .toList() ?? [];

          final reps = (json['visit_reports'] as List?)
              ?.map((vr) => ReportItem.fromJson(vr['reports']))
              .toList() ?? [];

          return MedicalVisit(
            id: json['id'],
            doctorName: json['doctor_name'],
            hospital: json['hospital'],
            condition: json['condition'],
            date: DateTime.parse(json['date']),
            notes: json['notes'] ?? '',
            prescriptions: meds,
            reports: reps,
            isFollowUp: json['is_follow_up'] ?? false,
            followUpDate: json['follow_up_date'] != null 
                ? DateTime.parse(json['follow_up_date']) 
                : null,
          );
        }));

        // Fetch medicines
        final medRes = await client.from('medicines').select();
        _medicines.clear();
        _medicines.addAll((medRes as List).map((m) => MedicineItem(
          id: m['id'],
          name: m['name'],
          dosage: m['dosage'],
          frequency: m['frequency'],
          duration: m['duration'],
          startDate: DateTime.parse(m['start_date']),
        )));

        // Fetch reports
        final repRes = await client.from('reports').select();
        _reports.clear();
        _reports.addAll((repRes as List).map((r) => ReportItem(
          id: r['id'],
          title: r['title'],
          type: r['type'],
          date: DateTime.parse(r['date']),
          size: r['size'],
          fileUrl: r['file_url'],
        )));

        return;
      }
    } catch (e) {
      // Fallback to seed data if Supabase tables are empty or unconfigured
    }

    _initSeedData();
  }

  void _initSeedData() {
    if (_doctors.isNotEmpty) return;
    // Seed Doctors matching UI mockups
    _doctors.addAll([
      Doctor(
        id: 'doc_1',
        name: 'Dr. Ahmed Khan',
        specialty: 'Cardiology Consultation',
        hospital: 'City Medical Hospital · Wing B',
        phone: '+1 (555) 234-5678',
        imageUrl: 'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=400',
        rating: 4.9,
        consultationCount: 12,
      ),
      Doctor(
        id: 'doc_2',
        name: 'Dr. Sarah Jenkins',
        specialty: 'Internal Medicine & Endocrinology',
        hospital: 'Metropolitan Health Center',
        phone: '+1 (555) 987-6543',
        imageUrl: 'https://images.unsplash.com/photo-1594824813576-96a927d3c5f6?w=400',
        rating: 4.8,
        consultationCount: 8,
      ),
      Doctor(
        id: 'doc_3',
        name: 'Dr. Michael Chen',
        specialty: 'Pulmonology & Allergy',
        hospital: 'St. Jude Medical Plaza',
        phone: '+1 (555) 456-7890',
        imageUrl: 'https://images.unsplash.com/photo-1537368910025-700350fe46c7?w=400',
        rating: 4.9,
        consultationCount: 6,
      ),
      Doctor(
        id: 'doc_4',
        name: 'Dr. Emily Ross',
        specialty: 'Dermatology & Clinical Immunology',
        hospital: 'Advanced Care Clinic',
        phone: '+1 (555) 321-0987',
        imageUrl: 'https://images.unsplash.com/photo-1559839734-2b71ea197ec2?w=400',
        rating: 4.7,
        consultationCount: 4,
      ),
      Doctor(
        id: 'doc_5',
        name: 'Dr. Robert Taylor',
        specialty: 'Orthopedic Surgery',
        hospital: 'OrthoCare Specialty Center',
        phone: '+1 (555) 654-3210',
        imageUrl: 'https://images.unsplash.com/photo-1612349317150-e413f6a5b16d?w=400',
        rating: 4.9,
        consultationCount: 5,
      ),
    ]);

    // Seed Medicines
    _medicines.addAll([
      MedicineItem(
        id: 'med_1',
        name: 'Atorvastatin 20mg',
        dosage: '1 tablet',
        frequency: 'Once daily at night',
        duration: '90 days',
        startDate: DateTime.now().subtract(const Duration(days: 10)),
      ),
      MedicineItem(
        id: 'med_2',
        name: 'Lisinopril 10mg',
        dosage: '1 tablet',
        frequency: 'Morning with water',
        duration: '30 days',
        startDate: DateTime.now().subtract(const Duration(days: 5)),
      ),
      MedicineItem(
        id: 'med_3',
        name: 'Amoxicillin 500mg',
        dosage: '1 capsule',
        frequency: 'Every 8 hours',
        duration: '7 days',
        startDate: DateTime.now().subtract(const Duration(days: 6)),
      ),
      MedicineItem(
        id: 'med_4',
        name: 'Montelukast 10mg',
        dosage: '1 tablet',
        frequency: 'Once daily before bed',
        duration: '30 days',
        startDate: DateTime.now().subtract(const Duration(days: 15)),
      ),
    ]);

    // Seed Reports
    _reports.addAll([
      ReportItem(
        id: 'rep_1',
        title: 'Comprehensive Lipid Profile',
        type: 'Blood Test',
        date: DateTime.now().subtract(const Duration(days: 6)),
        size: '2.4 MB',
        fileUrl: 'https://example.com/lipid_profile.pdf',
      ),
      ReportItem(
        id: 'rep_2',
        title: 'Chest X-Ray PA View',
        type: 'Radiology',
        date: DateTime.now().subtract(const Duration(days: 20)),
        size: '14.1 MB',
        fileUrl: 'https://example.com/chest_xray.pdf',
      ),
      ReportItem(
        id: 'rep_3',
        title: 'Electrocardiogram (ECG)',
        type: 'Cardiology',
        date: DateTime.now().subtract(const Duration(days: 6)),
        size: '4.8 MB',
        fileUrl: 'https://example.com/ecg_report.pdf',
      ),
      ReportItem(
        id: 'rep_4',
        title: 'Complete Blood Count (CBC)',
        type: 'Blood Test',
        date: DateTime.now().subtract(const Duration(days: 40)),
        size: '1.2 MB',
        fileUrl: 'https://example.com/cbc.pdf',
      ),
    ]);

    // Seed Visits
    _visits.addAll([
      MedicalVisit(
        id: 'visit_1',
        doctorName: 'Dr. Ahmed Khan',
        hospital: 'City Medical Hospital',
        condition: 'Viral Infection',
        date: DateTime.now().subtract(const Duration(days: 6)),
        notes: 'Patient presented with mild fever, sore throat, and fatigue. Prescribed antibiotics and rest.',
        prescriptions: [_medicines[2]],
        reports: [_reports[0], _reports[2]],
        isFollowUp: true,
        followUpDate: DateTime.now().add(const Duration(days: 1)),
      ),
      MedicalVisit(
        id: 'visit_2',
        doctorName: 'Dr. Sarah Jenkins',
        hospital: 'Metropolitan Health Center',
        condition: 'Annual Physical Checkup',
        date: DateTime.now().subtract(const Duration(days: 35)),
        notes: 'Routine blood pressure and metabolic screening. All vital parameters within normal ranges.',
        prescriptions: [_medicines[0], _medicines[1]],
        reports: [_reports[3]],
        isFollowUp: false,
      ),
      MedicalVisit(
        id: 'visit_3',
        doctorName: 'Dr. Michael Chen',
        hospital: 'St. Jude Medical Plaza',
        condition: 'Seasonal Bronchitis',
        date: DateTime.now().subtract(const Duration(days: 60)),
        notes: 'Persistent dry cough due to allergen exposure. Inhaler and anti-inflammatory prescribed.',
        prescriptions: [_medicines[3]],
        reports: [_reports[1]],
        isFollowUp: false,
      ),
    ]);
  }

  // Getters
  List<MedicalVisit> get visits => List.unmodifiable(_visits);
  List<Doctor> get doctors => List.unmodifiable(_doctors);
  List<MedicineItem> get medicines => List.unmodifiable(_medicines);
  List<ReportItem> get reports => List.unmodifiable(_reports);
  AppSettings get settings => _settings;

  int get doctorCount => _doctors.length;
  int get visitCount => _visits.length;
  int get medicineCount => _medicines.length;
  int get reportCount => _reports.length;

  // CRUD Operations with Supabase sync
  Future<void> addVisit(MedicalVisit visit) async {
    _visits.insert(0, visit);
    for (var med in visit.prescriptions) {
      if (!_medicines.any((m) => m.id == med.id)) {
        _medicines.add(med);
      }
    }
    for (var rep in visit.reports) {
      if (!_reports.any((r) => r.id == rep.id)) {
        _reports.add(rep);
      }
    }

    if (_isSupabaseConnected) {
      try {
        final client = Supabase.instance.client;
        final visitRes = await client.from('medical_visits').insert({
          'doctor_name': visit.doctorName,
          'hospital': visit.hospital,
          'condition': visit.condition,
          'date': visit.date.toIso8601String(),
          'notes': visit.notes,
          'is_follow_up': visit.isFollowUp,
          'follow_up_date': visit.followUpDate?.toIso8601String(),
        }).select().single();

        final String visitId = visitRes['id'];

        for (var med in visit.prescriptions) {
          final medRes = await client.from('medicines').insert({
            'name': med.name,
            'dosage': med.dosage,
            'frequency': med.frequency,
            'duration': med.duration,
            'start_date': med.startDate.toIso8601String(),
          }).select().single();

          await client.from('visit_medicines').insert({
            'visit_id': visitId,
            'medicine_id': medRes['id'],
          });
        }

        for (var rep in visit.reports) {
          final repRes = await client.from('reports').insert({
            'title': rep.title,
            'type': rep.type,
            'date': rep.date.toIso8601String(),
            'size': rep.size,
            'file_url': rep.fileUrl,
          }).select().single();

          await client.from('visit_reports').insert({
            'visit_id': visitId,
            'report_id': repRes['id'],
          });
        }
      } catch (e) {
        // Fallback or log error
      }
    }
  }

  Future<void> updateVisit(MedicalVisit updatedVisit) async {
    int index = _visits.indexWhere((v) => v.id == updatedVisit.id);
    if (index != -1) {
      _visits[index] = updatedVisit;
      if (_isSupabaseConnected) {
        try {
          await Supabase.instance.client.from('medical_visits').update({
            'doctor_name': updatedVisit.doctorName,
            'hospital': updatedVisit.hospital,
            'condition': updatedVisit.condition,
            'date': updatedVisit.date.toIso8601String(),
            'notes': updatedVisit.notes,
            'is_follow_up': updatedVisit.isFollowUp,
            'follow_up_date': updatedVisit.followUpDate?.toIso8601String(),
          }).eq('id', updatedVisit.id);
        } catch (_) {}
      }
    }
  }

  Future<void> deleteVisit(String id) async {
    _visits.removeWhere((v) => v.id == id);
    if (_isSupabaseConnected) {
      try {
        await Supabase.instance.client.from('medical_visits').delete().eq('id', id);
      } catch (_) {}
    }
  }

  Future<void> addDoctor(Doctor doctor) async {
    _doctors.add(doctor);
    if (_isSupabaseConnected) {
      try {
        await Supabase.instance.client.from('doctors').insert({
          'name': doctor.name,
          'specialty': doctor.specialty,
          'hospital': doctor.hospital,
          'phone': doctor.phone,
          'image_url': doctor.imageUrl,
          'rating': doctor.rating,
          'consultation_count': doctor.consultationCount,
        });
      } catch (_) {}
    }
  }

  void updateSettings(AppSettings newSettings) {
    _settings = newSettings;
  }

  void triggerSync() {
    _settings.lastSyncedTime = DateTime.now();
  }

  String exportToJson() {
    final data = {
      'visits': _visits.map((v) => v.toJson()).toList(),
      'medicines': _medicines.map((m) => m.toJson()).toList(),
      'reports': _reports.map((r) => r.toJson()).toList(),
      'exportDate': DateTime.now().toIso8601String(),
    };
    return const JsonEncoder.withIndent('  ').convert(data);
  }

  bool importFromJson(Map<String, dynamic> data) {
    try {
      if (data.containsKey('visits')) {
        final vList = (data['visits'] as List).map((v) => MedicalVisit.fromJson(v)).toList();
        _visits.clear();
        _visits.addAll(vList);
      }
      if (data.containsKey('medicines')) {
        final mList = (data['medicines'] as List).map((m) => MedicineItem.fromJson(m)).toList();
        _medicines.clear();
        _medicines.addAll(mList);
      }
      if (data.containsKey('reports')) {
        final rList = (data['reports'] as List).map((r) => ReportItem.fromJson(r)).toList();
        _reports.clear();
        _reports.addAll(rList);
      }
      return true;
    } catch (e) {
      return false;
    }
  }

  Map<String, dynamic> globalSearch(String query) {
    final q = query.toLowerCase();
    if (q.trim().isEmpty) {
      return {'visits': [], 'doctors': [], 'medicines': [], 'reports': []};
    }

    final matchedVisits = _visits
        .where((v) =>
            v.doctorName.toLowerCase().contains(q) ||
            v.condition.toLowerCase().contains(q) ||
            v.hospital.toLowerCase().contains(q) ||
            v.notes.toLowerCase().contains(q))
        .toList();

    final matchedDoctors = _doctors
        .where((d) =>
            d.name.toLowerCase().contains(q) ||
            d.specialty.toLowerCase().contains(q) ||
            d.hospital.toLowerCase().contains(q))
        .toList();

    final matchedMedicines = _medicines
        .where((m) =>
            m.name.toLowerCase().contains(q) ||
            m.dosage.toLowerCase().contains(q) ||
            m.frequency.toLowerCase().contains(q))
        .toList();

    final matchedReports = _reports
        .where((r) =>
            r.title.toLowerCase().contains(q) ||
            r.type.toLowerCase().contains(q))
        .toList();

    return {
      'visits': matchedVisits,
      'doctors': matchedDoctors,
      'medicines': matchedMedicines,
      'reports': matchedReports,
    };
  }
}
