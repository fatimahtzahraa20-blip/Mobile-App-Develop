import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../providers/medical_provider.dart';
import 'medical_history_screen.dart';
import 'add_medical_visit_screen.dart';
import 'doctors_directory_screen.dart';
import 'medicines_history_screen.dart';
import 'diagnostic_reports_screen.dart';
import 'settings_screen.dart';
import 'global_search_screen.dart';
import 'visit_details_screen.dart';

class HomeDashboardScreen extends StatelessWidget {
  const HomeDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<MedicalProvider>(context);
    final isDark = provider.settings.darkMode;
    final visits = provider.visits;
    final upcomingVisit = visits.isNotEmpty && visits.first.isFollowUp ? visits.first : null;

    final bgColor = isDark ? const Color(0xFF0B1C30) : const Color(0xFFF8F9FF);
    final surfaceColor = isDark ? const Color(0xFF132A45) : Colors.white;
    final textColor = isDark ? const Color(0xFFEAF1FF) : const Color(0xFF0B1C30);
    final subtitleColor = isDark ? const Color(0xFFC4C5D5) : const Color(0xFF444653);

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: surfaceColor.withValues(alpha: 0.9),
        elevation: 0,
        title: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: const Color(0xFF00288E),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.medical_services, color: Colors.white, size: 18),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'MY MEDICAL HISTORY',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: subtitleColor,
                    letterSpacing: 1.2,
                  ),
                ),
                Text(
                  'Home',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.notifications_outlined, color: subtitleColor),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('No new notifications')),
              );
            },
          ),
          IconButton(
            icon: CircleAvatar(
              radius: 16,
              backgroundImage: const NetworkImage(
                'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=200',
              ),
              onBackgroundImageError: (exception, stackTrace) {},
              child: const SizedBox.shrink(),
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SettingsScreen()),
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Greeting Header & Cloud Sync
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: Color(0xFF006A61),
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          'Tuesday, Oct 14',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: subtitleColor,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Good Morning, Sarah',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: textColor,
                        letterSpacing: -0.5,
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF1E3A5F) : const Color(0xFFEFF4FF),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: const [
                      Icon(Icons.cloud_done, size: 16, color: Color(0xFF006A61)),
                      SizedBox(width: 4),
                      Text(
                        'Synced 10m ago',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF006A61),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Search Bar
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const GlobalSearchScreen()),
                );
              },
              child: Container(
                height: 52,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: surfaceColor,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 12,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Icon(Icons.search, color: subtitleColor),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Search visits, doctors, prescriptions...',
                        style: TextStyle(color: subtitleColor, fontSize: 14),
                      ),
                    ),
                    Icon(Icons.mic_none, color: subtitleColor, size: 20),
                    const SizedBox(width: 8),
                    Icon(Icons.tune, color: subtitleColor, size: 20),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Primary Action: + Add Medical Visit
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const AddMedicalVisitScreen()),
                  );
                },
                icon: const Icon(Icons.add_circle, color: Colors.white),
                label: const Text(
                  'Add Medical Visit',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00288E),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 4,
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Health Record Stats (2x2 Grid)
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 2.2,
              children: [
                _buildStatCard(
                  context,
                  'Doctors',
                  '${provider.doctorCount}',
                  Icons.medical_services,
                  const Color(0xFFD3E4FE),
                  const Color(0xFF00288E),
                  surfaceColor,
                  textColor,
                  subtitleColor,
                  () => Navigator.push(context, MaterialPageRoute(builder: (_) => const DoctorsDirectoryScreen())),
                ),
                _buildStatCard(
                  context,
                  'Visits',
                  '${provider.visitCount}',
                  Icons.calendar_today_rounded,
                  const Color(0xFFDDE1FF),
                  const Color(0xFF00288E),
                  surfaceColor,
                  textColor,
                  subtitleColor,
                  () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MedicalHistoryScreen())),
                ),
                _buildStatCard(
                  context,
                  'Medicines',
                  '${provider.medicineCount}',
                  Icons.medication_rounded,
                  const Color(0xFF86F2E4),
                  const Color(0xFF006F66),
                  surfaceColor,
                  textColor,
                  subtitleColor,
                  () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MedicinesHistoryScreen())),
                ),
                _buildStatCard(
                  context,
                  'Reports',
                  '${provider.reportCount}',
                  Icons.description_rounded,
                  const Color(0xFFDCE9FF),
                  const Color(0xFF006A61),
                  surfaceColor,
                  textColor,
                  subtitleColor,
                  () => Navigator.push(context, MaterialPageRoute(builder: (_) => const DiagnosticReportsScreen())),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Upcoming Follow-up Card
            if (upcomingVisit != null) ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  decoration: BoxDecoration(
                    color: surfaceColor,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.06),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                        color: const Color(0xFF00288E),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: const [
                                Icon(Icons.alarm, size: 18, color: Colors.white),
                                SizedBox(width: 8),
                                Text(
                                  'UPCOMING FOLLOW-UP',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                              ],
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Text(
                                'Tomorrow, 10:30 AM',
                                style: TextStyle(fontSize: 11, color: Colors.white, fontWeight: FontWeight.w600),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  radius: 24,
                                  backgroundImage: const NetworkImage(
                                    'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=400',
                                  ),
                                  onBackgroundImageError: (_, __) {},
                                  child: const Icon(Icons.person),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        upcomingVisit.doctorName,
                                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: textColor),
                                      ),
                                      Text(
                                        'Cardiology Consultation',
                                        style: TextStyle(fontSize: 13, color: subtitleColor),
                                      ),
                                      const SizedBox(height: 2),
                                      Row(
                                        children: const [
                                          Icon(Icons.domain, size: 14, color: Color(0xFF006A61)),
                                          SizedBox(width: 4),
                                          Text(
                                            'City Medical Hospital · Wing B',
                                            style: TextStyle(fontSize: 12, color: Color(0xFF757684)),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            Row(
                              children: [
                                Expanded(
                                  child: OutlinedButton.icon(
                                    onPressed: () async {
                                      final uri = Uri.parse('https://www.google.com/maps/search/?api=1&query=City+Medical+Hospital');
                                      if (await canLaunchUrl(uri)) {
                                        await launchUrl(uri, mode: LaunchMode.externalApplication);
                                      }
                                      if (context.mounted) {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          const SnackBar(content: Text('Opening map directions...')),
                                        );
                                      }
                                    },
                                    icon: const Icon(Icons.navigation, size: 16, color: Color(0xFF00288E)),
                                    label: Text('Directions', style: TextStyle(color: textColor)),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: OutlinedButton.icon(
                                    onPressed: () async {
                                      final uri = Uri.parse('tel:+15552345678');
                                      if (await canLaunchUrl(uri)) {
                                        await launchUrl(uri);
                                      }
                                      if (context.mounted) {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          const SnackBar(content: Text('Calling clinic: +1 (555) 234-5678')),
                                        );
                                      }
                                    },
                                    icon: const Icon(Icons.call, size: 16, color: Color(0xFF006A61)),
                                    label: Text('Call Clinic', style: TextStyle(color: textColor)),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],

            // Recent Visits Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Recent Visits',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: textColor),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const MedicalHistoryScreen()),
                    );
                  },
                  child: Row(
                    children: const [
                      Text('View All', style: TextStyle(color: Color(0xFF00288E), fontWeight: FontWeight.w600)),
                      Icon(Icons.chevron_right, size: 18, color: Color(0xFF00288E)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Visit List items
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: visits.length > 3 ? 3 : visits.length,
              itemBuilder: (context, index) {
                final visit = visits[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: surfaceColor,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.04),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(16),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => VisitDetailsScreen(visit: visit)),
                        );
                      },
                      title: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF86F2E4).withValues(alpha: 0.4),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  visit.condition,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF006F66),
                                  ),
                                ),
                              ),
                              Text(
                                '${visit.date.day} ${_getMonthName(visit.date.month)} ${visit.date.year}',
                                style: TextStyle(fontSize: 12, color: subtitleColor),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            visit.doctorName,
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: textColor),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            visit.hospital,
                            style: TextStyle(fontSize: 13, color: subtitleColor),
                          ),
                        ],
                      ),
                      trailing: Icon(Icons.chevron_right, color: subtitleColor),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: const Color(0xFF00288E),
        unselectedItemColor: subtitleColor,
        backgroundColor: surfaceColor,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.history_rounded), label: 'History'),
          BottomNavigationBarItem(icon: Icon(Icons.people_alt_rounded), label: 'Doctors'),
          BottomNavigationBarItem(icon: Icon(Icons.medication_rounded), label: 'Medicines'),
          BottomNavigationBarItem(icon: Icon(Icons.settings_rounded), label: 'Settings'),
        ],
        onTap: (index) {
          if (index == 1) {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const MedicalHistoryScreen()));
          } else if (index == 2) {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const DoctorsDirectoryScreen()));
          } else if (index == 3) {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const MedicinesHistoryScreen()));
          } else if (index == 4) {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const SettingsScreen()));
          }
        },
      ),
    );
  }

  Widget _buildStatCard(
    BuildContext context,
    String title,
    String value,
    IconData icon,
    Color bgColor,
    Color iconColor,
    Color surfaceColor,
    Color textColor,
    Color subtitleColor,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: surfaceColor,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: iconColor, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    value,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: textColor),
                  ),
                  Text(
                    title,
                    style: TextStyle(fontSize: 12, color: subtitleColor),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getMonthName(int month) {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return months[month - 1];
  }
}
