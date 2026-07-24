import 'dart:io';
import 'package:adb_tools/adb_tools.dart';
import 'package:test/test.dart';

void main() {
  group('AppPaths', () {
    late Directory tempDir;

    setUp(() {
      tempDir = Directory.systemTemp.createTempSync('app_paths_test');
    });

    tearDown(() {
      tempDir.deleteSync(recursive: true);
    });

    test('resolves directories correctly', () {
      final appPaths = AppPaths(applicationSupportDir: tempDir);
      expect(appPaths.applicationSupportDir.path, equals(tempDir.path));
      expect(appPaths.binDir.path, contains('bin'));
      expect(appPaths.logsDir.path, contains('logs'));
    });

    test('ensureDirectories creates directories', () async {
      final appPaths = AppPaths(applicationSupportDir: tempDir);
      await appPaths.ensureDirectories();
      expect(appPaths.binDir.existsSync(), isTrue);
      expect(appPaths.logsDir.existsSync(), isTrue);
    });

    test('defaultRecordingPath is cross-platform', () {
      final path = AppPaths.defaultRecordingPath(123456);
      expect(path, contains('scrcpy_records'));
      expect(path, contains('rec_123456.mp4'));
    });
  });
}
