import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HalalFoodScreen extends StatefulWidget {
  const HalalFoodScreen({Key? key}) : super(key: key);

  @override
  State<HalalFoodScreen> createState() => _HalalFoodScreenState();
}

class _HalalFoodScreenState extends State<HalalFoodScreen> {
  String? selectedOption;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Row with Back and Help
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: LinearProgressIndicator(
                      value: 0.44,
                      backgroundColor: Colors.grey.shade300,
                      color: Colors.black,
                      minHeight: 4,
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    icon: const Icon(Icons.help_outline),
                    onPressed: () {},
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Do you eat only halal food?',
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 32),
                  _buildOption('Yes', theme),
                  const SizedBox(height: 16),
                  _buildOption('No', theme),
                  const SizedBox(height: 480),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).colorScheme.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(32),
                        ),
                      ),
                      onPressed: selectedOption != null
                          ? () {
                              context.pushNamed('smoke');
                            }
                          : null,
                      child: Text(
                        'Continue',
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOption(String text, ThemeData theme) {
    final isSelected = selectedOption == text;

    return InkWell(
      onTap: () => setState(() => selectedOption = text),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            text,
            style: TextStyle(
              color: isSelected
                  ? theme.colorScheme.primary
                  : theme.colorScheme.onBackground,
              fontSize: 18,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.bold,
            ),
          ),
          if (isSelected)
            Icon(Icons.check_circle, color: theme.colorScheme.primary),
        ],
      ),
    );
  }
}
