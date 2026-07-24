/// Base class for all Scrcpy-related exceptions.
class ScrcpyException implements Exception {
  ScrcpyException(this.message);
  final String message;

  @override
  String toString() => 'ScrcpyException: $message';
}

/// Thrown when the scrcpy server fails to start.
class ScrcpyServerException extends ScrcpyException {
  ScrcpyServerException(super.message);
}

/// Thrown when a connection to the device cannot be established.
class ScrcpyConnectionException extends ScrcpyException {
  ScrcpyConnectionException(super.message);
}

/// Thrown when the scrcpy server jar is missing or invalid.
class ScrcpyJarException extends ScrcpyException {
  ScrcpyJarException(super.message);
}
