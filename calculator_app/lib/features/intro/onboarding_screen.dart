import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/widgets/app_button.dart';
import 'default_tool_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int index = 0;

  void _next() {
    if (index < 2) {
      _controller.nextPage(duration: 400.ms, curve: Curves.easeInOut);
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const DefaultToolScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF374151),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            children: [
              const SizedBox(height: 15),

              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Welcome",
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontSize: 26,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                      ),
                ),
              ),

              const SizedBox(height: 8),

              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Your all-in-one calculator & converter toolkit.",
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Colors.white.withOpacity(0.7),
                      ),
                ),
              ),

              const SizedBox(height: 25),

              Expanded(
                child: PageView(
                  controller: _controller,
                  onPageChanged: (value) => setState(() => index = value),
                  children: const [
                    _IntroPage(
                      title: "Fast & Minimal",
                      subtitle: "Smooth UI with instant calculations and clean design.",
                      icon: Icons.flash_on_rounded,
                    ),
                    _IntroPage(
                      title: "Smart Tools",
                      subtitle: "EMI, SIP, GST, BMI, Discount and more.",
                      icon: Icons.auto_awesome_rounded,
                    ),
                    _IntroPage(
                      title: "Converters",
                      subtitle: "Length, Weight, Data, Currency and more converters.",
                      icon: Icons.swap_horiz_rounded,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              // DOT INDICATOR
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  3,
                  (i) => AnimatedContainer(
                    duration: 250.ms,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    height: 8,
                    width: index == i ? 22 : 8,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: index == i
                          ? const Color(0xFF00C2FF)
                          : Colors.white.withOpacity(0.2),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 22),

              // BUTTON
              AppButton(
                title: index == 2 ? "Select Default Tool" : "Next",
                onTap: _next,
              ),

              const SizedBox(height: 14),
            ],
          ),
        ),
      ),
    );
  }
}

class _IntroPage extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;

  const _IntroPage({
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        color: const Color(0xFF7C8A9F).withOpacity(0.55),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // ICON CIRCLE
          Container(
            height: 90,
            width: 90,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF4D6E9D),
              border: Border.all(
                color: Colors.white.withOpacity(0.25),
              ),
            ),
            child: Icon(
              icon,
              size: 45,
              color: Colors.white,
            ),
          ).animate().scale(duration: 400.ms).fadeIn(),

          const SizedBox(height: 18),

          Text(
            title,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                ),
          ),

          const SizedBox(height: 10),

          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Colors.white.withOpacity(0.75),
                ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.3);
  }
}
