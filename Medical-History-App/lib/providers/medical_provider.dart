import 'dart:convert';
import 'package:flutter/foundation.dart';
import '../models/medical_models.dart';
import '../services/medical_repository.dart';

class MedicalProvider extends ChangeNotifier {
  final MedicalRepository _repository = MedicalRepository();

  MedicalProvider() {
    loadDataFromSupabase();
  }

  Future<void> loadDataFromSupabase() async {
    await _repository.initData();
    notifyListeners();
  }

  List<MedicalVisit> get visits => _repository.visits;
  List<Doctor> get doctors => _repository.doctors;
  List<MedicineItem> get medicines => _repository.medicines;
  List<ReportItem> get reports => _repository.reports;
  AppSettings get settings => _repository.settings;

  int get doctorCount => _repository.doctorCount;
  int get visitCount => _repository.visitCount;
  int get medicineCount => _repository.medicineCount;
  int get reportCount => _repository.reportCount;

  Future<void> addVisit(MedicalVisit visit) async {
    await _repository.addVisit(visit);
    notifyListeners();
  }

  Future<void> updateVisit(MedicalVisit visit) async {
    await _repository.updateVisit(visit);
    notifyListeners();
  }

  Future<void> deleteVisit(String id) async {
    await _repository.deleteVisit(id);
    notifyListeners();
  }

  void updateSettings(AppSettings newSettings) {
    _repository.updateSettings(newSettings);
    notifyListeners();
  }

  void triggerSync() {
    _repository.triggerSync();
    notifyListeners();
  }

  String exportData() => _repository.exportToJson();

  bool importData(String jsonString) {
    try {
      final decoded = jsonDecode(jsonString) as Map<String, dynamic>;
      final success = _repository.importFromJson(decoded);
      if (success) notifyListeners();
      return success;
    } catch (_) {
      return false;
    }
  }

  Map<String, dynamic> search(String query) {
    return _repository.globalSearch(query);
  }
}
