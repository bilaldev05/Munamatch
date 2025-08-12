import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ReportUserScreen extends StatelessWidget {
  const ReportUserScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.background,
      appBar: AppBar(
        backgroundColor: theme.colorScheme.background,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: theme.colorScheme.onSurface),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          // Top image
          Padding(
            padding: const EdgeInsets.only(top: 8, bottom: 16),
            child: Image.asset(
              "lib/assets/images/report_image.png",
              height: 380,
              fit: BoxFit.contain,
            ),
          ),

          // Title
          Text(
            'Report Ali',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.onSurface,
            ),
          ),

          // Subtitle
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 8),
            child: Text(
              "Please tell us why you are reporting Ali.\nDon’t worry we won’t tell them.",
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
          ),

          const SizedBox(height: 12),

          // Options list
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              children: [
                _buildOption(
                  theme,
                  "lib/assets/icons/angry.svg",
                  "Harassment and Bullying",
                ),
                _buildOption(
                  theme,
                  "lib/assets/icons/eye.svg",
                  "Inappropriate content",
                ),
                _buildOption(theme, "lib/assets/icons/detector.svg", "Scam"),
                _buildOption(theme, "lib/assets/icons/spam.svg", "Spam"),
                _buildOption(
                  theme,
                  "lib/assets/icons/Chat.svg",
                  "Violence or hate speech",
                ),
                _buildOption(
                  theme,
                  "lib/assets/icons/help.svg",
                  "Something else",
                ),
              ],
            ),
          ),

          // Report button
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: theme.colorScheme.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(32),
                  ),
                ),
                onPressed: () {
                  // TODO: Handle report submission
                },
                child: Text(
                  "Report",
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOption(ThemeData theme, String iconPath, String label) {
    return InkWell(
      onTap: () {
        // TODO: handle selection
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
        decoration: BoxDecoration(
          color: theme.colorScheme.background,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            SvgPicture.asset(
              iconPath,
              height: 24,
              width: 24,
              colorFilter: ColorFilter.mode(
                theme.colorScheme.onSurface,
                BlendMode.srcIn,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSurface,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
