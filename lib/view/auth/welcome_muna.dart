import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class WelcomeMuna extends StatelessWidget {
  const WelcomeMuna({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 36),

              Center(
                child: Image.asset(
                  'lib/assets/images/couple.png',
                  height: 380,
                  fit: BoxFit.contain,
                ),
              ),

              const SizedBox(height: 36),

              /// Title
              Text(
                "Salaam and welcome to Muna",
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.start,
              ),

              const SizedBox(height: 12),

              /// Subtitle
              Align(
                alignment: Alignment.centerLeft,
                child: RichText(
                  textAlign: TextAlign.start,
                  text: TextSpan(
                    style: theme.textTheme.bodyMedium,
                    children: const [
                      TextSpan(text: "Looks like you’re new here,\n"),
                      TextSpan(
                        text: "youremail@gmail.com",
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              Text(
                "Tell us about yourself and Inshaallah we will show you great Muslims nearby.",
                textAlign: TextAlign.start,
                style: theme.textTheme.bodyMedium,
              ),

              const Spacer(),

              /// Get Started Button
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: () {
                    context.pushNamed('gender');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.colorScheme.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(28),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    "Get Started",
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
