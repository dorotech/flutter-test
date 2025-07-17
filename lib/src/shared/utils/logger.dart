import 'package:logger/logger.dart';

class Log {

  // Verbose log
  static void verbose(String msg) {
    _getLogger().v(msg);
  }

  // Debug log
  static void debug(String msg) {
    _getLogger().d(msg);
  }

  // Info log
  static void info(String msg) {
    _getLogger().i(msg);
  }

  // Warning log
  static void warning(String msg) {
    _getLogger().w(msg);
  }

  // Error log
  static void error(String msg) {
    _getLogger().e(msg);
  }

  // What a terrible failure log
  static void wtf(String msg) {
    _getLogger().wtf(msg);
  }

  static Logger _getLogger () {
    return Logger(
      filter: null, // Use the default LogFilter (-> only log in debug mode)
      printer: PrefixPrinter(PrettyPrinter(

          methodCount: 0, // number of method calls to be displayed
          errorMethodCount: 8, // number of method calls if stacktrace is provided
          lineLength: 120, // width of the output
          colors: true, // Colorful log messages
          printEmojis: true, // Print an emoji for each log message
          printTime: false // Should each log print contain a timestamp
      )), // Use the PrettyPrinter to format and print log
      output: null, // Use the default LogOutput (-> send everything to console)
    );
  }
}
