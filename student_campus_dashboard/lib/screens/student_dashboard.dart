import 'package:flutter/material.dart';

import '../widgets/student_id_card.dart';
import '../widgets/courses_list.dart';
import '../widgets/quick_notes.dart';
import '../widgets/settings_section.dart';

class StudentDashboard extends StatefulWidget {
  const StudentDashboard({super.key});

  @override
  State<StudentDashboard> createState() => _StudentDashboardState();
}

class _StudentDashboardState extends State<StudentDashboard> {
  final GlobalKey _profileKey = GlobalKey();
  final GlobalKey _coursesKey = GlobalKey();
  final GlobalKey _notesKey = GlobalKey();
  final GlobalKey _settingsKey = GlobalKey();

  final FocusNode _notesFocusNode = FocusNode();

  String? selectedCourse;

  final List<String> courses = const [
    'Software Design & Architecture',
    'Operating Systems',
    'Computer Organization & Assembly Language',
    'Mobile Application Development',
    'Database Systems',
  ];

  @override
  void dispose() {
    _notesFocusNode.dispose();
    super.dispose();
  }

  Future<void> _scrollToSection(GlobalKey key) async {
    Navigator.of(context).pop();

    await Future.delayed(
      const Duration(milliseconds: 250),
    );

    final sectionContext = key.currentContext;

    if (sectionContext != null) {
      await Scrollable.ensureVisible(
        sectionContext,
        duration: const Duration(milliseconds: 700),
        curve: Curves.easeInOutCubic,
        alignment: 0.05,
      );
    }
  }

  Future<void> _openNotes() async {
    await _scrollToSection(_notesKey);

    await Future.delayed(
      const Duration(milliseconds: 300),
    );

    _notesFocusNode.requestFocus();
  }

  Future<void> _openSearch() async {
    final result = await showSearch<String>(
      context: context,
      delegate: CourseSearchDelegate(
        courses: courses,
      ),
    );

    if (result == null) {
      return;
    }

    setState(() {
      selectedCourse = result;
    });

    final courseContext = _coursesKey.currentContext;

    if (courseContext != null) {
      await Scrollable.ensureVisible(
        courseContext,
        duration: const Duration(milliseconds: 700),
        curve: Curves.easeInOutCubic,
        alignment: 0.08,
      );
    }

    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$result selected'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Campus Dashboard',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'Student Portal',
              style: TextStyle(
                fontSize: 11,
                color: Colors.white70,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Search Courses',
            onPressed: _openSearch,
            icon: const Icon(
              Icons.search_rounded,
            ),
          ),
          const SizedBox(width: 5),
        ],
      ),

      drawer: Drawer(
        child: SafeArea(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(
                  20,
                  24,
                  20,
                  24,
                ),
                decoration: const BoxDecoration(
                  color: Colors.indigo,
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      children: [
                        CircleAvatar(
                          radius: 38,
                          backgroundColor: Colors.white,
                          child: Icon(
                            Icons.person_rounded,
                            size: 48,
                            color: Colors.indigo,
                          ),
                        ),
                        Positioned(
                          right: 2,
                          bottom: 2,
                          child: CircleAvatar(
                            radius: 8,
                            backgroundColor: Colors.white,
                            child: CircleAvatar(
                              radius: 6,
                              backgroundColor: Colors.green,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 15),
                    Text(
                      'Fatimah Zahra',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Software Engineering',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(
                    vertical: 12,
                  ),
                  children: [
                    _drawerItem(
                      icon: Icons.person_outline_rounded,
                      title: 'Profile',
                      subtitle: 'Student information',
                      onTap: () {
                        _scrollToSection(_profileKey);
                      },
                    ),

                    _drawerItem(
                      icon: Icons.badge_outlined,
                      title: 'Digital ID',
                      subtitle: 'View student ID card',
                      onTap: () {
                        _scrollToSection(_profileKey);
                      },
                    ),

                    _drawerItem(
                      icon: Icons.menu_book_rounded,
                      title: 'My Courses',
                      subtitle: 'Current semester',
                      onTap: () {
                        _scrollToSection(_coursesKey);
                      },
                    ),

                    _drawerItem(
                      icon: Icons.edit_note_rounded,
                      title: 'Quick Notes',
                      subtitle: 'Write a new note',
                      onTap: _openNotes,
                    ),

                    const Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 8,
                      ),
                      child: Divider(),
                    ),

                    _drawerItem(
                      icon: Icons.settings_outlined,
                      title: 'Settings',
                      subtitle: 'Dashboard preferences',
                      onTap: () {
                        _scrollToSection(_settingsKey);
                      },
                    ),
                  ],
                ),
              ),

              const Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'Student Campus Dashboard',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.indigo,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Row(
                  children: [
                    CircleAvatar(
                      radius: 25,
                      backgroundColor: Colors.white,
                      child: Icon(
                        Icons.school_rounded,
                        color: Colors.indigo,
                        size: 29,
                      ),
                    ),
                    SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Welcome back, Fatimah!',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 19,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 3),
                          Text(
                            'Here is your campus overview.',
                            style: TextStyle(
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 22),

              Container(
                key: _profileKey,
                child: const StudentIdCard(),
              ),

              const SizedBox(height: 28),

              Container(
                key: _coursesKey,
                child: CoursesList(
                  courses: courses,
                  selectedCourse: selectedCourse,
                ),
              ),

              const SizedBox(height: 28),

              Container(
                key: _notesKey,
                child: QuickNotes(
                  focusNode: _notesFocusNode,
                ),
              ),

              const SizedBox(height: 28),

              Container(
                key: _settingsKey,
                child: const SettingsSection(),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _drawerItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 3,
      ),
      child: ListTile(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        leading: Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: Colors.indigo.withValues(
              alpha: 0.08,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: Colors.indigo,
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(
            fontSize: 11,
          ),
        ),
        trailing: const Icon(
          Icons.chevron_right_rounded,
        ),
        onTap: onTap,
      ),
    );
  }
}

class CourseSearchDelegate extends SearchDelegate<String> {
  CourseSearchDelegate({
    required this.courses,
  });

  final List<String> courses;

  @override
  String get searchFieldLabel => 'Search your courses...';

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      if (query.isNotEmpty)
        IconButton(
          tooltip: 'Clear',
          onPressed: () {
            query = '';
          },
          icon: const Icon(
            Icons.close_rounded,
          ),
        ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      tooltip: 'Back',
      onPressed: () {
        close(context, '');
      },
      icon: const Icon(
        Icons.arrow_back_rounded,
      ),
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return _buildResults();
  }

  @override
  Widget buildResults(BuildContext context) {
    return _buildResults();
  }

  Widget _buildResults() {
    final results = courses.where(
          (course) {
        return course.toLowerCase().contains(
          query.trim().toLowerCase(),
        );
      },
    ).toList();

    if (results.isEmpty) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.search_off_rounded,
              size: 55,
              color: Colors.grey,
            ),
            SizedBox(height: 12),
            Text(
              'No course found',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: results.length,
      separatorBuilder: (context, index) {
        return const SizedBox(height: 8);
      },
      itemBuilder: (context, index) {
        final course = results[index];

        return Card(
          child: ListTile(
            leading: const CircleAvatar(
              backgroundColor: Colors.indigo,
              child: Icon(
                Icons.menu_book_rounded,
                color: Colors.white,
              ),
            ),
            title: Text(
              course,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
              ),
            ),
            subtitle: const Text(
              'Tap to view on dashboard',
            ),
            trailing: const Icon(
              Icons.arrow_forward_rounded,
            ),
            onTap: () {
              close(context, course);
            },
          ),
        );
      },
    );
  }
}