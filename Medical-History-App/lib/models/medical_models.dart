class MedicalVisit {
  final String id;
  final String doctorName;
  final String hospital;
  final String condition;
  final DateTime date;
  final String notes;
  final List<MedicineItem> prescriptions;
  final List<ReportItem> reports;
  final bool isFollowUp;
  final DateTime? followUpDate;

  MedicalVisit({
    required this.id,
    required this.doctorName,
    required this.hospital,
    required this.condition,
    required this.date,
    required this.notes,
    required this.prescriptions,
    required this.reports,
    required this.isFollowUp,
    this.followUpDate,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'doctorName': doctorName,
        'hospital': hospital,
        'condition': condition,
        'date': date.toIso8601String(),
        'notes': notes,
        'prescriptions': prescriptions.map((p) => p.toJson()).toList(),
        'reports': reports.map((r) => r.toJson()).toList(),
        'isFollowUp': isFollowUp,
        'followUpDate': followUpDate?.toIso8601String(),
      };

  factory MedicalVisit.fromJson(Map<String, dynamic> json) => MedicalVisit(
        id: json['id'],
        doctorName: json['doctorName'],
        hospital: json['hospital'],
        condition: json['condition'],
        date: DateTime.parse(json['date']),
        notes: json['notes'],
        prescriptions: (json['prescriptions'] as List?)
                ?.map((p) => MedicineItem.fromJson(p))
                .toList() ??
            [],
        reports: (json['reports'] as List?)
                ?.map((r) => ReportItem.fromJson(r))
                .toList() ??
            [],
        isFollowUp: json['isFollowUp'] ?? false,
        followUpDate: json['followUpDate'] != null
            ? DateTime.parse(json['followUpDate'])
            : null,
      );
}

class Doctor {
  final String id;
  final String name;
  final String specialty;
  final String hospital;
  final String phone;
  final String imageUrl;
  final double rating;
  final int consultationCount;

  Doctor({
    required this.id,
    required this.name,
    required this.specialty,
    required this.hospital,
    required this.phone,
    required this.imageUrl,
    required this.rating,
    required this.consultationCount,
  });
}

class MedicineItem {
  final String id;
  final String name;
  final String dosage;
  final String frequency;
  final String duration;
  final DateTime startDate;

  MedicineItem({
    required this.id,
    required this.name,
    required this.dosage,
    required this.frequency,
    required this.duration,
    required this.startDate,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'dosage': dosage,
        'frequency': frequency,
        'duration': duration,
        'startDate': startDate.toIso8601String(),
      };

  factory MedicineItem.fromJson(Map<String, dynamic> json) => MedicineItem(
        id: json['id'],
        name: json['name'],
        dosage: json['dosage'],
        frequency: json['frequency'],
        duration: json['duration'],
        startDate: DateTime.parse(json['startDate']),
      );
}

class ReportItem {
  final String id;
  final String title;
  final String type;
  final DateTime date;
  final String size;
  final String fileUrl;

  ReportItem({
    required this.id,
    required this.title,
    required this.type,
    required this.date,
    required this.size,
    required this.fileUrl,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'type': type,
        'date': date.toIso8601String(),
        'size': size,
        'fileUrl': fileUrl,
      };

  factory ReportItem.fromJson(Map<String, dynamic> json) => ReportItem(
        id: json['id'],
        title: json['title'],
        type: json['type'],
        date: DateTime.parse(json['date']),
        size: json['size'],
        fileUrl: json['fileUrl'],
      );
}

class AppSettings {
  bool darkMode;
  bool googleDriveSyncEnabled;
  DateTime? lastSyncedTime;
  bool notificationsEnabled;

  AppSettings({
    this.darkMode = false,
    this.googleDriveSyncEnabled = true,
    this.lastSyncedTime,
    this.notificationsEnabled = true,
  });
}
