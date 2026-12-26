import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/app_button.dart';

class UpgradeScreen extends StatefulWidget {
  const UpgradeScreen({super.key});

  @override
  State<UpgradeScreen> createState() => _UpgradeScreenState();
}

class _UpgradeScreenState extends State<UpgradeScreen> {
  int selectedPlanIndex = 1;

  final List<_PremiumPlan> plans = const [
    _PremiumPlan(
      title: "Monthly",
      price: "₹99 / month",
      subtitle: "Best for trying premium",
      tag: "Starter",
      icon: Icons.calendar_month_rounded,
    ),
    _PremiumPlan(
      title: "Yearly",
      price: "₹499 / year",
      subtitle: "Save more compared to monthly",
      tag: "Most Popular",
      icon: Icons.star_rounded,
    ),
    _PremiumPlan(
      title: "Lifetime",
      price: "₹999 one-time",
      subtitle: "Pay once, enjoy forever",
      tag: "Best Deal",
      icon: Icons.workspace_premium_rounded,
    ),
  ];

  void _purchase() {
    final plan = plans[selectedPlanIndex];

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Selected Plan: ${plan.title} (${plan.price})"),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _restore() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Restore Purchase (Demo)"),
        behavior: SnackBarBehavior.floating,
      ),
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
                      "Upgrade",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ).animate().fadeIn(duration: 250.ms).slideY(begin: -0.2),

                const SizedBox(height: 18),

                // ---------------- HEADER PREMIUM CARD ----------------
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    color: const Color(0xFF7C8A9F),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            height: 52,
                            width: 52,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(18),
                              gradient: const LinearGradient(
                                colors: [
                                  Color(0xFF00C2FF),
                                  Color(0xFF7B2CFF),
                                ],
                              ),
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
                                  "Go Premium",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w900,
                                    color: Colors.white,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  "Unlock ad-free experience and future pro tools.",
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white70,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      _featureRow("Remove all Ads"),
                      _featureRow("Unlimited usage"),
                      _featureRow("Faster tools access"),
                      _featureRow("Future premium calculators included"),
                    ],
                  ),
                ).animate().fadeIn(duration: 300.ms).slideX(begin: 0.2),

                const SizedBox(height: 18),

                const Text(
                  "Choose Your Plan",
                  style: TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 16,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 12),

                // ---------------- PLANS ----------------
                Expanded(
                  child: ListView.builder(
                    itemCount: plans.length,
                    itemBuilder: (context, index) {
                      final plan = plans[index];
                      final isSelected = index == selectedPlanIndex;

                      return GestureDetector(
                        onTap: () => setState(() => selectedPlanIndex = index),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(22),
                            color: const Color(0xFF4B6FA0),
                            border: Border.all(
                              color: isSelected
                                  ? Colors.cyanAccent
                                  : Colors.white.withOpacity(0.15),
                              width: isSelected ? 1.8 : 1,
                            ),
                            boxShadow: [
                              if (isSelected)
                                BoxShadow(
                                  color: Colors.cyanAccent.withOpacity(0.25),
                                  blurRadius: 18,
                                  spreadRadius: 1,
                                  offset: const Offset(0, 10),
                                ),
                            ],
                          ),
                          child: Row(
                            children: [
                              Container(
                                height: 50,
                                width: 50,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(18),
                                  color: isSelected
                                      ? Colors.cyanAccent.withOpacity(0.20)
                                      : Colors.white.withOpacity(0.08),
                                  border: Border.all(
                                    color: isSelected
                                        ? Colors.cyanAccent.withOpacity(0.8)
                                        : Colors.white.withOpacity(0.15),
                                  ),
                                ),
                                child: Icon(
                                  plan.icon,
                                  color: isSelected
                                      ? Colors.cyanAccent
                                      : Colors.white.withOpacity(0.75),
                                ),
                              ),
                              const SizedBox(width: 14),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Text(
                                          plan.title,
                                          style: const TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.w900,
                                            color: Colors.white,
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(999),
                                            color: isSelected
                                                ? Colors.cyanAccent.withOpacity(0.22)
                                                : Colors.white.withOpacity(0.10),
                                          ),
                                          child: Text(
                                            plan.tag,
                                            style: TextStyle(
                                              fontSize: 10,
                                              fontWeight: FontWeight.w900,
                                              color: isSelected
                                                  ? Colors.cyanAccent
                                                  : Colors.white.withOpacity(0.7),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      plan.subtitle,
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.white.withOpacity(0.75),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(width: 10),

                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    plan.price,
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w900,
                                      color: isSelected
                                          ? Colors.cyanAccent
                                          : Colors.white.withOpacity(0.9),
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Icon(
                                    isSelected
                                        ? Icons.check_circle_rounded
                                        : Icons.circle_outlined,
                                    color: isSelected
                                        ? Colors.cyanAccent
                                        : Colors.white.withOpacity(0.35),
                                    size: 20,
                                  ),
                                ],
                              )
                            ],
                          ),
                        ).animate().fadeIn(duration: 250.ms).slideX(begin: 0.2),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 12),

                // ---------------- BUTTONS ----------------
                AppButton(
                  title: "Continue",
                  icon: Icons.lock_open_rounded,
                  onTap: _purchase,
                ),

                const SizedBox(height: 10),

                AppButton(
                  title: "Restore Purchase",
                  icon: Icons.restore_rounded,
                  isOutlined: true,
                  onTap: _restore,
                ),

                const SizedBox(height: 14),

                Text(
                  "Note: This is demo pricing only. Real payment will be added later using in-app purchase.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: Colors.white.withOpacity(0.45),
                  ),
                ),

                const SizedBox(height: 10),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _featureRow(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          const Icon(
            Icons.check_circle_rounded,
            color: Colors.cyanAccent,
            size: 18,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PremiumPlan {
  final String title;
  final String price;
  final String subtitle;
  final String tag;
  final IconData icon;

  const _PremiumPlan({
    required this.title,
    required this.price,
    required this.subtitle,
    required this.tag,
    required this.icon,
  });
}
