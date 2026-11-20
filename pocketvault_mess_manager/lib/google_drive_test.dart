
import 'package:flutter/material.dart';
import 'services/google_drive_service.dart';

class GoogleDriveTest extends StatefulWidget {
  const GoogleDriveTest({super.key});

  @override
  State<GoogleDriveTest> createState() => _GoogleDriveTestState();
}

class _GoogleDriveTestState extends State<GoogleDriveTest> {
  final GoogleDriveService _driveService = GoogleDriveService();

  bool isLoading = false;
  String message = 'Not connected';

  Future<void> connectGoogleDrive() async {
    setState(() {
      isLoading = true;
      message = 'Connecting...';
    });

    try {
      final success = await _driveService.signIn();

      setState(() {
        message = success
            ? 'Google Drive Connected Successfully!'
            : 'Sign-in cancelled';
      });
    } catch (e) {
      setState(() {
        message = 'Connection failed: $e';
      });
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> loadDriveFiles() async {
    setState(() {
      isLoading = true;
      message = 'Loading files...';
    });

    try {
      final files = await _driveService.getFiles();

      setState(() {
        message = files.isEmpty
            ? 'Connected! No files found.'
            : 'Found ${files.length} Drive files:\n'
            '${files.map((f) => f.name).join('\n')}';
      });
    } catch (e) {
      setState(() {
        message = 'Error: $e';
      });
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _driveService.signOut();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Google Drive Test'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.cloud,
              size: 70,
              color: Colors.blue,
            ),
            const SizedBox(height: 25),
            Text(
              message,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 25),
            ElevatedButton(
              onPressed: isLoading ? null : connectGoogleDrive,
              child: const Text('Connect Google Drive'),
            ),
            ElevatedButton(
              onPressed: isLoading ? null : loadDriveFiles,
              child: const Text('Load Drive Files'),
            ),
            if (isLoading)
              const CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}
