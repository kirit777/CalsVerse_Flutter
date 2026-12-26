import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/app_background.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_card.dart';

class ContactUsScreen extends StatefulWidget {
  const ContactUsScreen({super.key});

  @override
  State<ContactUsScreen> createState() => _ContactUsScreenState();
}

class _ContactUsScreenState extends State<ContactUsScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController subjectController = TextEditingController();
  final TextEditingController messageController = TextEditingController();

  Future<void> _sendEmail() async {
    final name = nameController.text.trim();
    final userEmail = emailController.text.trim();
    final subject = subjectController.text.trim();
    final message = messageController.text.trim();

    if (name.isEmpty || userEmail.isEmpty || subject.isEmpty || message.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please fill all fields."),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    final fullBody = """
Name: $name
Email: $userEmail

Message:
$message
""";

    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: 'garejakirit@gmail.com',
      queryParameters: {
        'subject': subject,
        'body': fullBody,
      },
    );

    if (!await launchUrl(emailUri, mode: LaunchMode.externalApplication)) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Unable to open email app."),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              children: [
                Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        height: 46,
                        width: 46,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          color: AppColors.card.withOpacity(0.85),
                          border: Border.all(
                            color: AppColors.border.withOpacity(0.8),
                          ),
                        ),
                        child: const Icon(
                          Icons.arrow_back_ios_new_rounded,
                          color: AppColors.primary,
                          size: 18,
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Text(
                      "Contact Us",
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontSize: 20,
                            fontWeight: FontWeight.w900,
                          ),
                    ),
                  ],
                ),

                const SizedBox(height: 18),

                Expanded(
                  child: ListView(
                    children: [
                      AppCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "We'd love to hear from you",
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w900,
                                  ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              "Fill the form and send your query. Email will open automatically.",
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    fontSize: 12,
                                  ),
                            ),
                            const SizedBox(height: 16),

                            TextField(
                              controller: nameController,
                              decoration: const InputDecoration(
                                labelText: "Your Name",
                                hintText: "Enter your name",
                              ),
                            ),

                            const SizedBox(height: 14),

                            TextField(
                              controller: emailController,
                              keyboardType: TextInputType.emailAddress,
                              decoration: const InputDecoration(
                                labelText: "Your Email",
                                hintText: "Enter your email",
                              ),
                            ),

                            const SizedBox(height: 14),

                            TextField(
                              controller: subjectController,
                              decoration: const InputDecoration(
                                labelText: "Subject",
                                hintText: "Enter subject",
                              ),
                            ),

                            const SizedBox(height: 14),

                            TextField(
                              controller: messageController,
                              maxLines: 5,
                              decoration: const InputDecoration(
                                labelText: "Message",
                                hintText: "Write your message...",
                              ),
                            ),

                            const SizedBox(height: 18),

                            AppButton(
                              title: "Send Email",
                              icon: Icons.send_rounded,
                              onTap: _sendEmail,
                            ),
                          ],
                        ),
                      ),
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
}
