
import 'package:google_sign_in/google_sign_in.dart';
import 'package:extension_google_sign_in_as_googleapis_auth/extension_google_sign_in_as_googleapis_auth.dart';
import 'package:googleapis/drive/v3.dart' as drive;


final GoogleSignIn _googleSignIn = GoogleSignIn(
  serverClientId: '524635606941-f2820boslgpdm93lp2ou1c0h5tmge90i.apps.googleusercontent.com',
  scopes: [
    drive.DriveApi.driveFileScope,
  ],
);

class GoogleDriveService {
  final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: [
      drive.DriveApi.driveFileScope,
    ],
  );

  drive.DriveApi? _driveApi;

  // Sign in with Google
  Future<bool> signIn() async {
    try {
      final account = await _googleSignIn.signIn();

      if (account == null) {
        return false;
      }

      final client = await _googleSignIn.authenticatedClient();

      if (client == null) {
        throw Exception('Google authentication failed');
      }

      _driveApi = drive.DriveApi(client);

      return true;
    } catch (e) {
      print('Google Sign-In Error: $e');
      rethrow;
    }
  }

  // Get files from Google Drive
  Future<List<drive.File>> getFiles() async {
    if (_driveApi == null) {
      throw Exception('Please sign in first');
    }

    final result = await _driveApi!.files.list(
      q: 'trashed = false',
      pageSize: 20,
    );

    return result.files ?? [];
  }

  // Sign out
  Future<void> signOut() async {
    await _googleSignIn.disconnect();
    _driveApi = null;
  }
}
