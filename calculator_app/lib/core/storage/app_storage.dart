import 'package:shared_preferences/shared_preferences.dart';
import '../../core/constants/tool_list.dart';

class AppStorage {
  static const String _keyDefaultTool = "default_tool";
  static const String _keyOnboardingDone = "onboarding_done";
  static const String _keySoundEnabled = "sound_enabled";
  static const String _keyVibrationEnabled = "vibration_enabled";
  static const String _keyLastTool = "last_selected_tool";

  // ---------------- ONBOARDING ----------------
  static Future<void> setOnboardingDone(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyOnboardingDone, value);
  }

  static Future<bool> isOnboardingDone() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyOnboardingDone) ?? false;
  }

  // ---------------- DEFAULT TOOL ----------------
  static Future<void> setDefaultTool(ToolType tool) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyDefaultTool, tool.name);
  }

  static Future<ToolType> getDefaultTool() async {
    final prefs = await SharedPreferences.getInstance();
    final value = prefs.getString(_keyDefaultTool);

    if (value == null) return ToolType.basicCalculator;

    return ToolType.values.firstWhere(
      (e) => e.name == value,
      orElse: () => ToolType.basicCalculator,
    );
  }

  // ---------------- SOUND ----------------
  static Future<void> setSoundEnabled(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keySoundEnabled, value);
  }

  static Future<bool> isSoundEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keySoundEnabled) ?? true;
  }

  // ---------------- VIBRATION ----------------
  static Future<void> setVibrationEnabled(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyVibrationEnabled, value);
  }

  static Future<bool> isVibrationEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyVibrationEnabled) ?? true;
  }

  // ---------------- LAST SELECTED TOOL ----------------
  static Future<void> setLastSelectedTool(ToolType tool) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyLastTool, tool.name);
  }

  static Future<ToolType?> getLastSelectedTool() async {
    final prefs = await SharedPreferences.getInstance();
    final value = prefs.getString(_keyLastTool);

    if (value == null) return null;

    return ToolType.values.firstWhere(
      (e) => e.name == value,
      orElse: () => ToolType.basicCalculator,
    );
  }

  static Future<void> clearLastSelectedTool() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyLastTool);
  }
}
