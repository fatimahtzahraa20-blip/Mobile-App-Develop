import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/medical_provider.dart';
import 'add_medical_visit_screen.dart';
import 'edit_medical_encounter_screen.dart';
import 'visit_details_screen.dart';

class MedicalHistoryScreen extends StatefulWidget {
  const MedicalHistoryScreen({super.key});

  @override
  State<MedicalHistoryScreen> createState() => _MedicalHistoryScreenState();
}

class _MedicalHistoryScreenState extends State<MedicalHistoryScreen> {
  String searchQuery = '';
  String selectedFilter = 'All';

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<MedicalProvider>(context);
    final allVisits = provider.visits;

    final filteredVisits = allVisits.where((v) {
      final matchesQuery = v.doctorName.toLowerCase().contains(searchQuery.toLowerCase()) ||
          v.condition.toLowerCase().contains(searchQuery.toLowerCase()) ||
          v.hospital.toLowerCase().contains(searchQuery.toLowerCase());
      if (selectedFilter == 'Follow-up') {
        return matchesQuery && v.isFollowUp;
      }
      return matchesQuery;
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FF),
      appBar: AppBar(
        title: const Text('Medical History & Visits', style: TextStyle(color: Color(0xFF0B1C30), fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF0B1C30)),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_circle_outline),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AddMedicalVisitScreen()),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Search & Filter Bar
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            child: Column(
              children: [
                TextField(
                  onChanged: (val) => setState(() => searchQuery = val),
                  decoration: InputDecoration(
                    hintText: 'Search by condition, doctor, or hospital...',
                    prefixIcon: const Icon(Icons.search, color: Color(0xFF757684)),
                    filled: true,
                    fillColor: const Color(0xFFEFF4FF),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(vertical: 0),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    _buildFilterChip('All'),
                    const SizedBox(width: 8),
                    _buildFilterChip('Follow-up'),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: filteredVisits.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.folder_open, size: 64, color: Color(0xFF757684)),
                        SizedBox(height: 16),
                        Text(
                          'No medical visits found',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Color(0xFF444653)),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: filteredVisits.length,
                    itemBuilder: (context, index) {
                      final visit = filteredVisits[index];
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
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF86F2E4).withOpacity(0.4),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      visit.condition,
                                      style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF006F66),
                                      ),
                                    ),
                                  ),
                                  Text(
                                    '${visit.date.day}/${visit.date.month}/${visit.date.year}',
                                    style: const TextStyle(fontSize: 13, color: Color(0xFF757684)),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Text(
                                visit.doctorName,
                                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF0B1C30)),
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  const Icon(Icons.domain, size: 16, color: Color(0xFF1E40AF)),
                                  const SizedBox(width: 6),
                                  Text(
                                    visit.hospital,
                                    style: const TextStyle(fontSize: 14, color: Color(0xFF444653)),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                visit.notes,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(fontSize: 13, color: Color(0xFF757684)),
                              ),
                              const Divider(height: 24),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  TextButton.icon(
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(builder: (_) => EditMedicalEncounterScreen(visit: visit)),
                                      );
                                    },
                                    icon: const Icon(Icons.edit, size: 16, color: Color(0xFF1E40AF)),
                                    label: const Text('Edit', style: TextStyle(color: Color(0xFF1E40AF))),
                                  ),
                                  const SizedBox(width: 8),
                                  ElevatedButton.icon(
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(builder: (_) => VisitDetailsScreen(visit: visit)),
                                      );
                                    },
                                    icon: const Icon(Icons.visibility, size: 16, color: Colors.white),
                                    label: const Text('View Details', style: TextStyle(color: Colors.white)),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFF1E40AF),
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label) {
    final isSelected = selectedFilter == label;
    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (selected) {
        setState(() => selectedFilter = label);
      },
      selectedColor: const Color(0xFF1E40AF),
      labelStyle: TextStyle(
        color: isSelected ? Colors.white : const Color(0xFF0B1C30),
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
