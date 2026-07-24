import 'dart:io';
import 'package:path/path.dart' as p;

/// Centralized cross-platform path resolution.
class AppPaths {
  AppPaths({required this.applicationSupportDir});

  /// The base directory for application support files.
  /// On macOS: ~/Library/Application Support/<app_name>
  /// On Windows: %AppData%\Roaming\<app_name>
  /// On Linux: ~/.local/share/<app_name>
  final Directory applicationSupportDir;

  /// Directory for storing cached binaries (like adb).
  Directory get binDir => Directory(p.join(applicationSupportDir.path, 'bin'));

  /// Directory for logs.
  Directory get logsDir => Directory(p.join(applicationSupportDir.path, 'logs'));

  /// Directory for settings/config files.
  Directory get configDir => applicationSupportDir;

  /// Ensures all essential directories exist.
  Future<void> ensureDirectories() async {
    await applicationSupportDir.create(recursive: true);
    await binDir.create(recursive: true);
    await logsDir.create(recursive: true);
  }

  /// Default local path for screen recordings.
  static String defaultRecordingPath(int timestamp) {
    final home = Platform.isWindows
        ? Platform.environment['USERPROFILE']
        : Platform.environment['HOME'];
    final base = home ?? '.';
    return p.join(base, 'Downloads', 'scrcpy_records', 'rec_$timestamp.mp4');
  }
}
