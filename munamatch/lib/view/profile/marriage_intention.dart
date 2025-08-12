import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MarriageIntentionScreen extends StatefulWidget {
  const MarriageIntentionScreen({super.key});

  @override
  State<MarriageIntentionScreen> createState() =>
      _MarriageIntentionScreenState();
}

class _MarriageIntentionScreenState extends State<MarriageIntentionScreen> {
  String knowSomeoneFor = '';
  String involveFamily = '';
  String marriedWithin = '';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.background,
      appBar: AppBar(
        backgroundColor: theme.colorScheme.background,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: theme.colorScheme.onSurface),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Marriage Intention",
          style: theme.textTheme.titleLarge?.copyWith(
            color: theme.colorScheme.onSurface,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Select your intentions to help others know how you would like to approach the journey towards marriage!",
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 24),

            // Section 1
            _buildSectionTitle(
              "I'd like to know someone on MunaMatch for",
              theme,
            ),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _buildChoice(
                  "1-2 months",
                  knowSomeoneFor,
                  (v) => setState(() => knowSomeoneFor = v),
                  theme,
                ),
                _buildChoice(
                  "3-4 months",
                  knowSomeoneFor,
                  (v) => setState(() => knowSomeoneFor = v),
                  theme,
                ),
                _buildChoice(
                  "4-12 months",
                  knowSomeoneFor,
                  (v) => setState(() => knowSomeoneFor = v),
                  theme,
                ),
                _buildChoice(
                  "1-2 years",
                  knowSomeoneFor,
                  (v) => setState(() => knowSomeoneFor = v),
                  theme,
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Section 2
            _buildSectionTitle("I'd like to involve family", theme),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _buildChoice(
                  "Immediately",
                  involveFamily,
                  (v) => setState(() => involveFamily = v),
                  theme,
                ),
                _buildChoice(
                  "Agree together",
                  involveFamily,
                  (v) => setState(() => involveFamily = v),
                  theme,
                ),
                _buildChoice(
                  "Later down the line",
                  involveFamily,
                  (v) => setState(() => involveFamily = v),
                  theme,
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Section 3
            _buildSectionTitle("I'd like to be married within", theme),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _buildChoice(
                  "1-2 months",
                  marriedWithin,
                  (v) => setState(() => marriedWithin = v),
                  theme,
                ),
                _buildChoice(
                  "3-4 months",
                  marriedWithin,
                  (v) => setState(() => marriedWithin = v),
                  theme,
                ),
                _buildChoice(
                  "4-12 months",
                  marriedWithin,
                  (v) => setState(() => marriedWithin = v),
                  theme,
                ),
                _buildChoice(
                  "1-2 years",
                  marriedWithin,
                  (v) => setState(() => marriedWithin = v),
                  theme,
                ),
                _buildChoice(
                  "3-4 years",
                  marriedWithin,
                  (v) => setState(() => marriedWithin = v),
                  theme,
                ),
                _buildChoice(
                  "4+ years",
                  marriedWithin,
                  (v) => setState(() => marriedWithin = v),
                  theme,
                ),
                _buildChoice(
                  "Agree together",
                  marriedWithin,
                  (v) => setState(() => marriedWithin = v),
                  theme,
                ),
              ],
            ),
            const Spacer(),

            // Confirm button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: theme.colorScheme.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                onPressed: () {
                  context.pushNamed('arrangements');
                },
                child: Text(
                  "Confirm",
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: theme.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.bold,
          color: theme.colorScheme.onSurface,
        ),
      ),
    );
  }

  Widget _buildChoice(
    String text,
    String groupValue,
    ValueChanged<String> onSelected,
    ThemeData theme,
  ) {
    final bool isSelected = groupValue == text;
    return GestureDetector(
      onTap: () => onSelected(text),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? theme.colorScheme.primary
              : theme.colorScheme.background,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? theme.colorScheme.primary : theme.dividerColor,
          ),
        ),
        child: Text(
          text,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: isSelected
                ? theme.colorScheme.onPrimary
                : theme.colorScheme.onSurface,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
