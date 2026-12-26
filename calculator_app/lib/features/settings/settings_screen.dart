import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/constants/app_links.dart';
import '../../core/constants/tool_list.dart';
import '../../core/storage/app_storage.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/app_background.dart';
import '../../core/widgets/app_card.dart';

import 'contact_us_screen.dart';
import 'upgrade_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool isLoading = true;

  bool soundEnabled = true;
  bool vibrationEnabled = true;

  ToolType defaultTool = ToolType.basicCalculator;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final sound = await AppStorage.isSoundEnabled();
    final vibration = await AppStorage.isVibrationEnabled();
    final tool = await AppStorage.getDefaultTool();

    setState(() {
      soundEnabled = sound;
      vibrationEnabled = vibration;
      defaultTool = tool;
      isLoading = false;
    });
  }

  Future<void> _updateSound(bool value) async {
    setState(() => soundEnabled = value);
    await AppStorage.setSoundEnabled(value);
  }

  Future<void> _updateVibration(bool value) async {
    setState(() => vibrationEnabled = value);
    await AppStorage.setVibrationEnabled(value);
  }

  Future<void> _updateDefaultTool(ToolType tool) async {
    setState(() => defaultTool = tool);
    await AppStorage.setDefaultTool(tool);
  }

  Future<void> _resetLastTool() async {
    await AppStorage.clearLastSelectedTool();

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Last selected tool cleared."),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Future<void> _openUrl(String url) async {
    final uri = Uri.parse(url);

    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Unable to open link."),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  void _openUpgradeScreen() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const UpgradeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF374151),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: const Color(0xFF374151),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ---------------- TOP BAR ----------------
                Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        height: 46,
                        width: 46,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          color: const Color(0xFF7C8A9F),
                        ),
                        child: const Icon(
                          Icons.arrow_back_ios_new_rounded,
                          color: Colors.white,
                          size: 18,
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    const Text(
                      "Settings",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 18),

                // ---------------- BODY ----------------
                Expanded(
                  child: isLoading
                      ? Center(
                          child: CircularProgressIndicator(
                            color: AppColors.primary,
                            backgroundColor: Colors.white.withOpacity(0.15),
                          ),
                        )
                      : ListView(
                          children: [
                            // ---------------- PREMIUM CARD ----------------
                            GestureDetector(
                              onTap: _openUpgradeScreen,
                              child: Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(22),
                                  gradient: const LinearGradient(
                                    colors: [
                                      Color(0xFF00C2FF),
                                      Color(0xFF7B2CFF),
                                    ],
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      height: 52,
                                      width: 52,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(16),
                                        color: Colors.black.withOpacity(0.18),
                                      ),
                                      child: const Icon(
                                        Icons.workspace_premium_rounded,
                                        color: Colors.white,
                                        size: 28,
                                      ),
                                    ),
                                    const SizedBox(width: 14),
                                    const Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "Upgrade to Premium",
                                            style: TextStyle(
                                              fontWeight: FontWeight.w900,
                                              fontSize: 15,
                                              color: Colors.white,
                                            ),
                                          ),
                                          SizedBox(height: 4),
                                          Text(
                                            "Remove all ads & unlock full\nexperience",
                                            style: TextStyle(
                                              fontWeight: FontWeight.w600,
                                              fontSize: 12,
                                              color: Colors.white70,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            const SizedBox(height: 16),

                            // ---------------- PREFERENCES ----------------
                            _sectionCard(
                              title: "Preferences",
                              child: Column(
                                children: [
                                  _switchTile(
                                    title: "Button Sound",
                                    subtitle: "Play sound on button click",
                                    value: soundEnabled,
                                    onChanged: _updateSound,
                                  ),
                                  const SizedBox(height: 12),
                                  _switchTile(
                                    title: "Button Vibration",
                                    subtitle: "Vibrate on button click",
                                    value: vibrationEnabled,
                                    onChanged: _updateVibration,
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 16),

                            // ---------------- DEFAULT TOOL ----------------
                            _sectionCard(
                              title: "Default Tool",
                              subtitle: "Choose which tool should open by default.",
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 14),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(18),
                                  color: const Color(0xFF4B6FA0),
                                ),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton<ToolType>(
                                    value: defaultTool,
                                    dropdownColor: const Color(0xFF4B6FA0),
                                    iconEnabledColor: Colors.cyanAccent,
                                    isExpanded: true,
                                    items: ToolList.allTools.map((tool) {
                                      return DropdownMenuItem(
                                        value: tool.type,
                                        child: Text(
                                          tool.title,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w800,
                                            fontSize: 13,
                                            color: Colors.white,
                                          ),
                                        ),
                                      );
                                    }).toList(),
                                    onChanged: (val) {
                                      if (val != null) {
                                        _updateDefaultTool(val);
                                      }
                                    },
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(height: 16),

                            // ---------------- ADVANCED ----------------
                            _sectionCard(
                              title: "Advanced",
                              child: GestureDetector(
                                onTap: _resetLastTool,
                                child: Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(18),
                                    color: const Color(0xFF4B6FA0),
                                    border: Border.all(
                                      color: Colors.cyanAccent.withOpacity(0.6),
                                      width: 1.2,
                                    ),
                                  ),
                                  child: const Row(
                                    children: [
                                      Icon(Icons.refresh_rounded, color: Colors.cyanAccent),
                                      SizedBox(width: 10),
                                      Expanded(
                                        child: Text(
                                          "Clear last Selected Tool",
                                          style: TextStyle(
                                            fontWeight: FontWeight.w800,
                                            fontSize: 13,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(height: 16),

                            // ---------------- SUPPORT ----------------
                            _sectionCard(
                              title: "Support & Legal",
                              child: Column(
                                children: [
                                  _menuTile(
                                    title: "Privacy Policy",
                                    icon: Icons.privacy_tip_rounded,
                                    onTap: () => _openUrl(AppLinks.privacyPolicyUrl),
                                  ),
                                  const SizedBox(height: 12),
                                  _menuTile(
                                    title: "Terms & Conditions",
                                    icon: Icons.description_rounded,
                                    onTap: () => _openUrl(AppLinks.termsAndConditionsUrl),
                                  ),
                                  const SizedBox(height: 12),
                                  _menuTile(
                                    title: "Contact Us",
                                    icon: Icons.support_agent_rounded,
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(builder: (_) => const ContactUsScreen()),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 16),

                            // ---------------- MORE ----------------
                            _sectionCard(
                              title: "More",
                              child: Column(
                                children: [
                                  _menuTile(
                                    title: "More Apps",
                                    icon: Icons.apps_rounded,
                                    onTap: () => _openUrl(AppLinks.playStoreDeveloperUrl),
                                  ),
                                  const SizedBox(height: 12),
                                  _menuTile(
                                    title: "Rate This App",
                                    icon: Icons.star_rate_rounded,
                                    onTap: () => _openUrl(AppLinks.playStoreAppUrl),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 16),

                            // ---------------- APP INFO ----------------
                            _sectionCard(
                              title: "App Info",
                              child: Column(
                                children: [
                                  _infoRow("Version", "1.0.0"),
                                  const SizedBox(height: 10),
                                  _infoRow("Developer", "Saki Web Dev"),
                                ],
                              ),
                            ),

                            const SizedBox(height: 30),
                          ],
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ---------------- SECTION CARD ----------------
  Widget _sectionCard({
    required String title,
    String? subtitle,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        color: const Color(0xFF7C8A9F),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w900,
              color: Colors.white,
            ),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 6),
            Text(
              subtitle,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.white70,
              ),
            ),
          ],
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }

  // ---------------- SWITCH TILE ----------------
  Widget _switchTile({
    required String title,
    required String subtitle,
    required bool value,
    required Function(bool) onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: const Color(0xFF4B6FA0),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 13,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            activeColor: Colors.cyanAccent,
            inactiveThumbColor: Colors.white70,
            inactiveTrackColor: Colors.white24,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  // ---------------- MENU TILE ----------------
  Widget _menuTile({
    required String title,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          color: const Color(0xFF4B6FA0),
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.cyanAccent),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 13,
                  color: Colors.white,
                ),
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 14,
              color: Colors.white.withOpacity(0.4),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------- INFO ROW ----------------
  Widget _infoRow(String title, String value) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: Colors.white70,
            ),
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w900,
            color: Colors.cyanAccent,
          ),
        ),
      ],
    );
  }
}
