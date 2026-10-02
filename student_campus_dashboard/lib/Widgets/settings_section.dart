import 'package:flutter/material.dart';

class SettingsSection extends StatefulWidget {
  const SettingsSection({super.key});

  @override
  State<SettingsSection> createState() => _SettingsSectionState();
}

class _SettingsSectionState extends State<SettingsSection> {
  bool notificationsEnabled = true;
  bool compactViewEnabled = false;

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(
              alpha: 0.05,
            ),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // =========================
          // HEADER
          // =========================
          Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: Colors.indigo.withValues(
                    alpha: 0.10,
                  ),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: const Icon(
                  Icons.settings_rounded,
                  color: Colors.indigo,
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Settings',
                      style: TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Manage dashboard preferences',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // =========================
          // NOTIFICATIONS
          // =========================
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFFF8F9FC),
              borderRadius: BorderRadius.circular(15),
            ),
            child: SwitchListTile(
              secondary: const Icon(
                Icons.notifications_none_rounded,
                color: Colors.indigo,
              ),
              title: const Text(
                'Notifications',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),
              subtitle: const Text(
                'Enable campus notifications',
              ),
              value: notificationsEnabled,
              activeThumbColor: Colors.indigo,
              onChanged: (value) {
                setState(() {
                  notificationsEnabled = value;
                });

                if (value) {
                  _showMessage(
                    'Notifications enabled',
                  );
                } else {
                  _showMessage(
                    'Notifications disabled',
                  );
                }
              },
            ),
          ),

          const SizedBox(height: 10),

          // =========================
          // COMPACT VIEW
          // =========================
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFFF8F9FC),
              borderRadius: BorderRadius.circular(15),
            ),
            child: SwitchListTile(
              secondary: const Icon(
                Icons.view_compact_alt_outlined,
                color: Colors.indigo,
              ),
              title: const Text(
                'Compact View',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),
              subtitle: const Text(
                'Use a compact dashboard layout',
              ),
              value: compactViewEnabled,
              activeThumbColor: Colors.indigo,
              onChanged: (value) {
                setState(() {
                  compactViewEnabled = value;
                });

                if (value) {
                  _showMessage(
                    'Compact view enabled',
                  );
                } else {
                  _showMessage(
                    'Compact view disabled',
                  );
                }
              },
            ),
          ),

          const SizedBox(height: 10),

          // =========================
          // STUDENT ACCOUNT
          // =========================
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFFF8F9FC),
              borderRadius: BorderRadius.circular(15),
            ),
            child: ListTile(
              leading: const Icon(
                Icons.account_circle_outlined,
                color: Colors.indigo,
              ),
              title: const Text(
                'Student Account',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),
              subtitle: const Text(
                'View account information',
              ),
              trailing: const Icon(
                Icons.chevron_right_rounded,
              ),
              onTap: () {
                _showMessage(
                  'Student account selected',
                );
              },
            ),
          ),

          const SizedBox(height: 10),

          // =========================
          // ABOUT APP
          // =========================
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFFF8F9FC),
              borderRadius: BorderRadius.circular(15),
            ),
            child: ListTile(
              leading: const Icon(
                Icons.info_outline_rounded,
                color: Colors.indigo,
              ),
              title: const Text(
                'About Dashboard',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),
              subtitle: const Text(
                'Student Campus Dashboard v1.0',
              ),
              trailing: const Icon(
                Icons.chevron_right_rounded,
              ),
              onTap: () {
                showAboutDialog(
                  context: context,
                  applicationName:
                  'Student Campus Dashboard',
                  applicationVersion: '1.0.0',
                  applicationIcon: const CircleAvatar(
                    backgroundColor: Colors.indigo,
                    child: Icon(
                      Icons.school_rounded,
                      color: Colors.white,
                    ),
                  ),
                  children: const [
                    Text(
                      'A Flutter application for Student Digital ID, courses and campus dashboard.',
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}