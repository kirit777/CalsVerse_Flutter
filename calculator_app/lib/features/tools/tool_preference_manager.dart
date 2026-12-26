import 'package:shared_preferences/shared_preferences.dart';

class ToolPreferenceManager {
  static const String _lastToolKey = "last_selected_tool";
  static const String _defaultToolKey = "default_tool";

  static Future<void> saveLastTool(String toolId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_lastToolKey, toolId);
  }

  static Future<String?> getLastTool() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_lastToolKey);
  }

  static Future<void> setDefaultTool(String toolId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_defaultToolKey, toolId);
  }

  static Future<String?> getDefaultTool() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_defaultToolKey);
  }

  static Future<String?> getInitialTool() async {
    // Priority:
    // 1. Last Tool
    // 2. Default Tool
    // 3. Null (fallback to Basic Calculator)
    final lastTool = await getLastTool();
    if (lastTool != null && lastTool.isNotEmpty) return lastTool;

    final defaultTool = await getDefaultTool();
    if (defaultTool != null && defaultTool.isNotEmpty) return defaultTool;

    return null;
  }
}
