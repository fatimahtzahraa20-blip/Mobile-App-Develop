import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:file_picker/file_picker.dart';
import 'package:share_plus/share_plus.dart';
import '../providers/medical_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<MedicalProvider>(context);
    final settings = provider.settings;
    final isDark = settings.darkMode;

    final bgColor = isDark ? const Color(0xFF0B1C30) : const Color(0xFFF8F9FF);
    final surfaceColor = isDark ? const Color(0xFF132A45) : Colors.white;
    final textColor = isDark ? const Color(0xFFEAF1FF) : const Color(0xFF0B1C30);
    final subtitleColor = isDark ? const Color(0xFFC4C5D5) : const Color(0xFF444653);

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        title: Text('Settings & Google Drive', style: TextStyle(color: textColor, fontWeight: FontWeight.bold)),
        backgroundColor: surfaceColor,
        elevation: 0,
        iconTheme: IconThemeData(color: textColor),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: surfaceColor,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Cloud Sync & Google Drive', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF00288E))),
                const SizedBox(height: 8),
                SwitchListTile(
                  title: Text('Google Drive Backup Sync', style: TextStyle(color: textColor)),
                  subtitle: Text(settings.googleDriveSyncEnabled ? 'Connected to Google Drive (sarah.med@gmail.com)' : 'Sync disabled', style: TextStyle(color: subtitleColor)),
                  value: settings.googleDriveSyncEnabled,
                  onChanged: (val) {
                    settings.googleDriveSyncEnabled = val;
                    provider.updateSettings(settings);
                  },
                  activeThumbColor: const Color(0xFF00288E),
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.sync, color: Color(0xFF006A61)),
                  title: Text('Sync Now', style: TextStyle(color: textColor)),
                  subtitle: Text(settings.lastSyncedTime != null
                      ? 'Last synced: ${settings.lastSyncedTime!.hour}:${settings.lastSyncedTime!.minute}'
                      : 'Never synced', style: TextStyle(color: subtitleColor)),
                  trailing: ElevatedButton(
                    onPressed: () {
                      provider.triggerSync();
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Cloud sync completed successfully!')),
                      );
                    },
                    style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF00288E)),
                    child: const Text('Sync', style: TextStyle(color: Colors.white)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: surfaceColor,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Preferences', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF00288E))),
                const SizedBox(height: 8),
                SwitchListTile(
                  title: Text('Dark Mode', style: TextStyle(color: textColor)),
                  value: settings.darkMode,
                  onChanged: (val) {
                    settings.darkMode = val;
                    provider.updateSettings(settings);
                  },
                  activeThumbColor: const Color(0xFF00288E),
                ),
                SwitchListTile(
                  title: Text('Push Notifications for Follow-ups', style: TextStyle(color: textColor)),
                  value: settings.notificationsEnabled,
                  onChanged: (val) {
                    settings.notificationsEnabled = val;
                    provider.updateSettings(settings);
                  },
                  activeThumbColor: const Color(0xFF00288E),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: surfaceColor,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Data Management', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF00288E))),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: () async {
                    final jsonExport = provider.exportData();
                    try {
                      await Share.shareXFiles(
                        [
                          XFile.fromData(
                            utf8.encode(jsonExport),
                            name: 'medical_history_backup.json',
                            mimeType: 'application/json',
                          ),
                        ],
                        text: 'Medical History Records Backup (.json)',
                      );
                    } catch (_) {
                      if (context.mounted) {
                        showDialog(
                          context: context,
                          builder: (ctx) => AlertDialog(
                            title: const Text('Exported Medical Records'),
                            content: SizedBox(
                              width: double.maxFinite,
                              child: SingleChildScrollView(
                                child: SelectableText(jsonExport, style: const TextStyle(fontFamily: 'monospace', fontSize: 12)),
                              ),
                            ),
                            actions: [
                              TextButton.icon(
                                onPressed: () {
                                  Clipboard.setData(ClipboardData(text: jsonExport));
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text('Copied export JSON to clipboard!')),
                                  );
                                },
                                icon: const Icon(Icons.copy, size: 16),
                                label: const Text('Copy JSON'),
                              ),
                              TextButton(
                                onPressed: () => Navigator.pop(ctx),
                                child: const Text('Close'),
                              ),
                            ],
                          ),
                        );
                      }
                    }
                  },
                  icon: const Icon(Icons.download, color: Color(0xFF00288E)),
                  label: Text('Export Medical Records', style: TextStyle(color: textColor)),
                ),
                const SizedBox(height: 8),
                OutlinedButton.icon(
                  onPressed: () async {
                    try {
                      FilePickerResult? result = await FilePicker.platform.pickFiles(
                        type: FileType.custom,
                        allowedExtensions: ['json'],
                      );

                      if (result != null) {
                        String? jsonString;
                        if (result.files.single.bytes != null) {
                          jsonString = utf8.decode(result.files.single.bytes!);
                        } else if (result.files.single.path != null) {
                          final file = File(result.files.single.path!);
                          jsonString = await file.readAsString();
                        }

                        if (jsonString != null && context.mounted) {
                          final success = provider.importData(jsonString);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(success
                                  ? 'Medical records imported successfully from file!'
                                  : 'Import failed: Invalid JSON file format.'),
                            ),
                          );
                        }
                      }
                    } catch (e) {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('File import error: $e')),
                        );
                      }
                    }
                  },
                  icon: const Icon(Icons.upload, color: Color(0xFF006A61)),
                  label: Text('Import Backup File', style: TextStyle(color: textColor)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
