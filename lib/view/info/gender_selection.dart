import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class GenderSelectionScreen extends StatelessWidget {
  const GenderSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFEFCF9),
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 36),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 12.0,
                vertical: 8,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Icon(Icons.arrow_back_ios, color: Colors.black),
                  Icon(Icons.help_outline, color: Colors.black),
                ],
              ),
            ),

            const SizedBox(height: 80),

            // Question Text
            Text(
              "Are you a man or a woman?",
              textAlign: TextAlign.center,
              style: Theme.of(
                context,
              ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 40),

            // Gender Buttons
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30.0),
                child: Row(
                  children: [
                    _genderOption(
                      context,
                      label: "I am a man",
                      imagePath: 'lib/assets/images/man.png',
                      backgroundPath: 'lib/assets/images/male_bg.png',
                      onTap: () {
                        context.pushNamed('name');
                      },
                    ),
                    _genderOption(
                      context,
                      label: "I am a woman",
                      imagePath: 'lib/assets/images/woman.png',
                      backgroundPath: 'lib/assets/images/female_bg.png',
                      onTap: () {
                        // handle selection
                      },
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _genderOption(
    BuildContext context, {
    required String label,
    required String imagePath,
    required String backgroundPath,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Image.asset(backgroundPath, width: 120, height: 120),
                Image.asset(
                  imagePath,
                  width: 160,
                  height: 160,
                  fit: BoxFit.contain,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: Theme.of(
                context,
              ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
