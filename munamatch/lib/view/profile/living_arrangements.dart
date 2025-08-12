import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class LivingArrangementsScreen extends StatefulWidget {
  const LivingArrangementsScreen({super.key});

  @override
  State<LivingArrangementsScreen> createState() =>
      _LivingArrangementsScreenState();
}

class _LivingArrangementsScreenState extends State<LivingArrangementsScreen> {
  String selectedOption = "Will get our own place";

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final List<String> options = [
      "Will get our own place",
      "Open to live with my parents",
      "Plan to live with my parents",
    ];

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
          "Living Arrangements",
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: theme.colorScheme.onSurface,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            const SizedBox(height: 16),

            // Options List with Dividers
            ...options.map((option) {
              final bool isSelected = option == selectedOption;
              final bool isLast = option == options.last;

              return Column(
                children: [
                  InkWell(
                    onTap: () => setState(() => selectedOption = option),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 14.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            option,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: isSelected
                                  ? theme.colorScheme.primary
                                  : theme.colorScheme.onSurface,
                            ),
                          ),
                          if (isSelected)
                            Icon(
                              Icons.check_circle,
                              color: theme.colorScheme.primary,
                            ),
                        ],
                      ),
                    ),
                  ),
                  if (!isLast)
                    Divider(
                      color: theme.colorScheme.onSurface.withOpacity(0.1),
                      thickness: 1,
                      height: 1,
                    ),
                ],
              );
            }).toList(),

            const Spacer(),

            // Update button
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
                  context.pushNamed('tagline');
                },
                child: Text(
                  "Update",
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
}
