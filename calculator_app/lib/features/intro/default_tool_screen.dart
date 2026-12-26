import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/constants/tool_list.dart';
import '../../core/storage/app_storage.dart';
import '../../core/widgets/app_button.dart';
import '../home/home_screen.dart';

class DefaultToolScreen extends StatefulWidget {
  const DefaultToolScreen({super.key});

  @override
  State<DefaultToolScreen> createState() => _DefaultToolScreenState();
}

class _DefaultToolScreenState extends State<DefaultToolScreen> {
  ToolType selected = ToolType.basicCalculator;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF374151),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),

              Text(
                "Choose Default Tool",
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                    ),
              ),

              const SizedBox(height: 8),

              Text(
                "This tool will open automatically when app starts.",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Colors.white.withOpacity(0.7),
                    ),
              ),

              const SizedBox(height: 18),

              Expanded(
                child: ListView.builder(
                  itemCount: ToolList.allTools.length,
                  itemBuilder: (context, index) {
                    final tool = ToolList.allTools[index];
                    final isSelected = selected == tool.type;

                    return GestureDetector(
                      onTap: () => setState(() => selected = tool.type),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(22),
                          color: const Color(0xFF7C8A9F).withOpacity(0.55),
                          border: Border.all(
                            color: isSelected
                                ? const Color(0xFF00C2FF)
                                : Colors.white.withOpacity(0.15),
                            width: isSelected ? 1.8 : 1,
                          ),
                          boxShadow: [
                            if (isSelected)
                              BoxShadow(
                                color: const Color(0xFF00C2FF).withOpacity(0.25),
                                blurRadius: 18,
                                spreadRadius: 1,
                                offset: const Offset(0, 10),
                              ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Container(
                              height: 44,
                              width: 44,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: isSelected
                                    ? const Color(0xFF4D6E9D)
                                    : Colors.white.withOpacity(0.08),
                                border: Border.all(
                                  color: isSelected
                                      ? Colors.white.withOpacity(0.25)
                                      : Colors.white.withOpacity(0.12),
                                ),
                              ),
                              child: Icon(
                                Icons.check_rounded,
                                color: isSelected ? Colors.white : Colors.transparent,
                              ),
                            ),

                            const SizedBox(width: 14),

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    tool.title,
                                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w900,
                                          color: Colors.white,
                                        ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    tool.category,
                                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.white.withOpacity(0.7),
                                        ),
                                  ),
                                ],
                              ),
                            ),

                            Icon(
                              Icons.arrow_forward_ios_rounded,
                              size: 14,
                              color: Colors.white.withOpacity(0.4),
                            )
                          ],
                        ),
                      ).animate().fadeIn(duration: 250.ms).slideX(begin: 0.2),
                    );
                  },
                ),
              ),

              const SizedBox(height: 8),

              AppButton(
                title: "Continue",
                onTap: () async {
                  await AppStorage.setDefaultTool(selected);
                  await AppStorage.setOnboardingDone(true);

                  if (!mounted) return;

                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const HomeScreen()),
                  );
                },
              ),

              const SizedBox(height: 14),
            ],
          ),
        ),
      ),
    );
  }
}
